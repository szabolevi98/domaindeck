import 'dart:io';
import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../checks/domain.dart';
import '../l10n/generated/app_localizations.dart';
import '../l10n/languages.dart';
import '../ui/texts.dart';
import 'checker.dart';

final _plugin = FlutterLocalNotificationsPlugin();
var _ready = false;

Future<void> initNotifications() async {
  if (_ready) return;
  await _plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('ic_notification'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    ),
  );
  _ready = true;
}

/// Asks for leave to notify, where the system wants it asked (Android 13+,
/// iOS).
Future<void> requestNotificationPermission() async {
  await initNotifications();
  if (Platform.isAndroid) {
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  } else if (Platform.isIOS) {
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, sound: true);
  }
}

/// The language chosen in the app, else the phone's, else English: the
/// background has no widget tree to ask.
AppLocalizations backgroundStrings(String? language) {
  final code = Platform.localeName.split(RegExp('[_-]')).first;
  return lookupAppLocalizations(
    chosenLocale(language) ?? chosenLocale(code) ?? const Locale('en'),
  );
}

/// One notification per site and matter, so "back up" replaces "down".
int _idFor(MonitorEvent e) =>
    '${e.host} ${e.kind == EventKind.certificate}'.hashCode & 0x7fffffff;

Future<void> notifyEvents(List<MonitorEvent> events, {String? language}) async {
  if (events.isEmpty) return;
  await initNotifications();
  final l = backgroundStrings(language);
  for (final e in events) {
    final name = displayDomain(e.host);
    final (title, body) = switch (e.kind) {
      EventKind.down => (l.notifyDown(name), problemText(l, e.problem!)),
      EventKind.recovered => (
        l.notifyUp(name),
        l.notifyUpBody(durationText(l, e.downFor!)),
      ),
      EventKind.certificate => (l.notifyCert(name), l.notifyCertBody(e.days!)),
    };
    await _plugin.show(
      id: _idFor(e),
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'monitor',
          l.notifyChannel,
          channelDescription: l.notifyChannelHint,
          importance: Importance.high,
          priority: Priority.high,
          icon: 'ic_notification',
          color: const Color(0xFF6C7BFF),
        ),
        iOS: const DarwinNotificationDetails(),
      ),
    );
  }
}
