import 'dart:io';

import 'package:domaindeck/app.dart';
import 'package:domaindeck/checks/report.dart';
import 'package:domaindeck/checks/scanner.dart';
import 'package:domaindeck/data/app_data.dart';
import 'package:domaindeck/data/models.dart';
import 'package:domaindeck/data/storage.dart';
import 'package:domaindeck/demo/demo.dart';
import 'package:domaindeck/export/pdf_report.dart';
import 'package:domaindeck/l10n/generated/app_localizations.dart';
import 'package:domaindeck/l10n/languages.dart';
import 'package:domaindeck/ui/texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

class OfflineScanner extends Scanner {
  @override
  Future<Report> scan(String host, {void Function(Area area)? onDone}) async =>
      throw const OfflineException();
}

void main() {
  late MemoryStore store;

  Future<void> open(
    WidgetTester tester, {
    AppData? data,
    Scanner? scanner,
    String language = 'en',
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final d = data ?? const AppData();
    store = MemoryStore(
      d
          .copyWith(settings: d.settings.copyWith(language: () => language))
          .toJson(),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          systemProvider.overrideWithValue(false),
          sitesStoreProvider.overrideWithValue(store),
          logStoreProvider.overrideWithValue(MemoryStore(demoLog().toJson())),
          scannerProvider.overrideWithValue(scanner ?? DemoScanner()),
        ],
        child: const DomainDeckApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('checks a site, watches it, and lets it go', (tester) async {
    await open(tester);
    expect(find.text('How is your website doing?'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'nonsense');
    await tester.tap(find.text('Check'));
    await tester.pump();
    expect(find.textContaining('not a domain'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'https://studio.example/x');
    await tester.tap(find.text('Check'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Checking studio.example'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('In great shape'), findsOneWidget);

    // On the first screen, with what it is good for: no scrolling to find it.
    expect(find.text('Watch this site').hitTestable(), findsOneWidget);
    expect(find.textContaining('Get a notification').hitTestable(), findsOne);
    await tester.tap(find.text('Watch this site'));
    await tester.pumpAndSettle();
    expect((store.json!['sites'] as List).length, 1);
    expect(find.text('Watch this site'), findsNothing);
    expect(find.text('Watched · Every hour').hitTestable(), findsOneWidget);

    // The message covers the bottom of the page for a while.
    ScaffoldMessenger.of(tester.element(find.byType(Scaffold).last))
        .clearSnackBars();
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Stop watching'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stop watching'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stop watching').last);
    await tester.pumpAndSettle();
    expect(store.json!['sites'], isEmpty);
  });

  testWidgets('offline says so and offers another try', (tester) async {
    await open(tester, scanner: OfflineScanner());
    await tester.ensureVisible(find.text('github.com'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('github.com'));
    await tester.pumpAndSettle();
    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  // Overflowing text fails a widget test by itself.
  for (final (language, scale) in [
    for (final code in languageNames.keys) ...[(code, 1.0), (code, 1.5)],
  ]) {
    testWidgets('every screen fits, $language at $scale', (tester) async {
      await open(
        tester,
        data: demoData(),
        language: language,
        textScale: scale,
      );
      final l = lookupAppLocalizations(Locale(language));
      for (final host in ['studio.example', 'webshop.example']) {
        await tester.tap(find.text(host));
        await tester.pumpAndSettle();
        for (final area in Area.values) {
          final tile = find.text(l.areaName(area.name));
          await tester.scrollUntilVisible(
            tile,
            100,
            scrollable: find.byType(Scrollable).last,
          );
          await tester.tap(tile);
          await tester.pumpAndSettle();
          await tester.drag(find.byType(ListView).last, const Offset(0, -3000));
          await tester.pumpAndSettle();
          await tester.tap(find.byType(BackButton).last);
          await tester.pumpAndSettle();
        }
        await tester.drag(find.byType(ListView).last, const Offset(0, -3000));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(BackButton).last);
        await tester.pumpAndSettle();
      }
      await tester.scrollUntilVisible(
        find.text('old-blog.example'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('old-blog.example'));
      await tester.pumpAndSettle();
      expect(find.text(l.unreachableTitle), findsOneWidget);
      await tester.tap(find.byType(BackButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.settings_rounded));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView).last, const Offset(0, -3000));
      await tester.pumpAndSettle();
    });
  }

  test('every translation can be picked in the settings', () {
    expect(languageNames.keys.toSet(), {
      for (final l in AppLocalizations.supportedLocales) l.languageCode,
    });
  });

  test('every finding has its words in every language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(locale);
      for (final host in ['studio.example', 'webshop.example']) {
        for (final f in demoReport(host).findings) {
          expect(findingTitle(l, f), isNotEmpty, reason: '${f.topic}');
          expect(findingText(l, f), isNotEmpty, reason: '${f.topic}');
        }
      }
    }
  });

  for (final code in languageNames.keys) {
    test('makes a PDF, $code', () async {
      await initializeDateFormatting(code);
      ByteData font(String name) =>
          File('assets/fonts/$name').readAsBytesSync().buffer.asByteData();
      final bytes = await buildPdf(
        demoReport('webshop.example'),
        lookupAppLocalizations(Locale(code)),
        locale: code,
        regular: font('Roboto-Regular.ttf'),
        bold: font('Roboto-Bold.ttf'),
      );
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
      File('build/test-report-$code.pdf')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes);
    });
  }

  test('a broken file is set aside, not written over', () async {
    final dir = await Directory.systemTemp.createTemp('domaindeck');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/x.json')..writeAsStringSync('{"si');
    final s = FileStore('x.json', dir);
    expect(await s.load(), isNull);
    expect(File('${file.path}.broken').existsSync(), isTrue);
    await s.save({'a': 1});
    expect(await s.load(), {'a': 1});
  });
}
