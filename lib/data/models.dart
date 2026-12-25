import 'package:flutter/material.dart' show ThemeMode;

import '../checks/report.dart';

/// The score and the speed of one check, kept to draw how a site does.
class ScorePoint {
  const ScorePoint(this.time, this.score, this.ms);
  final DateTime time;
  final int score;
  final int? ms;

  Map<String, Object?> toJson() => {
    'time': time.toIso8601String(),
    'score': score,
    'ms': ?ms,
  };

  factory ScorePoint.fromJson(Map<String, Object?> j) => ScorePoint(
    DateTime.parse(j['time'] as String),
    j['score'] as int,
    j['ms'] as int?,
  );
}

/// A watched site with its last full check.
class Site {
  const Site({
    required this.host,
    required this.report,
    this.scores = const [],
  });

  final String host;
  final Report report;
  final List<ScorePoint> scores;

  static const _keep = 60;

  Site checked(Report next) => Site(
    host: host,
    report: next,
    scores: [
      ...scores.skip(scores.length < _keep ? 0 : scores.length - _keep + 1),
      ScorePoint(next.time, next.score.total, next.timing?.total),
    ],
  );

  Map<String, Object?> toJson() => {
    'host': host,
    'report': report.toJson(),
    'scores': [for (final s in scores) s.toJson()],
  };

  factory Site.fromJson(Map<String, Object?> j) => Site(
    host: j['host'] as String,
    report: Report.fromJson(j['report'] as Map<String, Object?>),
    scores: [
      for (final s in j['scores'] as List? ?? [])
        ScorePoint.fromJson(s as Map<String, Object?>),
    ],
  );
}

class Settings {
  const Settings({
    this.themeMode = ThemeMode.system,
    this.language,
    this.minutes = 60,
  });

  final ThemeMode themeMode;

  /// A language code, or null to follow the phone.
  final String? language;

  /// How often the watched sites are checked in the background; 0 is never.
  final int minutes;

  static const intervals = [15, 30, 60, 180, 360, 0];

  Settings copyWith({
    ThemeMode? themeMode,
    String? Function()? language,
    int? minutes,
  }) => Settings(
    themeMode: themeMode ?? this.themeMode,
    language: language == null ? this.language : language(),
    minutes: minutes ?? this.minutes,
  );

  Map<String, Object?> toJson() => {
    'theme': themeMode.name,
    'language': ?language,
    'minutes': minutes,
  };

  factory Settings.fromJson(Map<String, Object?> j) => Settings(
    themeMode: ThemeMode.values.asNameMap()[j['theme']] ?? ThemeMode.system,
    language: j['language'] as String?,
    minutes: j['minutes'] as int? ?? 60,
  );
}

class AppData {
  const AppData({this.sites = const [], this.settings = const Settings()});

  final List<Site> sites;
  final Settings settings;

  Site? site(String host) => sites.where((s) => s.host == host).firstOrNull;

  AppData copyWith({List<Site>? sites, Settings? settings}) =>
      AppData(sites: sites ?? this.sites, settings: settings ?? this.settings);

  Map<String, Object?> toJson() => {
    'version': 1,
    'sites': [for (final s in sites) s.toJson()],
    'settings': settings.toJson(),
  };

  factory AppData.fromJson(Map<String, Object?> j) => AppData(
    sites: [
      for (final s in j['sites'] as List? ?? [])
        Site.fromJson(s as Map<String, Object?>),
    ],
    settings: Settings.fromJson(
      j['settings'] as Map<String, Object?>? ?? const {},
    ),
  );
}
