import 'package:domaindeck/checks/certificate.dart';
import 'package:domaindeck/checks/dns.dart';
import 'package:domaindeck/checks/fetch.dart';
import 'package:domaindeck/checks/report.dart';
import 'package:domaindeck/checks/scoring.dart';
import 'package:flutter_test/flutter_test.dart';

final time = DateTime.utc(2026, 12, 1);

CertInfo cert({int days = 60, CertProblem? problem}) => CertInfo(
  subject: 'example.com',
  issuer: "Let's Encrypt (R11)",
  from: time.add(Duration(days: days - 90)),
  until: time.add(Duration(days: days, hours: 1)),
  problem: problem,
);

const goodHeaders = {
  'strict-transport-security': ['max-age=31536000; includeSubDomains'],
  'content-security-policy': ["default-src 'self'; frame-ancestors 'none'"],
  'x-content-type-options': ['nosniff'],
  'referrer-policy': ['strict-origin-when-cross-origin'],
  'content-encoding': ['br'],
  'server': ['nginx'],
};

const goodDns = DnsInfo(
  a: ['192.0.2.1'],
  aaaa: ['2001:db8::1'],
  ns: ['ns1.example.com', 'ns2.example.com'],
  mx: ['10 mail.example.com'],
  caa: ['0 issue "letsencrypt.org"'],
  spf: ['v=spf1 mx -all'],
  dmarc: 'v=DMARC1; p=reject',
  signed: true,
);

Report site({
  int server = 100,
  int status = 200,
  Map<String, List<String>> headers = goodHeaders,
  CertInfo? certificate,
  bool https = true,
  DnsInfo? dns = goodDns,
  bool? redirectsToHttps = true,
}) => Report(
  host: 'example.com',
  time: time,
  timing: Timing(dns: 20, connect: 30, tls: 40, server: server),
  status: status,
  headers: headers,
  hops: const [Hop('https://example.com/', 200, 190)],
  cert: https ? certificate ?? cert() : null,
  https: https,
  redirectsToHttps: redirectsToHttps,
  tls13: true,
  http2: true,
  dns: dns,
);

Finding find(Report r, Topic topic) =>
    r.findings.singleWhere((f) => f.topic == topic);

void main() {
  test('a site with everything right gets a hundred', () {
    final r = site();
    expect(r.score.total, 100);
    expect(r.score.grade, Grade.a);
    expect(r.findings.where((f) => f.level != Level.good), isEmpty);
  });

  test('a bare site is not an A', () {
    final r = site(
      headers: const {
        'server': ['Apache/2.4.52 (Ubuntu)'],
      },
    );
    expect(find(r, Topic.versionLeak).value, 'Apache/2.4.52 (Ubuntu)');
    expect(find(r, Topic.csp).state, 'missing');
    expect(r.score.areas[Area.security], 35);
    expect(r.score.grade, Grade.c);
  });

  test('a bad certificate, no HTTPS or an error page is an F', () {
    for (final r in [
      site(certificate: cert(problem: CertProblem.expired)),
      site(https: false),
      site(status: 503),
    ]) {
      expect(r.score.grade, Grade.f);
    }
  });

  test('a site that turns robots away is not down', () {
    final r = site(status: 403);
    expect(find(r, Topic.serverError).level, Level.info);
    expect(r.score.grade, Grade.a);
  });

  test('a certificate about to expire holds the grade back', () {
    expect(find(site(certificate: cert(days: 15)), Topic.expiry).state, 'soon');
    final r = site(certificate: cert(days: 2));
    expect(find(r, Topic.expiry).value, '2');
    expect(r.score.total, lessThan(Grade.b.from));
  });

  test('speed', () {
    String speed(int server) =>
        find(site(server: server), Topic.responseTime).state;
    expect([510, 511, 1200, 2500].map(speed), [
      'fast',
      'fair',
      'slow',
      'verySlow',
    ]);
  });

  test('HSTS', () {
    Finding hsts(String value) => find(
      site(
        headers: {
          ...goodHeaders,
          'strict-transport-security': [value],
        },
      ),
      Topic.hsts,
    );
    expect(hsts('max-age=300').state, 'short');
    expect(hsts('max-age=0').state, 'missing');
    expect(hsts('Max-Age="31536000"').state, 'ok');
  });

  test('cookies without Secure are named', () {
    final r = site(
      headers: {
        ...goodHeaders,
        'set-cookie': ['a=; Path=/; SECURE', 'session=; HttpOnly'],
      },
    );
    expect(find(r, Topic.cookies).value, 'session');
    expect(find(r, Topic.cookies).level, Level.warn);
  });

  test('SPF', () {
    String spf(List<String> records) =>
        find(site(dns: DnsInfo(spf: records)), Topic.spf).state;
    expect(spf([]), 'missing');
    expect(spf(['v=spf1 -all', 'v=spf1 mx -all']), 'several');
    expect(spf(['v=spf1 +all']), 'open');
    expect(spf(['v=spf1 all']), 'open');
    expect(spf(['v=spf1 mx ?all']), 'neutral');
    expect(spf(['v=spf1 mx']), 'neutral');
    expect(spf(['v=spf1 include:_spf.example.com ~all']), 'ok');
    expect(spf(['v=spf1 redirect=_spf.example.com']), 'ok');
  });

  test('DMARC, whose sp= is not its p=', () {
    String dmarc(String? record) =>
        find(site(dns: DnsInfo(dmarc: record)), Topic.dmarc).state;
    expect(dmarc(null), 'missing');
    expect(dmarc('v=DMARC1; p=none; sp=reject'), 'none');
    expect(dmarc('v=DMARC1; sp=none; p=quarantine'), 'ok');
    expect(dmarc('v=DMARC1;p=Reject;rua=mailto:a@example.com'), 'ok');
  });

  test('without DNS the rest still counts', () {
    final r = site(dns: null);
    expect(r.score.areas.keys, isNot(contains(Area.mail)));
    expect(r.score.total, 100);
  });

  test('a report survives being stored', () {
    final r = site(certificate: cert(problem: CertProblem.wrongName));
    final back = Report.fromJson(r.toJson());
    expect(back.toJson(), r.toJson());
    expect(back.score.total, r.score.total);
  });
}
