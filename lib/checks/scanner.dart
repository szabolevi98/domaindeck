import 'dart:async';

import 'dns.dart';
import 'fetch.dart';
import 'http_message.dart';
import 'report.dart';

/// The phone has no connection, so nothing can be said about the site.
class OfflineException implements Exception {
  const OfflineException();
}

typedef Fetch = Future<Fetched> Function(Uri url);
typedef ProbeProtocols = Future<({bool tls13, bool http2})?> Function(
  String host,
);

/// Runs every check of a site. What it asks the network with can be replaced,
/// which is how it is tested.
class Scanner {
  Scanner({
    Fetch? fetchUrl,
    this.lookup,
    this.probe = probeProtocols,
    this.online = internetReachable,
    this.now = DateTime.now,
  }) : fetchUrl = fetchUrl ?? fetch;

  final Fetch fetchUrl;
  final DnsLookup? lookup;
  final ProbeProtocols probe;
  final Future<bool> Function() online;
  final DateTime Function() now;

  static const _maxHops = 6;

  /// How long the checks beside the page itself may keep one waiting.
  static const _patience = Duration(seconds: 12);

  /// [onDone] is told as each area is finished.
  Future<Report> scan(String host, {void Function(Area area)? onDone}) async {
    final time = now();
    final dohClient = lookup == null ? DnsOverHttps() : null;
    try {
      final records = readDns(host, lookup ?? dohClient!.lookup)
          .then<DnsInfo?>((d) => d)
          .timeout(_patience)
          .catchError((Object _) => null)
          .whenComplete(() {
            onDone?.call(Area.dns);
            onDone?.call(Area.mail);
          });

      // The page goes first, on its own: other connections to the same server
      // would show up in its time.
      final page = await _open(host);
      onDone?.call(Area.speed);

      if (page.failure != null) {
        if (!await online()) throw const OfflineException();
        return Report(
          host: host,
          time: time,
          failure: page.failure,
          dns: await records,
        );
      }
      final last = page.last!;
      final https = last.url.scheme == 'https';
      final plain = _patient(_leadsToHttps(host));
      final protocols = _patient(probe(last.url.host));
      final spoken = await protocols;
      onDone?.call(Area.certificate);
      final redirectsToHttps = await plain;
      onDone?.call(Area.security);

      return Report(
        host: host,
        time: time,
        timing: last.timing,
        address: last.address,
        status: last.head.status,
        headers: _worthKeeping(last.head),
        hops: page.hops,
        // The first certificate that is wrong is the one a visitor meets.
        cert: page.badCert?.cert ?? last.cert,
        https: https,
        redirectsToHttps: redirectsToHttps,
        tls13: https ? spoken?.tls13 : null,
        http2: https ? spoken?.http2 : null,
        dns: await records,
      );
    } finally {
      dohClient?.close();
    }
  }

  static Future<T?> _patient<T>(Future<T> answer) async {
    try {
      return await answer.timeout(_patience);
    } on TimeoutException {
      return null;
    }
  }

  /// The page over HTTPS, or over HTTP when there is no HTTPS at all.
  Future<_Page> _open(String host) async {
    final page = await _follow(Uri.https(host, '/'));
    if (page.failure == null || page.failure == Failure.noSuchName) return page;
    final plain = await _follow(Uri.http(host, '/'));
    return plain.failure == null ? plain : page;
  }

  Future<_Page> _follow(Uri url) async {
    final hops = <Hop>[];
    Fetched? badCert;
    var at = url;
    while (true) {
      final Fetched got;
      try {
        got = await fetchUrl(at);
      } on FetchException catch (e) {
        return _Page(hops: hops, failure: e.failure);
      }
      hops.add(Hop('$at', got.head.status, got.timing.total));
      if (got.cert?.problem != null) badCert ??= got;
      final next = got.head.redirects
          ? _target(at, got.head['location'])
          : null;
      if (next == null || hops.length >= _maxHops) {
        return _Page(hops: hops, last: got, badCert: badCert);
      }
      at = next;
    }
  }

  static Uri? _target(Uri from, String? location) {
    if (location == null) return null;
    final to = Uri.tryParse(location);
    if (to == null) return null;
    final next = from.resolveUri(to).removeFragment();
    return (next.scheme == 'http' || next.scheme == 'https') &&
            next.host.isNotEmpty
        ? next
        : null;
  }

  /// Null when nothing answers on port 80, which is just as safe.
  Future<bool?> _leadsToHttps(String host) async {
    final page = await _follow(Uri.http(host, '/'));
    if (page.hops.isEmpty) return null;
    return page.last?.url.scheme == 'https' ||
        page.hops.any((h) => h.url.startsWith('https:'));
  }

  static const _kept = {
    'server',
    'x-powered-by',
    'x-aspnet-version',
    'content-encoding',
    'content-type',
    'strict-transport-security',
    'content-security-policy',
    'content-security-policy-report-only',
    'x-frame-options',
    'x-content-type-options',
    'referrer-policy',
    'permissions-policy',
  };

  /// Cookies are kept by name and flags only: their values are of no use here
  /// and may identify the phone.
  static Map<String, List<String>> _worthKeeping(HttpHead head) => {
    for (final name in _kept) name: ?head.headers[name],
    if (head.headers['set-cookie'] case final cookies?)
      'set-cookie': [for (final c in cookies) withoutValue(c)],
  };

  static String withoutValue(String cookie) {
    final parts = cookie.split(';');
    return ['${parts.first.split('=').first}=', ...parts.skip(1)].join(';');
  }
}

class _Page {
  const _Page({required this.hops, this.last, this.badCert, this.failure});
  final List<Hop> hops;
  final Fetched? last;
  final Fetched? badCert;
  final Failure? failure;
}
