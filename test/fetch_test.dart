import 'dart:convert';
import 'dart:io';

import 'package:domaindeck/checks/certificate.dart';
import 'package:domaindeck/checks/fetch.dart';
import 'package:domaindeck/checks/http_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('the head of an answer', () {
    test('comes in pieces and after interim answers', () {
      final reader = HeadReader();
      expect(reader.add(utf8.encode('HTTP/1.1 103 Early Hints\r\nLi')), isNull);
      expect(
        reader.add(utf8.encode('nk: </a.css>\r\n\r\nHTTP/1.1 200 OK\r\nA: 1')),
        isNull,
      );
      final head = reader.add(
        utf8.encode('\r\nSet-Cookie: x=1\r\nset-cookie: y=2\r\n\r\n<html>'),
      )!;
      expect(head.status, 200);
      expect(head['a'], '1');
      expect(head.headers['set-cookie'], ['x=1', 'y=2']);
    });

    test('must be HTTP', () {
      expect(
        () => HeadReader().add(utf8.encode('SSH-2.0-OpenSSH\r\n\r\n')),
        throwsFormatException,
      );
    });
  });

  group('names on a certificate', () {
    test('a wildcard is one label', () {
      expect(nameMatches('*.example.com', 'www.example.com'), isTrue);
      expect(nameMatches('*.example.com', 'example.com'), isFalse);
      expect(nameMatches('*.example.com', 'a.b.example.com'), isFalse);
      expect(nameMatches('Example.com', 'example.COM'), isTrue);
    });

    test('issuers read well', () {
      expect(issuerName("/C=US/O=Let's Encrypt/CN=R11"), "Let's Encrypt (R11)");
      expect(issuerName('/CN=Only This'), 'Only This');
      expect(commonName('/C=HU/CN=example.hu'), 'example.hu');
      expect(
        issuerName('/C=US/O=DigiCert, Inc./CN=DigiCert G2'),
        'DigiCert, Inc. (DigiCert G2)',
      );
    });

    test('notice depends on how long it lives', () {
      CertInfo cert(int life) => CertInfo(
        subject: '',
        issuer: '',
        from: DateTime(2026),
        until: DateTime(2026).add(Duration(days: life)),
      );
      DateTime left(int life, int days) =>
          DateTime(2026).add(Duration(days: life - days));
      expect(cert(90).expiresSoon(left(90, 25)), isFalse);
      expect(cert(90).expiresSoon(left(90, 20)), isTrue);
      expect(cert(90).expiresVerySoon(left(90, 6)), isTrue);
      // A six day certificate with three days left is as it should be.
      expect(cert(6).expiresSoon(left(6, 3)), isFalse);
      expect(cert(6).expiresSoon(left(6, 1)), isTrue);
    });
  });

  group('against a real server', () {
    Future<HttpServer> serve(String name) async {
      final context = SecurityContext()
        ..useCertificateChain('test/fixtures/${name}cert.pem')
        ..usePrivateKey('test/fixtures/${name}key.pem');
      final server = await HttpServer.bindSecure('localhost', 0, context);
      server.listen((request) {
        request.response
          ..statusCode = 418
          ..headers.set('X-Path', '${request.uri}')
          ..headers.set('X-Agent', request.headers.value('user-agent') ?? '')
          ..close();
      });
      addTearDown(() => server.close(force: true));
      return server;
    }

    test('times the page and reads its certificate', () async {
      final server = await serve('');
      final got = await fetch(
        Uri.parse('https://localhost:${server.port}/a?b=c'),
      );
      expect(got.head.status, 418);
      expect(got.head['x-path'], '/a?b=c');
      expect(got.head['x-agent'], contains('DomainDeck'));
      expect(got.timing.total, lessThan(10000));
      final cert = got.cert!;
      expect(cert.subject, 'localhost');
      expect(cert.issuer, 'DomainDeck Test (localhost)');
      expect(cert.names, ['localhost', '*.example.test']);
      expect(cert.key, 'RSA 2048');
      expect(cert.problem, CertProblem.selfSigned);
      expect(CertInfo.fromJson(cert.toJson()).toJson(), cert.toJson());
    });

    test('sees a certificate made for another name', () async {
      final server = await serve('ec');
      final got = await fetch(Uri.parse('https://localhost:${server.port}/'));
      expect(got.cert!.problem, CertProblem.wrongName);
      expect(got.cert!.key, 'EC P-256');
    });

    test('says why there was no answer', () async {
      Future<Failure> failure(
        Uri url, [
        Duration timeout = const Duration(seconds: 2),
      ]) async {
        try {
          await fetch(url, timeout: timeout);
        } on FetchException catch (e) {
          return e.failure;
        }
        fail('It answered');
      }

      final talk = await ServerSocket.bind('localhost', 0);
      talk.listen((s) {
        s.write('SSH-2.0-OpenSSH_9.6\r\n\r\n');
      });
      addTearDown(talk.close);
      final silent = await ServerSocket.bind('localhost', 0);
      final held = <Socket>[];
      silent.listen(held.add);
      addTearDown(() {
        for (final s in held) {
          s.destroy();
        }
        return silent.close();
      });
      final closing = await ServerSocket.bind('localhost', 0);
      closing.listen((s) => s.destroy());
      addTearDown(closing.close);
      final gone = await ServerSocket.bind('127.0.0.1', 0);
      final closed = gone.port;
      await gone.close();

      final results = await Future.wait([
        failure(Uri.parse('http://localhost:${talk.port}/')),
        failure(Uri.parse('https://localhost:${talk.port}/')),
        failure(Uri.parse('http://localhost:${silent.port}/')),
        failure(Uri.parse('http://localhost:${closing.port}/')),
        failure(Uri.parse('https://nothing.invalid/')),
        failure(
          Uri.parse('http://127.0.0.1:$closed/'),
          const Duration(seconds: 8),
        ),
      ]);
      expect(results, [
        Failure.notHttp,
        Failure.tls,
        Failure.timeout,
        Failure.dropped,
        Failure.noSuchName,
        Failure.refused,
      ]);
    });
  });
}
