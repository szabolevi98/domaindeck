import 'dart:math';

import 'report.dart';

enum Grade {
  a(90),
  b(80),
  c(70),
  d(55),
  e(40),
  f(0);

  const Grade(this.from);

  /// The lowest score that still earns it.
  final int from;

  String get letter => name.toUpperCase();

  static Grade of(int score) => values.firstWhere((g) => score >= g.from);
}

/// How much each area counts for in the whole.
const weights = {
  Area.speed: 20,
  Area.certificate: 25,
  Area.security: 30,
  Area.mail: 15,
  Area.dns: 10,
};

class Score {
  const Score(this.total, this.areas);

  final int total;

  /// The areas that could be checked, each out of a hundred.
  final Map<Area, int> areas;

  Grade get grade => Grade.of(total);

  factory Score.of(Report r) {
    if (!r.reached) return const Score(0, {});
    final findings = r.findings;
    final areas = <Area, int>{};
    for (final area in Area.values) {
      final own = findings.where((f) => f.area == area);
      if (own.isEmpty) continue;
      areas[area] = max(0, 100 - own.fold(0, (sum, f) => sum + f.cost));
    }
    final weight = areas.keys.fold(0, (sum, a) => sum + weights[a]!);
    final average =
        areas.entries.fold(0, (sum, e) => sum + e.value * weights[e.key]!) /
        weight;

    // Some faults outweigh everything that is right: a visitor who is met by
    // a browser warning or an error page never sees the rest.
    var most = 100;
    if (!r.https || r.cert?.problem != null) most = Grade.e.from - 1;
    if ((r.status ?? 0) >= 500) most = Grade.e.from - 1;
    if (r.cert?.expiresVerySoon(r.time) ?? false) {
      most = min(most, Grade.b.from - 1);
    }
    return Score(min(average.round(), most), areas);
  }
}

/// Goes through what was measured and says what is right and wrong with it.
List<Finding> judge(Report r) => r.reached
    ? [
        ..._speed(r),
        ..._certificate(r),
        ..._security(r),
        ..._mail(r),
        ..._dns(r),
      ]
    : const [];

Iterable<Finding> _speed(Report r) sync* {
  final total = r.timing?.total;
  if (total != null) {
    final (level, state, cost) = switch (total) {
      <= 600 => (Level.good, 'fast', 0),
      <= 1200 => (Level.warn, 'fair', 25),
      <= 2500 => (Level.warn, 'slow', 50),
      _ => (Level.bad, 'verySlow', 80),
    };
    yield Finding(
      Area.speed,
      Topic.responseTime,
      level,
      state: state,
      cost: cost,
      value: '$total ms',
    );
  }
  final status = r.status ?? 200;
  if (status >= 400) {
    // Many sites turn away anything that is not a browser with a 403, which
    // says nothing about how their visitors fare.
    yield Finding(
      Area.speed,
      Topic.serverError,
      status >= 500 ? Level.bad : Level.info,
      state: status >= 500 ? 'server' : 'client',
      cost: status >= 500 ? 100 : 0,
      value: '$status',
    );
  }
  final redirects = r.hops.length - 1;
  if (redirects > 0) {
    yield Finding(
      Area.speed,
      Topic.redirects,
      redirects > 2 ? Level.warn : Level.good,
      state: redirects > 2 ? 'many' : 'ok',
      cost: redirects > 2 ? 15 : 0,
      value: '$redirects',
    );
  }
  if (r.https && r.http2 != null) {
    yield _either(Area.speed, Topic.http2, r.http2!, cost: 10);
  }
  if (r.headers.isNotEmpty && status < 400) {
    final encoding = r.headers['content-encoding']?.join(', ');
    yield _either(
      Area.speed,
      Topic.compression,
      encoding != null,
      cost: 10,
      value: encoding,
    );
  }
}

Iterable<Finding> _certificate(Report r) sync* {
  final cert = r.cert;
  if (!r.https || cert == null) {
    yield const Finding(
      Area.certificate,
      Topic.certificate,
      Level.bad,
      state: 'missing',
      cost: 100,
    );
    return;
  }
  final problem = cert.problem;
  yield Finding(
    Area.certificate,
    Topic.certificate,
    problem == null ? Level.good : Level.bad,
    state: problem?.name ?? 'ok',
    cost: problem == null ? 0 : 100,
    value: cert.issuer,
  );
  if (problem == null) {
    final (level, state, cost) = cert.expiresVerySoon(r.time)
        ? (Level.bad, 'verySoon', 60)
        : cert.expiresSoon(r.time)
        ? (Level.warn, 'soon', 30)
        : (Level.good, 'ok', 0);
    yield Finding(
      Area.certificate,
      Topic.expiry,
      level,
      state: state,
      cost: cost,
      value: '${cert.daysLeft(r.time)}',
    );
  }
  if (r.tls13 != null) {
    yield _either(Area.certificate, Topic.tls13, r.tls13!, cost: 15);
  }
}

