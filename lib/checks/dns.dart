import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'domain.dart';

class DnsAnswer {
  const DnsAnswer(this.records, {this.signed = false});
  final List<String> records;

  /// The resolver checked the answer's DNSSEC signatures.
  final bool signed;
}

/// Looks up one type of record. Throws when nobody could be asked.
typedef DnsLookup = Future<DnsAnswer> Function(String name, String type);

const _types = {
  'A': 1,
  'NS': 2,
  'CNAME': 5,
  'MX': 15,
  'TXT': 16,
  'AAAA': 28,
  'CAA': 257,
};

/// DNS over HTTPS, since a phone's own resolver only gives addresses.
/// Cloudflare first, Google when it does not answer.
class DnsOverHttps {
  DnsOverHttps() {
    _client.connectionTimeout = const Duration(seconds: 6);
  }

  final _client = HttpClient();
  static const _servers = [
    ('cloudflare-dns.com', '/dns-query'),
    ('dns.google', '/resolve'),
  ];

  Future<DnsAnswer> lookup(String name, String type) async {
    Object? last;
    for (final (host, path) in _servers) {
      try {
        final request = await _client.getUrl(
          Uri.https(host, path, {'name': name, 'type': type, 'do': '1'}),
        );
        request.headers.set(HttpHeaders.acceptHeader, 'application/dns-json');
        final response = await request.close().timeout(
          const Duration(seconds: 8),
        );
        final body = await response.transform(utf8.decoder).join();
        if (response.statusCode != 200) {
          throw HttpException('DNS answered ${response.statusCode}');
        }
        return parseDnsJson(jsonDecode(body) as Map<String, Object?>, type);
      } on Exception catch (e) {
        last = e;
      }
    }
    throw last!;
  }

  void close() => _client.close(force: true);
}

DnsAnswer parseDnsJson(Map<String, Object?> json, String type) {
  final wanted = _types[type];
  final answers = (json['Answer'] as List? ?? []).cast<Map<String, Object?>>();
  return DnsAnswer([
    for (final a in answers)
      if (a['type'] == wanted) _clean('${a['data']}', type),
  ], signed: json['AD'] == true);
}

String _clean(String data, String type) {
  switch (type) {
    case 'TXT':
      // A long text comes in quoted pieces that belong together.
      if (!data.startsWith('"')) return data;
      return RegExp(r'"((?:[^"\\]|\\.)*)"')
          .allMatches(data)
          .map((m) => m[1]!.replaceAllMapped(RegExp(r'\\(.)'), (e) => e[1]!))
          .join();
    case 'CAA':
      return data.startsWith(r'\#') ? _caaFromHex(data) : data;
    case 'NS' || 'CNAME' || 'MX':
      return data.length > 1 && data.endsWith('.') && !data.endsWith(' .')
          ? data.substring(0, data.length - 1)
          : data;
  }
  return data;
}

/// `\# 22 00 05 69 73 ...` (RFC 3597), as Cloudflare sends a CAA record:
/// flags, the length of the tag, the tag, the value.
String _caaFromHex(String data) {
  try {
    final bytes = data
        .split(' ')
        .skip(2)
        .where((h) => h.isNotEmpty)
        .map((h) => int.parse(h, radix: 16))
        .toList();
    final end = 2 + bytes[1];
    final tag = String.fromCharCodes(bytes.sublist(2, end));
    return '${bytes[0]} $tag "${String.fromCharCodes(bytes.sublist(end))}"';
  } catch (_) {
    return data;
  }
}

class DnsInfo {
  const DnsInfo({
    this.a = const [],
    this.aaaa = const [],
    this.ns = const [],
    this.mx = const [],
    this.caa = const [],
    this.spf = const [],
    this.dmarc,
    this.signed = false,
  });

  final List<String> a;
  final List<String> aaaa;
  final List<String> ns;

  /// By preference, as `10 mail.example.com`.
  final List<String> mx;
  final List<String> caa;

  /// Every SPF record found: there should be exactly one.
  final List<String> spf;
  final String? dmarc;
  final bool signed;

  int get count =>
      a.length +
      aaaa.length +
      ns.length +
      mx.length +
      caa.length +
      spf.length +
      (dmarc == null ? 0 : 1);

  /// `0 .` says, on purpose, that the domain takes no mail (RFC 7505).
  bool get takesMail => mx.isNotEmpty && !mx.any((m) => m.endsWith(' .'));

  Map<String, Object?> toJson() => {
    'a': a,
    'aaaa': aaaa,
    'ns': ns,
    'mx': mx,
    'caa': caa,
    'spf': spf,
    'dmarc': ?dmarc,
    'signed': signed,
  };

  factory DnsInfo.fromJson(Map<String, Object?> j) {
    List<String> list(String k) => (j[k] as List? ?? []).cast<String>();
    return DnsInfo(
      a: list('a'),
      aaaa: list('aaaa'),
      ns: list('ns'),
      mx: list('mx'),
      caa: list('caa'),
      spf: list('spf'),
      dmarc: j['dmarc'] as String?,
      signed: j['signed'] as bool? ?? false,
    );
  }
}

Future<DnsInfo> readDns(String host, DnsLookup lookup) async {
  final mail = mailDomain(host);

  /// The first name, going up, that has such a record.
  Future<List<String>> climb(
    String type, {
    String prefix = '',
    bool Function(String)? where,
  }) async {
    for (final name in withParents(mail)) {
      final found = (await lookup(
        '$prefix$name',
        type,
      )).records.where(where ?? (_) => true).toList();
      if (found.isNotEmpty) return found;
    }
    return const [];
  }

  bool starts(String record, String tag) =>
      record.toLowerCase().startsWith(tag);

  final (a, aaaa, mx, txt, ns, caa, dmarc) = await (
    lookup(host, 'A'),
    lookup(host, 'AAAA'),
    lookup(mail, 'MX'),
    lookup(mail, 'TXT'),
    climb('NS'),
    climb('CAA'),
    climb('TXT', prefix: '_dmarc.', where: (r) => starts(r, 'v=dmarc1')),
  ).wait;

  int preference(String record) =>
      int.tryParse(record.split(' ').first) ?? 1 << 16;
  return DnsInfo(
    a: a.records,
    aaaa: aaaa.records,
    mx: [...mx.records]..sort((x, y) => preference(x) - preference(y)),
    ns: [...ns]..sort(),
    caa: caa,
    spf: txt.records
        .where((r) => starts(r, 'v=spf1 ') || r.toLowerCase() == 'v=spf1')
        .toList(),
    dmarc: dmarc.firstOrNull,
    signed: a.signed || aaaa.signed,
  );
}
