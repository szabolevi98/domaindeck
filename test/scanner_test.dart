import 'package:domaindeck/checks/certificate.dart';
import 'package:domaindeck/checks/dns.dart';
import 'package:domaindeck/checks/fetch.dart';
import 'package:domaindeck/checks/http_message.dart';
import 'package:domaindeck/checks/report.dart';
import 'package:domaindeck/checks/scanner.dart';
import 'package:flutter_test/flutter_test.dart';

final cert = CertInfo(
  subject: 'x',
  issuer: 'y',
  from: DateTime(2026),
  until: DateTime(2027),
);

/// A small web: what each address answers, and a [Failure] for the rest.
Scanner scanner(
  Map<String, Object> web, {
  bool online = true,
  DnsLookup? lookup,
}) => Scanner(
  online: () async => online,
  probe: (_) async => (tls13: true, http2: true),
  lookup: lookup ?? (_, _) async => const DnsAnswer([]),
  fetchUrl: (url) async {
    final answer = web['$url'] ?? Failure.refused;
    if (answer is Failure) throw FetchException(answer);
    return Fetched(
      url: url,
      address: '192.0.2.1',
      timing: const Timing(dns: 1, connect: 2, tls: 3, server: 4),
      cert: url.scheme == 'https' ? cert : null,
      head: answer is String
          ? HttpHead(301, {
              'location': [answer],
            })
          : answer as HttpHead,
    );
  },
);

const ok = HttpHead(200, {
  'server': ['nginx'],
  'x-secret': ['1'],
  'set-cookie': ['id=abc; Secure'],
});

void main() {
  test('follows redirects and checks plain HTTP', () async {
    final done = <Area>[];
    final r = await scanner({
      'https://a.test/': 'https://www.a.test/',
      'https://www.a.test/': '/en#top',
      'https://www.a.test/en': ok,
      'http://a.test/': 'https://a.test/',
    }).scan('a.test', onDone: done.add);
    expect(r.hops.map((h) => h.url), [
      'https://a.test/',
      'https://www.a.test/',
      'https://www.a.test/en',
    ]);
    expect(r.https, isTrue);
    expect(r.redirectsToHttps, isTrue);
    expect(r.timing!.total, 10);
    expect(done.toSet(), Area.values.toSet());
  });

  test('keeps no cookie values and no other headers', () async {
    final r = await scanner({'https://a.test/': ok}).scan('a.test');
    expect(r.headers, {
      'server': ['nginx'],
      'set-cookie': ['id=; Secure'],
    });
    expect(r.redirectsToHttps, isNull);
  });

  test('a site with only HTTP is reached, and marked down', () async {
    final r = await scanner({'http://a.test/': ok}).scan('a.test');
    expect(r.reached, isTrue);
    expect(r.https, isFalse);
    expect(r.redirectsToHttps, isFalse);
  });

  test('a redirect loop ends', () async {
    final r = await scanner({'https://a.test/': 'https://a.test/'})
        .scan('a.test');
    expect(r.hops.length, 6);
    expect(r.status, 301);
  });

  test('a dead site is a report, a phone offline is not', () async {
    final r = await scanner({}).scan('a.test');
    expect(r.failure, Failure.refused);
    expect(r.score.total, 0);
    expect(
      () => scanner({}, online: false).scan('a.test'),
      throwsA(isA<OfflineException>()),
    );
  });

  test('no DNS service leaves the rest standing', () async {
    final r = await scanner(
      {'https://a.test/': ok},
      lookup: (_, _) async => throw const FormatException('no'),
    ).scan('a.test');
    expect(r.dns, isNull);
    expect(r.reached, isTrue);
  });
}
