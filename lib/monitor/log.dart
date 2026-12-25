import '../checks/fetch.dart';

/// Why a check counted as down.
enum Problem {
  noSuchName,
  refused,
  timeout,
  tls,
  notHttp,
  dropped,
  serverError,
  certificate;

  static Problem of(Failure f) => values.byName(f.name);
}

/// One look at a site: how long it took, or what was wrong.
class Check {
  const Check(this.time, {this.ms, this.problem});
  final DateTime time;
  final int? ms;
  final Problem? problem;

  bool get up => problem == null;

  Map<String, Object?> toJson() => {
    't': time.millisecondsSinceEpoch,
    'ms': ?ms,
    'p': ?problem?.name,
  };

  factory Check.fromJson(Map<String, Object?> j) => Check(
    DateTime.fromMillisecondsSinceEpoch(j['t'] as int),
    ms: j['ms'] as int?,
    problem: Problem.values.asNameMap()[j['p']],
  );
}

class Outage {
  const Outage(this.from, this.until, this.problem);
  final DateTime from;

  /// Null while it lasts.
  final DateTime? until;
  final Problem problem;
}

class SiteLog {
  const SiteLog({this.checks = const [], this.warned});

  /// Oldest first.
  final List<Check> checks;

  /// The certificate warning last given, so it is given once.
  final String? warned;

  Check? get last => checks.lastOrNull;

  static const _days = 30;

  SiteLog add(Check check, {String? warned}) {
    final oldest = check.time.subtract(const Duration(days: _days));
    return SiteLog(
      checks: [...checks.where((c) => c.time.isAfter(oldest)), check],
      warned: warned ?? this.warned,
    );
  }

  /// When the outage going on now began.
  DateTime? get downSince =>
      outages.firstOrNull?.until == null ? outages.firstOrNull?.from : null;

  /// Newest first. One lasts until the first check that found the site up.
  List<Outage> get outages {
    final out = <Outage>[];
    Check? start;
    for (final c in checks) {
      if (c.up && start != null) {
        out.add(Outage(start.time, c.time, start.problem!));
        start = null;
      } else if (!c.up) {
        start ??= c;
      }
    }
    if (start != null) out.add(Outage(start.time, null, start.problem!));
    return out.reversed.toList();
  }

  /// The share of [window] the site was up, or null before there are two
  /// checks to tell from. What a check found holds until the next one.
  double? uptime(Duration window, DateTime now) {
    final from = now.subtract(window);
    var known = Duration.zero, up = Duration.zero;
    for (final (i, c) in checks.indexed) {
      final end = i + 1 < checks.length ? checks[i + 1].time : now;
      final start = c.time.isBefore(from) ? from : c.time;
      if (!end.isAfter(start)) continue;
      known += end.difference(start);
      if (c.up) up += end.difference(start);
    }
    return checks.length < 2 || known == Duration.zero
        ? null
        : up.inMilliseconds / known.inMilliseconds;
  }

  Map<String, Object?> toJson() => {
    'checks': [for (final c in checks) c.toJson()],
    'warned': ?warned,
  };

  factory SiteLog.fromJson(Map<String, Object?> j) => SiteLog(
    checks: [
      for (final c in j['checks'] as List? ?? [])
        Check.fromJson(c as Map<String, Object?>),
    ],
    warned: j['warned'] as String?,
  );
}

class MonitorLog {
  const MonitorLog([this.sites = const {}]);
  final Map<String, SiteLog> sites;

  SiteLog operator [](String host) => sites[host] ?? const SiteLog();

  MonitorLog without(String host) => MonitorLog({...sites}..remove(host));

  Map<String, Object?> toJson() => {
    for (final e in sites.entries) e.key: e.value.toJson(),
  };

  factory MonitorLog.fromJson(Map<String, Object?> j) => MonitorLog({
    for (final e in j.entries)
      e.key: SiteLog.fromJson(e.value as Map<String, Object?>),
  });
}
