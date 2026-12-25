import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/app_data.dart';
import 'l10n/generated/app_localizations.dart';
import 'l10n/languages.dart';
import 'ui/home_screen.dart';
import 'ui/theme.dart';

class DomainDeckApp extends ConsumerWidget {
  const DomainDeckApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(
      appDataProvider.select((d) => d.value?.settings),
    );
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: chosenLocale(settings?.language),
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: settings?.themeMode ?? ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
