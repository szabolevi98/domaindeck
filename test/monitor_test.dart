import 'package:domaindeck/checks/certificate.dart';
import 'package:domaindeck/checks/fetch.dart';
import 'package:domaindeck/checks/http_message.dart';
import 'package:domaindeck/monitor/checker.dart';
import 'package:domaindeck/monitor/log.dart';
import 'package:flutter_test/flutter_test.dart';

final start = DateTime(2026, 12, 1, 12);

void main() {
  late DateTime now;
  late List<Object> answers;
  late bool online;
  late MonitorLog log;
  var asked = 0;
  var daysLeft = 60;
  CertProblem? problem;

  setUp(() {
    now = start;
    answers = [];
    online = true;
    log = const MonitorLog();
    asked = 0;
    daysLeft = 60;
    problem = null;
  });

  Future<List<MonitorEvent>> run({Map<String, bool>? sites}) async {
    final (next, events) = await runChecks(
      sites: sites ?? {'a.test': true},
      log: log,
      every: const Duration(hours: 1),
      now: () => now,
      online: () async => online,
      retryAfter: Duration.zero,
      fetchUrl: (url) async {
        asked++;
        final answer = answers.length > 1
            ? answers.removeAt(0)
            : answers.single;
        if (answer is Failure) throw FetchException(answer);
        return Fetched(
          url: url,
          address: '',
          timing: const Timing(dns: 1, connect: 1, tls: 1, server: 7),
          head: HttpHead(answer as int, const {}),
          cert: CertInfo(
            subject: '',
            issuer: '',
            from: start.add(Duration(days: daysLeft - 90)),
            until: start.add(Duration(days: daysLeft)),
            problem: problem,
          ),
        );
      },
    );
    log = next;
    return events;
  }

  void later(Duration d) => now = now.add(d);

  test('says once that a site went down, and how long it was', () async {
    answers = [200];
    expect(await run(), isEmpty);
    later(const Duration(hours: 1));
    answers = [Failure.timeout];
    final down = (await run()).single;
    expect(down.kind, EventKind.down);
    expect(down.problem, Problem.timeout);
    later(const Duration(hours: 1));
    expect(await run(), isEmpty);
    later(const Duration(hours: 1));
    answers = [200];
    final up = (await run()).single;
    expect(up.kind, EventKind.recovered);
    expect(up.downFor, const Duration(hours: 2));
    expect(log['a.test'].checks.length, 4);
  });

  test('a blip does not count', () async {
    answers = [Failure.dropped, 200];
    expect(await run(), isEmpty);
    expect(log['a.test'].last!.up, isTrue);
    expect(asked, 2);
  });

  test('nothing counts while the phone is offline', () async {
    answers = [Failure.noSuchName];
    online = false;
    expect(await run(), isEmpty);
    expect(log['a.test'].checks, isEmpty);
  });

  test('a server error and a bad certificate are down, a 404 is not', () async {
    answers = [502];
    expect((await run()).single.problem, Problem.serverError);
    log = const MonitorLog();
    answers = [404];
    expect(await run(), isEmpty);
    log = const MonitorLog();
    problem = CertProblem.expired;
    expect((await run()).single.problem, Problem.certificate);
  });

  test('warns of a certificate twice in all', () async {
    answers = [200];
    daysLeft = 15;
    expect((await run()).single.kind, EventKind.certificate);
    later(const Duration(days: 1));
    expect(await run(), isEmpty);
    later(const Duration(days: 9));
    expect((await run()).single.days, 5);
    later(const Duration(days: 1));
    expect(await run(), isEmpty);
  });

  test(
    'skips sites that are not due, forgets those no longer watched',
    () async {
      answers = [200];
      await run(sites: {'a.test': true, 'b.test': true});
      expect(asked, 2);
      later(const Duration(minutes: 30));
      await run(sites: {'a.test': true});
      expect(asked, 2);
      expect(log.sites.keys, ['a.test']);
      // A little early is close enough.
      later(const Duration(minutes: 25));
      await run();
      expect(asked, 3);
    },
  );

  test('uptime is by time, not by the number of checks', () {
    Check at(int hour, [Problem? p]) =>
        Check(start.add(Duration(hours: hour)), problem: p);
    final log = SiteLog(checks: [at(0), at(1, Problem.refused), at(2), at(9)]);
    final end = start.add(const Duration(hours: 10));
    expect(log.uptime(const Duration(days: 1), end), 0.9);
    expect(log.uptime(const Duration(hours: 5), end), 1);
    expect(SiteLog(checks: [at(0)]).uptime(const Duration(days: 1), end), null);
    expect(log.outages.single.until, start.add(const Duration(hours: 2)));
  });

  test('keeps thirty days and survives being stored', () {
    var log = const SiteLog();
    for (var d = 0; d < 40; d++) {
      log = log.add(
        Check(
          start.add(Duration(days: d)),
          ms: d == 39 ? null : d,
          problem: d == 39 ? Problem.tls : null,
        ),
        warned: 'first x',
      );
    }
    expect(log.checks.length, 30);
    expect(log.downSince, start.add(const Duration(days: 39)));
    final back = MonitorLog.fromJson(MonitorLog({'a': log}).toJson())['a'];
    expect(back.toJson(), log.toJson());
    expect(back.warned, 'first x');
  });
}
