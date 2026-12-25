// Checks sites from a terminal: dart run tool/check.dart example.com ...
// ignore_for_file: avoid_print
import 'package:domaindeck/checks/domain.dart';
import 'package:domaindeck/checks/report.dart';
import 'package:domaindeck/checks/scanner.dart';

Future<void> main(List<String> args) async {
  final reports = await Future.wait([
    for (final a in args) Scanner().scan(parseDomain(a)!),
  ]);
  for (final r in reports) {
    final s = r.score;
    print(
      '\n${r.host}: ${s.grade.letter} ${s.total}  ${r.failure?.name ?? ''}',
    );
    print('  ${r.timing?.toJson()} status ${r.status} ${r.address}');
    for (final area in Area.values) {
      print('  ${area.name} ${s.areas[area]}');
      for (final f in r.findings.where((f) => f.area == area)) {
        final value = f.value?.replaceAll('\n', ' | ') ?? '';
        final short = value.length > 90 ? '${value.substring(0, 90)}…' : value;
        print(
          '    ${f.level.name.padRight(5)}${f.topic.name}:${f.state} $short',
        );
      }
    }
  }
}
