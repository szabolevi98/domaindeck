import 'dart:math';

import 'package:flutter_riverpod/misc.dart' show Override;

import '../checks/certificate.dart';
import '../checks/dns.dart';
import '../checks/fetch.dart';
import '../checks/report.dart';
import '../checks/scanner.dart';
import '../data/app_data.dart';
import '../data/models.dart';
import '../data/storage.dart';
import '../monitor/log.dart';

/// Invented sites for the screenshots, with no network:
/// `flutter run --dart-define=DOMAINDECK_DEMO=true`.
const demoMode = bool.fromEnvironment('DOMAINDECK_DEMO');

const _good = {
  'server': ['nginx'],
  'content-encoding': ['br'],
  'strict-transport-security': ['max-age=31536000; includeSubDomains'],
  'content-security-policy': ["default-src 'self'; frame-ancestors 'none'"],
  'x-content-type-options': ['nosniff'],
  'referrer-policy': ['strict-origin-when-cross-origin'],
};

const _shop = {
  'server': ['Apache/2.4.58 (Ubuntu)'],
  'content-encoding': ['gzip'],
  'x-frame-options': ['SAMEORIGIN'],
  'x-content-type-options': ['nosniff'],
  'set-cookie': ['session=; Path=/; HttpOnly'],
};

Report demoReport(String host, {DateTime? at}) {
  final time = at ?? DateTime.now().subtract(const Duration(minutes: 2));
  if (host == 'old-blog.example') {
    return Report(host: host, time: time, failure: Failure.timeout);
  }
  final shop = host == 'webshop.example';
  final days = shop ? 9 : 74;
  return Report(
    host: host,
    time: time,
    timing: shop
        ? const Timing(dns: 41, connect: 58, tls: 97, server: 624)
        : const Timing(dns: 24, connect: 31, tls: 48, server: 142),
    address: '192.0.2.10',
    status: 200,
    headers: shop ? _shop : _good,
    hops: [
      Hop('https://$host/', 301, 96),
      Hop('https://www.$host/', 200, shop ? 820 : 245),
    ],
    cert: CertInfo(
      subject: host,
      issuer: "Let's Encrypt (R11)",
      from: time.subtract(Duration(days: 90 - days)),
      until: time.add(Duration(days: days, hours: 5)),
      names: [host, 'www.$host'],
      key: 'EC P-256',
    ),
    https: true,
    redirectsToHttps: true,
    tls13: true,
    http2: !shop,
    dns: DnsInfo(
      a: const ['192.0.2.10'],
      aaaa: shop ? const [] : const ['2001:db8::10'],
      ns: ['ns1.$host', 'ns2.$host'],
      mx: ['10 mail.$host'],
      caa: shop ? const [] : const ['0 issue "letsencrypt.org"'],
      spf: const ['v=spf1 mx include:_spf.mail.example ~all'],
      dmarc:
          'v=DMARC1; p=${shop ? 'none' : 'quarantine'}; rua=mailto:dmarc@$host',
      signed: false,
    ),
  );
}

AppData demoData() => AppData(
  sites: [
    for (final h in ['studio.example', 'webshop.example', 'old-blog.example'])
      Site(host: h, report: demoReport(h)),
  ],
);

MonitorLog demoLog() {
  final random = Random(7);
  final now = DateTime.now();
  SiteLog log(int ms, {int downAt = -1, int downFor = 0}) => SiteLog(
    checks: [
      for (var i = 0; i < 24 * 30; i++)
        i >= downAt && i < downAt + downFor
            ? Check(
                now.subtract(Duration(hours: 24 * 30 - i)),
                problem: Problem.timeout,
              )
            : Check(
                now.subtract(Duration(hours: 24 * 30 - i)),
                ms:
                    ms +
                    (40 * sin(i / 24 * 2 * pi)).round() +
                    random.nextInt(ms ~/ 4) +
                    (random.nextInt(30) == 0 ? ms : 0),
              ),
    ],
  );
  return MonitorLog({
    'studio.example': log(215),
    'webshop.example': log(690, downAt: 610, downFor: 3),
    'old-blog.example': log(300, downAt: 714, downFor: 6),
  });
}

class DemoScanner extends Scanner {
  @override
  Future<Report> scan(String host, {void Function(Area area)? onDone}) async {
    for (final area in Area.values) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      onDone?.call(area);
    }
    return demoReport(host, at: DateTime.now());
  }
}

List<Override> demoOverrides() => [
  systemProvider.overrideWithValue(false),
  scannerProvider.overrideWithValue(DemoScanner()),
  sitesStoreProvider.overrideWithValue(MemoryStore(demoData().toJson())),
  logStoreProvider.overrideWithValue(MemoryStore(demoLog().toJson())),
];
