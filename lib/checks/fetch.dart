import 'dart:async';
import 'dart:io';

import 'certificate.dart';
import 'http_message.dart';

/// Why a site did not answer.
enum Failure { noSuchName, refused, timeout, tls, notHttp, dropped }

class FetchException implements Exception {
  const FetchException(this.failure);
  final Failure failure;

  @override
  String toString() => 'FetchException(${failure.name})';
}

/// The parts of the wait for a page's first byte, in milliseconds.
class Timing {
  const Timing({
    required this.dns,
    required this.connect,
    required this.tls,
    required this.server,
  });

  final int dns;
  final int connect;
  final int tls;
  final int server;

  int get total => dns + connect + tls + server;

  Map<String, Object?> toJson() => {
    'dns': dns,
    'connect': connect,
    'tls': tls,
    'server': server,
  };

  factory Timing.fromJson(Map<String, Object?> j) => Timing(
    dns: j['dns'] as int,
    connect: j['connect'] as int,
    tls: j['tls'] as int,
    server: j['server'] as int,
  );
}

class Fetched {
  const Fetched({
    required this.url,
    required this.address,
    required this.timing,
    required this.head,
    this.cert,
  });

  final Uri url;
  final String address;
  final Timing timing;
  final HttpHead head;
  final CertInfo? cert;
}

const userAgent = 'Mozilla/5.0 (compatible; DomainDeck/1.0)';

/// Asks for one page over a socket of its own, so that each part of the wait
/// can be timed, and hangs up once the headers are in.
///
/// A certificate that does not check out does not stop it: what is wrong with
/// it is the answer, and nothing secret is sent.
Future<Fetched> fetch(
  Uri url, {
  Duration timeout = const Duration(seconds: 8),
}) async {
  final secure = url.scheme == 'https';
  final watch = Stopwatch()..start();
  int lap() {
    final ms = watch.elapsedMilliseconds;
    watch.reset();
    return ms;
  }

  final addresses = await _resolve(url.host, timeout);
  final dns = lap();
  Socket socket = await _connect(addresses, url.port, timeout);
  final address = socket.remoteAddress.address;
  final connect = lap();

  CertInfo? cert;
  var tls = 0;
  try {
    if (secure) {
      var trusted = true;
      try {
        final s = await SecureSocket.secure(
          socket,
          host: url.host,
          onBadCertificate: (_) {
            trusted = false;
            return true;
          },
        ).timeout(timeout);
        socket = s;
        tls = lap();
        final peer = s.peerCertificate;
        if (peer != null) {
          cert = CertInfo.read(peer, host: url.host, trusted: trusted);
        }
      } on TimeoutException {
        throw const FetchException(Failure.timeout);
      } on Exception {
        throw const FetchException(Failure.tls);
      }
    }
    final head = await _ask(socket, url).timeout(
      timeout,
      onTimeout: () => throw const FetchException(Failure.timeout),
    );
    return Fetched(
      url: url,
      address: address,
      cert: cert,
      head: head,
      timing: Timing(dns: dns, connect: connect, tls: tls, server: lap()),
    );
  } finally {
    socket.destroy();
  }
}

Future<List<InternetAddress>> _resolve(String host, Duration timeout) async {
  try {
    final found = await InternetAddress.lookup(host).timeout(timeout);
    if (found.isEmpty) throw const FetchException(Failure.noSuchName);
    // IPv4 first: a phone may have an IPv6 address and no way out with it.
    return [
      ...found.where((a) => a.type == InternetAddressType.IPv4),
      ...found.where((a) => a.type != InternetAddressType.IPv4),
    ];
  } on SocketException {
    throw const FetchException(Failure.noSuchName);
  } on TimeoutException {
    throw const FetchException(Failure.timeout);
  }
}

/// ECONNREFUSED on Linux and Android, on Apple's systems and on Windows.
const _refused = {111, 61, 1225, 10061};

Future<Socket> _connect(
  List<InternetAddress> addresses,
  int port,
  Duration timeout,
) async {
  // The addresses share the time, so a dead site is not waited for thrice;
  // each but the last leaves half of what is left to the ones after it.
  final watch = Stopwatch()..start();
  var failure = Failure.timeout;
  final tried = addresses.take(3).toList();
  for (final a in tried) {
    final rest = timeout - watch.elapsed;
    if (rest <= Duration.zero) break;
    final left = a == tried.last ? rest : rest ~/ 2;
    try {
      return await Socket.connect(a, port, timeout: left);
    } on SocketException catch (e) {
      if (_refused.contains(e.osError?.errorCode)) failure = Failure.refused;
    }
  }
  throw FetchException(failure);
}

Future<HttpHead> _ask(Socket socket, Uri url) async {
  final path = url.path.isEmpty ? '/' : url.path;
  final query = url.hasQuery ? '?${url.query}' : '';
  final port = url.hasPort ? ':${url.port}' : '';
  socket.write(
    'GET $path$query HTTP/1.1\r\n'
    'Host: ${url.host}$port\r\n'
    'User-Agent: $userAgent\r\n'
    'Accept: text/html,*/*;q=0.8\r\n'
    'Accept-Encoding: gzip, br\r\n'
    'Connection: close\r\n\r\n',
  );
  final reader = HeadReader();
  try {
    await for (final data in socket) {
      final head = reader.add(data);
      if (head != null) return head;
    }
  } on FormatException {
    throw const FetchException(Failure.notHttp);
  } on Exception {
    throw const FetchException(Failure.dropped);
  }
  throw const FetchException(Failure.dropped);
}

/// Whether the server speaks TLS 1.3, and HTTP/2 next to it; null when it
/// would not say.
Future<({bool tls13, bool http2})?> probeProtocols(
  String host, {
  Duration timeout = const Duration(seconds: 8),
}) async {
  Future<String?> shake({required bool tls13}) async {
    final context = SecurityContext(withTrustedRoots: true)
      ..minimumTlsProtocolVersion = tls13
          ? TlsProtocolVersion.tls1_3
          : TlsProtocolVersion.tls1_2;
    final s = await SecureSocket.connect(
      host,
      443,
      context: context,
      supportedProtocols: const ['h2', 'http/1.1'],
      onBadCertificate: (_) => true,
      timeout: timeout,
    ).timeout(timeout);
    final protocol = s.selectedProtocol;
    s.destroy();
    return protocol;
  }

  try {
    return (tls13: true, http2: await shake(tls13: true) == 'h2');
  } on TlsException {
    // Turned down, so it is older; anything else says nothing about it.
    try {
      return (tls13: false, http2: await shake(tls13: false) == 'h2');
    } on Exception {
      return null;
    }
  } on Exception {
    return null;
  }
}

/// Whether the phone itself is online: opens and closes a connection to a
/// public DNS server, sending nothing.
Future<bool> internetReachable() async {
  final tries = ['1.1.1.1', '8.8.8.8', '9.9.9.9'].map((a) async {
    try {
      final s = await Socket.connect(
        a,
        443,
        timeout: const Duration(seconds: 4),
      );
      s.destroy();
      return true;
    } on Exception {
      return false;
    }
  });
  return (await Future.wait(tries)).any((ok) => ok);
}
