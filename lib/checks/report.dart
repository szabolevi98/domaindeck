import 'certificate.dart';
import 'dns.dart';
import 'fetch.dart';
import 'scoring.dart';

/// What a check looks at, in the order it is shown.
enum Area { speed, certificate, security, mail, dns }

enum Level { good, info, warn, bad }

/// Everything a check can say. The words are in the translations; what each
/// one costs is in scoring.dart.
enum Topic {
  responseTime,
  serverError,
  redirects,
  http2,
  compression,
  certificate,
  expiry,
  tls13,
  https,
  httpsRedirect,
  hsts,
  csp,
  framing,
  sniffing,
  referrer,
  cookies,
  versionLeak,
  spf,
  dmarc,
  mx,
  dnssec,
  caa,
  ipv6,
  nameServers,
}

/// One thing found out about a site. [state] tells the cases of a topic
/// apart, such as a policy that is `missing` from one that is `weak`.
class Finding {
  const Finding(
    this.area,
    this.topic,
    this.level, {
    this.state = 'ok',
    this.cost = 0,
    this.value,
  });

  final Area area;
  final Topic topic;
  final Level level;
  final String state;

  /// Points taken off the hundred of its area.
  final int cost;

  /// What was seen: a header, a record, a number.
  final String? value;
}

/// One step on the way to the page.
class Hop {
  const Hop(this.url, this.status, this.ms);
  final String url;
  final int status;
  final int ms;

  Map<String, Object?> toJson() => {'url': url, 'status': status, 'ms': ms};

  factory Hop.fromJson(Map<String, Object?> j) =>
      Hop(j['url'] as String, j['status'] as int, j['ms'] as int);
}

/// What was measured, before any judgement. This is what is stored; findings
/// and scores are worked out from it, so better rules also apply to old
/// checks.
class Report {
  const Report({
    required this.host,
    required this.time,
    this.failure,
    this.timing,
    this.address,
    this.status,
    this.headers = const {},
    this.hops = const [],
    this.cert,
    this.https = false,
    this.redirectsToHttps,
    this.tls13,
    this.http2,
    this.dns,
  });

  final String host;
  final DateTime time;

  /// Set when the site could not be reached at all.
  final Failure? failure;

  final Timing? timing;
  final String? address;
  final int? status;
  final Map<String, List<String>> headers;
  final List<Hop> hops;
  final CertInfo? cert;

  /// The page came over HTTPS.
  final bool https;

  /// Whether `http://` leads to `https://`; null when nothing answers there.
  final bool? redirectsToHttps;
  final bool? tls13;
  final bool? http2;

  /// Null when no DNS service could be asked.
  final DnsInfo? dns;

  bool get reached => failure == null;

  List<Finding> get findings => judge(this);
  Score get score => Score.of(this);

  Map<String, Object?> toJson() => {
    'host': host,
    'time': time.toIso8601String(),
    'failure': ?failure?.name,
    'timing': ?timing?.toJson(),
    'address': ?address,
    'status': ?status,
    'headers': headers,
    'hops': [for (final h in hops) h.toJson()],
    'cert': ?cert?.toJson(),
    'https': https,
    'redirectsToHttps': ?redirectsToHttps,
    'tls13': ?tls13,
    'http2': ?http2,
    'dns': ?dns?.toJson(),
  };

  factory Report.fromJson(Map<String, Object?> j) {
    T? part<T>(String key, T Function(Map<String, Object?>) read) =>
        j[key] == null ? null : read(j[key] as Map<String, Object?>);
    return Report(
      host: j['host'] as String,
      time: DateTime.parse(j['time'] as String),
      failure: Failure.values.asNameMap()[j['failure']],
      timing: part('timing', Timing.fromJson),
      address: j['address'] as String?,
      status: j['status'] as int?,
      headers: {
        for (final e in (j['headers'] as Map? ?? {}).entries)
          e.key as String: (e.value as List).cast<String>(),
      },
      hops: [
        for (final h in j['hops'] as List? ?? [])
          Hop.fromJson(h as Map<String, Object?>),
      ],
      cert: part('cert', CertInfo.fromJson),
      https: j['https'] as bool? ?? false,
      redirectsToHttps: j['redirectsToHttps'] as bool?,
      tls13: j['tls13'] as bool?,
      http2: j['http2'] as bool?,
      dns: part('dns', DnsInfo.fromJson),
    );
  }
}
