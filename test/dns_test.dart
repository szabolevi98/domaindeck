import 'package:domaindeck/checks/dns.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps the records asked for and joins split texts', () {
    final a = parseDnsJson({
      'AD': true,
      'Answer': [
        {'type': 5, 'data': 'other.example.'},
        {'type': 16, 'data': r'"v=spf1 include:a.example " "say \"hi\" -all"'},
        {'type': 46, 'data': 'a signature'},
      ],
    }, 'TXT');
    expect(a.signed, isTrue);
    expect(a.records, ['v=spf1 include:a.example say "hi" -all']);
  });

  test('no answer is no records', () {
    final a = parseDnsJson({'Status': 3}, 'A');
    expect(a.records, isEmpty);
    expect(a.signed, isFalse);
  });

  test('reads a CAA record in either form', () {
    for (final data in [
      '0 issue "letsencrypt.org"',
      r'\# 22 00 05 69 73 73 75 65 6c 65 74 73 65 6e 63 72 79 70 74 2e 6f 72 67',
    ]) {
      final a = parseDnsJson({
        'Answer': [
          {'type': 257, 'data': data},
        ],
      }, 'CAA');
      expect(a.records, ['0 issue "letsencrypt.org"']);
    }
  });

  test('climbs to the parent for DMARC, and sorts mail servers', () async {
    final asked = <String>[];
    final info = await readDns('www.shop.example.com', (name, type) async {
      asked.add('$name $type');
      return DnsAnswer(switch ((name, type)) {
        ('www.shop.example.com', 'A') => ['192.0.2.1'],
        ('shop.example.com', 'MX') => ['20 b.example.com', '5 a.example.com'],
        ('shop.example.com', 'TXT') => ['v=spf1 -all', 'google-site=1'],
        ('_dmarc.example.com', 'TXT') => ['note', 'v=DMARC1; p=reject'],
        ('example.com', 'NS') => ['ns2.example.com', 'ns1.example.com'],
        _ => <String>[],
      });
    });
    expect(info.mx, ['5 a.example.com', '20 b.example.com']);
    expect(info.spf, ['v=spf1 -all']);
    expect(info.dmarc, 'v=DMARC1; p=reject');
    expect(info.ns, ['ns1.example.com', 'ns2.example.com']);
    expect(info.takesMail, isTrue);
    expect(asked, isNot(contains('_dmarc.com TXT')));
    expect(DnsInfo.fromJson(info.toJson()).toJson(), info.toJson());
  });

  test('a null MX means no mail', () {
    expect(const DnsInfo(mx: ['0 .']).takesMail, isFalse);
    final a = parseDnsJson({
      'Answer': [
        {'type': 15, 'data': '0 .'},
      ],
    }, 'MX');
    expect(a.records, ['0 .']);
  });
}
