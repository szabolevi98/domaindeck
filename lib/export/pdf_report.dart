import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show BuildContext, Localizations;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:share_plus/share_plus.dart';

import '../checks/domain.dart';
import '../checks/report.dart';
import '../checks/scoring.dart';
import '../l10n/generated/app_localizations.dart';
import '../ui/texts.dart';

Future<void> sharePdf(BuildContext context, Report report) async {
  final l = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context).toLanguageTag();
  final bytes = await buildPdf(
    report,
    l,
    locale: locale,
    regular: await rootBundle.load('assets/fonts/Roboto-Regular.ttf'),
    bold: await rootBundle.load('assets/fonts/Roboto-Bold.ttf'),
  );
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/domaindeck-${report.host}.pdf');
  await file.writeAsBytes(bytes, flush: true);
  await SharePlus.instance.share(
    ShareParams(files: [XFile(file.path, mimeType: 'application/pdf')]),
  );
}

const _ink = PdfColor.fromInt(0xFF16202B);
const _muted = PdfColor.fromInt(0xFF5E6B7A);
const _line = PdfColor.fromInt(0xFFDCE2EA);
const _ok = PdfColor.fromInt(0xFF0B9A67);
const _warn = PdfColor.fromInt(0xFFB87700);
const _bad = PdfColor.fromInt(0xFFD93636);

PdfColor _gradeColor(Grade g) => switch (g) {
  Grade.a || Grade.b => _ok,
  Grade.c || Grade.d => _warn,
  Grade.e || Grade.f => _bad,
};

/// The report on paper: the grade, the areas, what to fix, what is right.
Future<Uint8List> buildPdf(
  Report report,
  AppLocalizations l, {
  required String locale,
  required ByteData regular,
  required ByteData bold,
}) {
  final score = report.score;
  final findings = report.findings;
  final wrong = findings.where((f) => f.cost > 0).toList()
    ..sort((a, b) => _weight(b).compareTo(_weight(a)));
  final right = findings.where((f) => f.level == Level.good);
  final pdf = Document(
    title: '${l.pdfTitle}: ${report.host}',
    creator: 'DomainDeck',
    theme: ThemeData.withFont(base: Font.ttf(regular), bold: Font.ttf(bold)),
  );

  Widget heading(String text) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 8),
    child: Text(
      text,
      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _ink),
    ),
  );

  pdf.addPage(
    MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const EdgeInsets.all(44),
      footer: (context) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${l.pdfFooter} · github.com/szabolevi98/domaindeck',
              style: const TextStyle(fontSize: 8.5, color: _muted),
            ),
            Text(
              '${context.pageNumber} / ${context.pagesCount}',
              style: const TextStyle(fontSize: 8.5, color: _muted),
            ),
          ],
        ),
      ),
      build: (context) => [
        Row(
          children: [
            Container(
              width: 74,
              height: 74,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _gradeColor(score.grade),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                score.grade.letter,
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: PdfColors.white,
                ),
              ),
            ),
            SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _printable(report.host),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _ink,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${l.verdict(score.grade.name)} · '
                    '${l.scoreOf(score.total)}',
                    style: const TextStyle(fontSize: 11.5, color: _ink),
                  ),
                  SizedBox(height: 2),
                  Text(
                    DateFormat.yMMMMd(locale)
                        .add_Hm()
                        .format(report.time.toLocal()),
                    style: const TextStyle(fontSize: 10, color: _muted),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        for (final area in Area.values)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _line, width: 0.7)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.areaName(area.name),
                    style: const TextStyle(fontSize: 11, color: _ink),
                  ),
                ),
                Expanded(
                  child: Text(
                    areaSummary(l, report, area),
                    style: const TextStyle(fontSize: 10, color: _muted),
                  ),
                ),
                Text(
                  '${score.areas[area] ?? '–'}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: switch (score.areas[area]) {
                      null => _muted,
                      final s => _gradeColor(Grade.of(s)),
                    },
                  ),
                ),
              ],
            ),
          ),
        if (wrong.isNotEmpty) heading(l.pdfFix),
        for (final f in wrong)
          Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.only(top: 4, right: 9),
                  decoration: BoxDecoration(
                    color: f.level == Level.bad ? _bad : _warn,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${findingTitle(l, f)} · ${l.areaName(f.area.name)}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _ink,
                        ),
                      ),
                      SizedBox(height: 1.5),
                      Text(
                        findingText(l, f),
                        style: const TextStyle(fontSize: 10, color: _muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        if (right.isNotEmpty) heading(l.pdfGood),
        if (right.isNotEmpty)
          Text(
            right.map((f) => findingTitle(l, f)).toSet().join(' · '),
            style: const TextStyle(fontSize: 10, color: _muted, lineSpacing: 3),
          ),
      ],
    ),
  );
  return pdf.save();
}

/// What a fault takes off the whole, so the worst comes first.
int _weight(Finding f) => f.cost * weights[f.area]!;

/// The font has the Latin letters; a name in others stays in punycode.
String _printable(String host) {
  final name = displayDomain(host);
  return name.runes.every((r) => r < 0x250) ? name : host;
}
