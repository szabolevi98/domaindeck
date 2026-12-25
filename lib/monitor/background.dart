import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../data/models.dart';
import '../data/storage.dart';
import 'checker.dart';
import 'home_widget.dart';
import 'log.dart';
import 'notify.dart';

/// One periodic task checks every watched site that is due. Its name is also
/// the iOS BGTaskScheduler identifier (Info.plist, AppDelegate).
const monitorTask = 'net.levente.domaindeck.monitor';

bool get _supported => Platform.isAndroid || Platform.isIOS;

/// Where the background task starts, in an isolate of its own with no app
/// running: it reads the files itself.
@pragma('vm:entry-point')
void monitorDispatcher() {
  Workmanager().executeTask((task, input) async {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      await runMonitorOnce();
    } catch (_) {
      // A crash here would only make the system back off; the next run tries
      // again.
    }
    return true;
  });
}

Future<void> runMonitorOnce() async {
  final data = AppData.fromJson(await sitesStore().load() ?? const {});
  final logs = logStore();
  final (log, events) = await runChecks(
    sites: {
      for (final s in data.sites) s.host: s.report.https || !s.report.reached,
    },
    log: MonitorLog.fromJson(await logs.load() ?? const {}),
    every: Duration(minutes: data.settings.minutes),
  );
  await logs.save(log.toJson());
  await showOnHomeScreen(data, log);
  await notifyEvents(events, language: data.settings.language);
}

Future<void> initMonitoring() async {
  if (!_supported) return;
  await Workmanager().initialize(monitorDispatcher);
  await initNotifications();
}

/// Never more often than Android's 15 minutes, and only with a network.
Future<void> scheduleMonitoring(AppData data) async {
  if (!_supported) return;
  if (data.sites.isEmpty || data.settings.minutes == 0) {
    await Workmanager().cancelByUniqueName(monitorTask);
    return;
  }
  await Workmanager().registerPeriodicTask(
    monitorTask,
    monitorTask,
    frequency: Duration(minutes: max(15, data.settings.minutes)),
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
  );
}
