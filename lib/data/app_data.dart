import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../checks/report.dart';
import '../checks/scanner.dart';
import '../monitor/background.dart';
import '../monitor/home_widget.dart';
import '../monitor/log.dart';
import 'models.dart';
import 'storage.dart';

final sitesStoreProvider = Provider<Store>((_) => sitesStore());
final logStoreProvider = Provider<Store>((_) => logStore());
final scannerProvider = Provider<Scanner>((_) => Scanner());

/// Tells the system how often to check, and the home screen what to show.
/// Off in the demo and in tests.
final systemProvider = Provider<bool>((_) => true);

final appDataProvider = AsyncNotifierProvider<AppDataNotifier, AppData>(
  AppDataNotifier.new,
);

class AppDataNotifier extends AsyncNotifier<AppData> {
  @override
  Future<AppData> build() async {
    final json = await ref.watch(sitesStoreProvider).load();
    return json == null ? const AppData() : AppData.fromJson(json);
  }

  Future<void> _set(AppData next, {bool reschedule = false}) async {
    state = AsyncData(next);
    await ref.read(sitesStoreProvider).save(next.toJson());
    if (!ref.read(systemProvider)) return;
    if (reschedule) await scheduleMonitoring(next);
    await showOnHomeScreen(next, await ref.read(logProvider.future));
  }

  Future<void> watch(Report report) async {
    final data = await future;
    if (data.site(report.host) != null) return;
    final site = Site(host: report.host, report: report).checked(report);
    await _set(data.copyWith(sites: [...data.sites, site]), reschedule: true);
  }

  Future<void> unwatch(String host) async {
    final data = await future;
    await _set(
      data.copyWith(sites: data.sites.where((s) => s.host != host).toList()),
      reschedule: true,
    );
    await ref.read(logProvider.notifier).forget(host);
  }

  /// Stores the new check of a watched site; does nothing for any other.
  Future<void> record(Report report) async {
    final data = await future;
    if (data.site(report.host) == null) return;
    await _set(
      data.copyWith(
        sites: [
          for (final s in data.sites)
            s.host == report.host ? s.checked(report) : s,
        ],
      ),
    );
  }

  Future<void> reorder(int from, int to) async {
    final data = await future;
    final sites = [...data.sites];
    sites.insert(to, sites.removeAt(from));
    await _set(data.copyWith(sites: sites));
  }

  Future<void> updateSettings(Settings settings) async {
    final data = await future;
    await _set(
      data.copyWith(settings: settings),
      reschedule: settings.minutes != data.settings.minutes,
    );
  }

  /// Checks every watched site again, a few at a time. Throws
  /// [OfflineException] when the phone has no connection.
  Future<void> refreshAll() async {
    final hosts = [for (final s in (await future).sites) s.host];
    final scanner = ref.read(scannerProvider);
    for (var i = 0; i < hosts.length; i += 3) {
      final reports = await Future.wait(
        hosts.skip(i).take(3).map(scanner.scan),
      );
      for (final r in reports) {
        await record(r);
      }
    }
  }
}

final logProvider = AsyncNotifierProvider<LogNotifier, MonitorLog>(
  LogNotifier.new,
);

class LogNotifier extends AsyncNotifier<MonitorLog> {
  @override
  Future<MonitorLog> build() async {
    final json = await ref.watch(logStoreProvider).load();
    return json == null ? const MonitorLog() : MonitorLog.fromJson(json);
  }

  Future<void> forget(String host) async {
    final next = (await ref.read(logStoreProvider).load() ?? const {});
    final log = MonitorLog.fromJson(next).without(host);
    state = AsyncData(log);
    await ref.read(logStoreProvider).save(log.toJson());
  }
}
