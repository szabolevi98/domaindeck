import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/app_data.dart';
import '../data/models.dart';
import '../l10n/languages.dart';
import 'theme.dart';
import 'widgets.dart';

/// The installed version, as the build says, never typed by hand.
final appVersionProvider = FutureProvider<String>(
  (ref) async => (await PackageInfo.fromPlatform()).version,
);

final privacyPolicy = Uri.parse(
  'https://szabolevi98.github.io/domaindeck/privacy/',
);
final sourceCode = Uri.parse('https://github.com/szabolevi98/domaindeck');

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final settings =
        ref.watch(appDataProvider).value?.settings ?? const Settings();
    void update(Settings s) =>
        ref.read(appDataProvider.notifier).updateSettings(s);
    final hint = context.text.bodySmall?.copyWith(
      color: context.colors.onSurfaceVariant,
      height: 1.4,
    );
    Widget link(IconData icon, String title, Uri url) => ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.open_in_new_rounded, size: 18),
      onTap: () => launchUrl(url, mode: LaunchMode.externalApplication),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          SectionLabel(l.monitorTitle),
          DropdownButtonFormField<int>(
            isExpanded: true,
            initialValue: settings.minutes,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.schedule_rounded),
            ),
            items: [
              for (final m in Settings.intervals)
                DropdownMenuItem(
                  value: m,
                  child: Text(l.monitorEvery(m == 0 ? 'off' : 'm$m')),
                ),
            ],
            onChanged: (m) => update(settings.copyWith(minutes: m)),
          ),
          const SizedBox(height: 8),
          Text(l.monitorHint, style: hint),
          SectionLabel(l.themeTitle),
          SegmentedButton<ThemeMode>(
            segments: [
              for (final (mode, icon, label) in [
                (
                  ThemeMode.system,
                  Icons.brightness_auto_rounded,
                  l.themeSystem,
                ),
                (ThemeMode.light, Icons.light_mode_rounded, l.themeLight),
                (ThemeMode.dark, Icons.dark_mode_rounded, l.themeDark),
              ])
                ButtonSegment(
                  value: mode,
                  icon: Icon(icon),
                  label: Text(label),
                ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (s) =>
                update(settings.copyWith(themeMode: s.first)),
          ),
          SectionLabel(l.languageTitle),
          DropdownButtonFormField<String?>(
            isExpanded: true,
            initialValue: chosenLocale(settings.language)?.languageCode,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.translate_rounded),
            ),
            items: [
              DropdownMenuItem(value: null, child: Text(l.languageSystem)),
              for (final MapEntry(key: code, value: name)
                  in languageNames.entries)
                DropdownMenuItem(value: code, child: Text(name)),
            ],
            onChanged: (code) =>
                update(settings.copyWith(language: () => code)),
          ),
          SectionLabel(l.aboutScore),
          Text(l.aboutScoreText, style: hint),
          SectionLabel(l.aboutTitle),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const TintedIcon(
                    Icons.monitor_heart_rounded,
                    size: 40,
                  ),
                  title: Text(
                    'DomainDeck ${ref.watch(appVersionProvider).value ?? ''}'
                        .trim(),
                  ),
                  subtitle: Text(l.aboutText),
                ),
                const Divider(indent: 16, endIndent: 16),
                link(Icons.privacy_tip_outlined, l.aboutPrivacy, privacyPolicy),
                link(Icons.code_rounded, l.aboutSource, sourceCode),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
