import 'package:domaindeck/checks/domain.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('finds the host in whatever is typed', () {
    for (final (input, host) in [
      ('example.com', 'example.com'),
      ('  Example.COM. ', 'example.com'),
      ('https://www.example.com/a/b?c=d#e', 'www.example.com'),
      ('http://example.com:8080/', 'example.com'),
      ('info@example.com', 'example.com'),
      ('https://user:pass@example.com/', 'example.com'),
      ('example.com some words', 'example.com'),
      ('_dmarc.example.com', '_dmarc.example.com'),
    ]) {
      expect(parseDomain(input), host, reason: input);
    }
  });

  test('turns down what is not a domain', () {
    for (final input in [
      '',
      'localhost',
      'example..com',
      '192.168.1.1',
      '-a.com',
      'a b',
      '${'a' * 64}.com',
      'exa\$mple.com',
    ]) {
      expect(parseDomain(input), isNull, reason: input);
    }
  });

  test('accents go to punycode and back', () {
    // Known pairs, from RFC 3492 and registered names.
    for (final (word, code) in [
      ('bücher', 'bcher-kva'),
      ('münchen', 'mnchen-3ya'),
      ('他们为什么不说中文', 'ihqwcrb4cv8a8dqg056pqjye'),
    ]) {
      expect(punycode(word), code);
      expect(unpunycode(code), word);
    }
    final host = parseDomain('árvíztűrő.hu')!;
    expect(host, startsWith('xn--'));
    expect(displayDomain(host), 'árvíztűrő.hu');
    expect(displayDomain('xn--!.hu'), 'xn--!.hu');
  });

  test('knows where to look for mail and parent records', () {
    expect(mailDomain('www.example.com'), 'example.com');
    expect(mailDomain('www.com'), 'www.com');
    expect(withParents('a.b.example.com'), [
      'a.b.example.com',
      'b.example.com',
      'example.com',
    ]);
  });
}
