import '../checks/certificate.dart';
import '../checks/fetch.dart';
import '../checks/scanner.dart' show Fetch;
import 'log.dart';

enum EventKind { down, recovered, certificate }

/// Something worth telling about.
class MonitorEvent {
  const MonitorEvent(
    this.host,
    this.kind, {
    this.problem,
    this.downFor,
    this.days,
  });

  final String host;
  final EventKind kind;
  final Problem? problem;
  final Duration? downFor;
  final int? days;
}

/// The quick look the background takes: the page and its certificate.
Future<(Check, CertInfo?)> look(
  String host,
  Fetch fetchUrl, {
  required bool https,
  required DateTime Function() now,
}) async {
  try {
    final got = await fetchUrl(
      https ? Uri.https(host, '/') : Uri.http(host, '/'),
    );
    final problem = got.cert?.problem != null
        ? Problem.certificate
        : got.head.status >= 500
        ? Problem.serverError
        : null;
    return (Check(now(), ms: got.timing.total, problem: problem), got.cert);
  } on FetchException catch (e) {
    return (Check(now(), problem: Problem.of(e.failure)), null);
  }
}

/// Looks at the [sites] that are due (host, and whether it has HTTPS), and
/// says what changed since the last time.
///
/// A failed look is tried again after [retryAfter] before it counts, and none
/// counts while the phone itself is offline.
Future<(MonitorLog, List<MonitorEvent>)> runChecks({
  required Map<String, bool> sites,
  required MonitorLog log,
  required Duration every,
  Fetch fetchUrl = fetch,
  Future<bool> Function() online = internetReachable,
  DateTime Function() now = DateTime.now,
  Duration retryAfter = const Duration(seconds: 15),
}) async {
  // The system is not punctual: a site seen a bit less than a period ago is
  // due too, or it would be skipped every other time.
  final due = sites.keys.where((host) {
    final last = log[host].last;
    return last == null || now().difference(last.time) >= every * 0.8;
  }).toList();

  final seen = <String, (Check, CertInfo?)>{};
  Future<void> lookAt(Iterable<String> hosts) => Future.wait([
    for (final h in hosts)
      look(h, fetchUrl, https: sites[h]!, now: now).then((r) => seen[h] = r),
  ]);

  await lookAt(due);
  final failed = due.where((h) => !seen[h]!.$1.up).toList();
  if (failed.isNotEmpty) {
    await Future<void>.delayed(retryAfter);
    await lookAt(failed);
    if (failed.any((h) => !seen[h]!.$1.up) && !await online()) {
      seen.removeWhere((_, r) => !r.$1.up);
    }
  }

  final next = {...log.sites}..removeWhere((h, _) => !sites.containsKey(h));
  final events = <MonitorEvent>[];
  for (final MapEntry(key: host, value: (check, cert)) in seen.entries) {
    final before = log[host];
    final wasUp = before.last?.up ?? true;
    if (wasUp && !check.up) {
      events.add(MonitorEvent(host, EventKind.down, problem: check.problem));
    } else if (!wasUp && check.up) {
      events.add(
        MonitorEvent(
          host,
          EventKind.recovered,
          downFor: check.time.difference(before.downSince ?? check.time),
        ),
      );
    }
    final warning = _certWarning(cert, check.time);
    if (warning != null && warning != before.warned) {
      events.add(
        MonitorEvent(
          host,
          EventKind.certificate,
          days: cert!.daysLeft(check.time),
        ),
      );
    }
    next[host] = before.add(check, warned: warning);
  }
  return (MonitorLog(next), events);
}

/// Names the warning a certificate calls for: once when it should have been
/// renewed, and once more shortly before the end.
String? _certWarning(CertInfo? cert, DateTime now) {
  if (cert == null || cert.problem != null || !cert.expiresSoon(now)) {
    return null;
  }
  final stage = cert.expiresVerySoon(now) ? 'last' : 'first';
  return '$stage ${cert.until.toIso8601String()}';
}