Iterable<Finding> _security(Report r) sync* {
  yield Finding(
    Area.security,
    Topic.https,
    r.https ? Level.good : Level.bad,
    state: r.https ? 'ok' : 'missing',
    cost: r.https ? 0 : 60,
  );
  if (r.https && r.redirectsToHttps != null) {
    yield _either(
      Area.security,
      Topic.httpsRedirect,
      r.redirectsToHttps!,
      cost: 25,
      missing: Level.bad,
    );
  }

  String? header(String name) => r.headers[name]?.join(', ');

  if (r.https) {
    final hsts = header('strict-transport-security');
    final age = int.tryParse(
      RegExp(
            r'max-age\s*=\s*"?(\d+)',
            caseSensitive: false,
          ).firstMatch(hsts ?? '')?[1] ??
          '',
    );
    final (level, state, cost) = age == null || age == 0
        ? (Level.warn, 'missing', 20)
        // Half a year, which is what most audits ask for.
        : age < 15768000
        ? (Level.warn, 'short', 10)
        : (Level.good, 'ok', 0);
    yield Finding(
      Area.security,
      Topic.hsts,
      level,
      state: state,
      cost: cost,
      value: hsts,
    );
  }

  final csp = header('content-security-policy');
  final trial = header('content-security-policy-report-only');
  yield Finding(
    Area.security,
    Topic.csp,
    csp != null ? Level.good : Level.warn,
    state: csp != null
        ? 'ok'
        : trial != null
        ? 'reportOnly'
        : 'missing',
    cost: csp != null
        ? 0
        : trial != null
        ? 10
        : 15,
    value: csp ?? trial,
  );

  final frame = header('x-frame-options');
  final ancestors = csp?.toLowerCase().contains('frame-ancestors') ?? false;
  yield _either(
    Area.security,
    Topic.framing,
    frame != null || ancestors,
    cost: 10,
    value: frame ?? (ancestors ? 'CSP frame-ancestors' : null),
  );

  final sniffing = header('x-content-type-options');
  yield _either(
    Area.security,
    Topic.sniffing,
    sniffing?.toLowerCase().contains('nosniff') ?? false,
    cost: 10,
    value: sniffing,
  );

  final referrer = header('referrer-policy');
  yield _either(
    Area.security,
    Topic.referrer,
    referrer != null,
    cost: 5,
    value: referrer,
  );

  final cookies = r.headers['set-cookie'] ?? const [];
  if (cookies.isNotEmpty && r.https) {
    final open = [
      for (final c in cookies)
        if (!c
            .split(';')
            .skip(1)
            .any((p) => p.trim().toLowerCase() == 'secure'))
          c.split('=').first.trim(),
    ];
    yield _either(
      Area.security,
      Topic.cookies,
      open.isEmpty,
      cost: 10,
      value: open.isEmpty ? '${cookies.length}' : open.join(', '),
    );
  }

  final leaks = [
    for (final name in ['server', 'x-powered-by', 'x-aspnet-version'])
      if (header(name) case final v? when RegExp(r'\d+\.\d').hasMatch(v)) v,
  ];
  yield _either(
    Area.security,
    Topic.versionLeak,
    leaks.isEmpty,
    cost: 5,
    value: leaks.isEmpty ? null : leaks.join(', '),
  );
}

Iterable<Finding> _mail(Report r) sync* {
  final dns = r.dns;
  if (dns == null) return;
  yield Finding(
    Area.mail,
    Topic.mx,
    dns.takesMail ? Level.good : Level.info,
    state: dns.takesMail ? 'ok' : 'missing',
    value: dns.takesMail ? dns.mx.join('\n') : null,
  );

  final (spfLevel, spfState, spfCost) = switch (dns.spf) {
    [] => (Level.bad, 'missing', 40),
    [_, _, ...] => (Level.bad, 'several', 40),
    [final one] => switch (_allRule(one)) {
      '+' => (Level.bad, 'open', 40),
      '?' => (Level.warn, 'neutral', 20),
      _ => (Level.good, 'ok', 0),
    },
  };
  yield Finding(
    Area.mail,
    Topic.spf,
    spfLevel,
    state: spfState,
    cost: spfCost,
    value: dns.spf.isEmpty ? null : dns.spf.join('\n'),
  );

  final policy = RegExp(
    r';\s*p\s*=\s*(\w+)',
    caseSensitive: false,
  ).firstMatch(dns.dmarc ?? '')?[1]?.toLowerCase();
  final (dmarcLevel, dmarcState, dmarcCost) = switch (policy) {
    'reject' || 'quarantine' => (Level.good, 'ok', 0),
    null => (Level.bad, 'missing', 50),
    _ => (Level.warn, 'none', 25),
  };
  yield Finding(
    Area.mail,
    Topic.dmarc,
    dmarcLevel,
    state: dmarcState,
    cost: dmarcCost,
    value: dns.dmarc,
  );
}

/// What an SPF record says about everybody it does not list: `-`, `~`, `?`
/// or `+`. One that hands over to another record is taken at its word, and
/// one that says nothing means `?`.
String _allRule(String spf) {
  final terms = spf.toLowerCase().split(RegExp(r'\s+'));
  for (final t in terms) {
    if (t == 'all') return '+';
    if (t.length == 4 && t.endsWith('all')) return t[0];
  }
  return terms.any((t) => t.startsWith('redirect=')) ? '-' : '?';
}

Iterable<Finding> _dns(Report r) sync* {
  final dns = r.dns;
  if (dns == null) return;
  yield _either(
    Area.dns,
    Topic.nameServers,
    dns.ns.length != 1,
    cost: 30,
    value: dns.ns.isEmpty ? null : dns.ns.join('\n'),
  );
  yield _either(Area.dns, Topic.dnssec, dns.signed, cost: 15);
  yield _either(
    Area.dns,
    Topic.caa,
    dns.caa.isNotEmpty,
    cost: 10,
    value: dns.caa.isEmpty ? null : dns.caa.join('\n'),
  );
  yield _either(
    Area.dns,
    Topic.ipv6,
    dns.aaaa.isNotEmpty,
    cost: 10,
    value: dns.aaaa.isEmpty ? null : dns.aaaa.join('\n'),
  );
}

Finding _either(
  Area area,
  Topic topic,
  bool ok, {
  required int cost,
  Level missing = Level.warn,
  String? value,
}) => Finding(
  area,
  topic,
  ok ? Level.good : missing,
  state: ok ? 'ok' : 'missing',
  cost: ok ? 0 : cost,
  value: value,
);
