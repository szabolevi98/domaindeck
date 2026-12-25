import 'dart:convert';
import 'dart:io';

import 'package:home_widget/home_widget.dart';

import '../checks/domain.dart';
import '../data/models.dart';
import 'log.dart';
import 'notify.dart';

/// Hands the Android home screen widget what it shows: finished words, so
/// the Kotlin side has nothing to work out.
Future<void> showOnHomeScreen(AppData data, MonitorLog log) async {
  if (!Platform.isAndroid) return;
  final l = backgroundStrings(data.settings.language);
  final rows = [
    for (final s in data.sites.take(5))
      () {
        final status = SiteStatus.of(s, log[s.host]);
        return {
          'name': displayDomain(s.host),
          'detail': status.up
              ? (status.ms == null ? '' : l.milliseconds(status.ms!))
              : l.statusDown,
          'grade': s.report.reached ? s.report.score.grade.letter : '–',
          'up': status.up,
        };
      }(),
  ];
  await HomeWidget.saveWidgetData('rows', jsonEncode(rows));
  await HomeWidget.saveWidgetData('empty', l.widgetEmpty);
  await HomeWidget.updateWidget(androidName: 'SitesWidget');
}

/// How a site is, by the newer of its last full check and last quick look.
class SiteStatus {
  const SiteStatus(this.time, {required this.up, this.ms, this.problem});

  final DateTime time;
  final bool up;
  final int? ms;
  final Problem? problem;

  factory SiteStatus.of(Site site, SiteLog log) {
    final r = site.report, last = log.last;
    if (last != null && last.time.isAfter(r.time)) {
      return SiteStatus(
        last.time,
        up: last.up,
        ms: last.ms,
        problem: last.problem,
      );
    }
    final problem = r.failure != null
        ? Problem.of(r.failure!)
        : r.cert?.problem != null
        ? Problem.certificate
        : (r.status ?? 0) >= 500
        ? Problem.serverError
        : null;
    return SiteStatus(
      r.time,
      up: problem == null,
      ms: r.timing?.total,
      problem: problem,
    );
  }
}
