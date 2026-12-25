import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Why a browser would turn a certificate down.
enum CertProblem { expired, notYetValid, wrongName, selfSigned, untrusted }

/// What a site's certificate says. dart:io gives the names and the dates;
/// the host names it is good for and its key are read from the DER.
class CertInfo {
  const CertInfo({
    required this.subject,
    required this.issuer,
    required this.from,
    required this.until,
    this.names = const [],
    this.key = '',
    this.problem,
  });

  final String subject;
  final String issuer;
  final DateTime from;
  final DateTime until;
  final List<String> names;

  /// The public key, as in `RSA 2048` or `EC P-256`.
  final String key;
  final CertProblem? problem;

  int daysLeft(DateTime now) => until.difference(now).inDays;

  /// Close to its end. A certificate is usually renewed with a third of its
  /// life left, so a short one is given less notice than a long one.
  bool expiresSoon(DateTime now) => _leftUnder(now, 21, 4);
  bool expiresVerySoon(DateTime now) => _leftUnder(now, 7, 10);

  bool _leftUnder(DateTime now, int days, int part) {
    final share = until.difference(from) ~/ part;
    final limit = Duration(days: days);
    return until.difference(now) < (share < limit ? share : limit);
  }

  factory CertInfo.read(
    X509Certificate cert, {
    required String host,
    required bool trusted,
    DateTime? now,
  }) {
    final (:names, :key) = readDer(cert.der);
    final from = cert.startValidity, until = cert.endValidity;
    final at = now ?? DateTime.now();
    return CertInfo(
      subject: commonName(cert.subject),
      issuer: issuerName(cert.issuer),
      from: from,
      until: until,
      names: names,
      key: key,
      problem: trusted
          ? null
          : at.isAfter(until)
          ? CertProblem.expired
          : at.isBefore(from)
          ? CertProblem.notYetValid
          : names.isNotEmpty && !names.any((n) => nameMatches(n, host))
          ? CertProblem.wrongName
          : cert.subject == cert.issuer
          ? CertProblem.selfSigned
          : CertProblem.untrusted,
    );
  }

  Map<String, Object?> toJson() => {
    'subject': subject,
    'issuer': issuer,
    'from': from.toIso8601String(),
    'until': until.toIso8601String(),
    'names': names,
    'key': key,
    'problem': ?problem?.name,
  };

  factory CertInfo.fromJson(Map<String, Object?> j) => CertInfo(
    subject: j['subject'] as String,
    issuer: j['issuer'] as String,
    from: DateTime.parse(j['from'] as String),
    until: DateTime.parse(j['until'] as String),
    names: (j['names'] as List).cast<String>(),
    key: j['key'] as String,
    problem: CertProblem.values.asNameMap()[j['problem']],
  );
}

Map<String, String> _nameParts(String dn) => {
  for (final m in RegExp(
    r'(?:^|[/,]\s*)([A-Za-z.0-9]+)\s*=\s*(.*?)(?=[/,]\s*[A-Za-z.0-9]+\s*=|$)',
  ).allMatches(dn))
    m[1]!.toUpperCase(): m[2]!.trim(),
};

String commonName(String dn) => _nameParts(dn)['CN'] ?? dn;

/// "Let's Encrypt (R11)": the organisation means more than the name of the
/// intermediate, which alone is often only a letter and a number.
String issuerName(String dn) {
  final parts = _nameParts(dn);
  final o = parts['O'], cn = parts['CN'];
  if (o == null) return cn ?? dn;
  return cn == null || cn == o ? o : '$o ($cn)';
}

/// `*.example.com` stands for exactly one label.
bool nameMatches(String pattern, String host) {
  final p = pattern.toLowerCase(), h = host.toLowerCase();
  if (!p.startsWith('*.')) return p == h;
  final dot = h.indexOf('.');
  return dot > 0 && h.substring(dot) == p.substring(1);
}

class _Der {
  _Der(this.tag, this.body);
  final int tag;
  final Uint8List body;

  List<_Der> get children {
    final out = <_Der>[];
    var at = 0;
    while (at + 2 <= body.length) {
      final tag = body[at++];
      var length = body[at++];
      if (length > 127) {
        final count = length & 127;
        if (count > 4 || at + count > body.length) break;
        length = 0;
        for (var i = 0; i < count; i++) {
          length = length << 8 | body[at++];
        }
      }
      if (at + length > body.length) break;
      out.add(_Der(tag, Uint8List.sublistView(body, at, at + length)));
      at += length;
    }
    return out;
  }

  String get hex => body.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

const _rsa = '2a864886f70d010101';
const _ec = '2a8648ce3d0201';
const _curves = {
  '2a8648ce3d030107': 'P-256',
  '2b81040022': 'P-384',
  '2b81040023': 'P-521',
};
const _altNames = '551d11';

/// The DNS names and the public key of a DER certificate. Empty for one that
/// cannot be read: these are details, not worth failing a check for.
({List<String> names, String key}) readDer(Uint8List der) {
  try {
    final tbs = _Der(0, der).children.first.children.first.children;
    // The version, tagged 0xa0, is optional; the key is the sixth from the
    // serial number.
    final key = tbs[tbs.first.tag == 0xa0 ? 6 : 5].children;
    final names = <String>[];
    for (final part in tbs.where((p) => p.tag == 0xa3)) {
      for (final ext in part.children.first.children) {
        final fields = ext.children;
        if (fields.first.hex != _altNames) continue;
        names.addAll([
          for (final n in fields.last.children.first.children)
            if (n.tag == 0x82) latin1.decode(n.body),
        ]);
      }
    }
    return (names: names, key: _keyName(key));
  } catch (_) {
    return (names: const <String>[], key: '');
  }
}

String _keyName(List<_Der> key) {
  final algorithm = key.first.children;
  switch (algorithm.first.hex) {
    case _rsa:
      // The bit string starts with a count of unused bits.
      final bits = Uint8List.sublistView(key.last.body, 1);
      final modulus = _Der(0, bits).children.first.children.first.body;
      final zero = modulus.isNotEmpty && modulus.first == 0 ? 1 : 0;
      return 'RSA ${(modulus.length - zero) * 8}';
    case _ec:
      return 'EC ${_curves[algorithm.last.hex] ?? ''}'.trim();
    case '2b6570':
      return 'Ed25519';
  }
  return '';
}
