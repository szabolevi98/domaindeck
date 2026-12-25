# DomainDeck

Is a website healthy? Type its address, and one grade says it.

DomainDeck checks a website from a phone and explains what it finds in plain
words: how fast it answers, whether its certificate is right, how it protects
its visitors, and whether strangers can send mail in its name. The sites that
matter can be watched in the background, with a notification when one goes
down. There is no account, no server behind it and nothing to install on the
site: every check runs on the phone.

![DomainDeck: the watched sites, a report, where the time goes, the security findings](docs/cover.png)

Written in Flutter, light, dark or following the phone, in English,
Hungarian, German, Spanish and French. It is the sibling of
[ServerDeck](https://github.com/szabolevi98/serverdeck), which looks after the
servers themselves. Built and tested on Android; the same code compiles for
iOS, and CI builds it on every push.

## What it checks

| Area | Weight | What it looks at |
|---|---|---|
| Speed | 20% | The wait for the first byte, split into DNS, connection, encryption and server; redirects, HTTP/2, compression |
| Certificate | 25% | Whether browsers trust it, and if not, why; when it runs out; TLS 1.3 |
| Security | 30% | HTTPS and the redirect to it, HSTS, CSP, clickjacking, content type and referrer protection, cookies, leaked software versions |
| Mail protection | 15% | SPF and DMARC, and whether they stop anything; mail servers |
| DNS | 10% | Name servers, DNSSEC, CAA, IPv6 |

Each area starts from 100 points and loses some for what is wrong; the grade,
A to F, is their weighted average. A site without HTTPS, with a certificate
browsers reject, or with a server error gets an F whatever else is right. The
rules are in one file, [scoring.dart](lib/checks/scoring.dart).

Every finding says what it means for a visitor and what to do about it, and
shows the header or record it was read from. The report can be shared as a PDF.

The checks only read what a site shows everybody: they open the front page and
look up public records. Nothing is probed, guessed or attacked.

## Watching sites

- **In the background**, every 15 minutes to 6 hours. Android decides the exact
  moment and does not go below 15 minutes.
- **A notification** when a site goes down, why, and when it is back, how long
  it was down.
- **Certificate warnings**, once when it should have been renewed by now, and
  once more shortly before the end. The notice follows the life of the
  certificate, so a six-day one does not raise an alarm every week.
- **No alarm for a blip**: a failed look is tried again before it counts.
- **No alarm for the phone's own network**: when nothing else answers either,
  the look is thrown away rather than logged as an outage.
- **History**: uptime over 24 hours, 7 and 30 days, worked out from time rather
  than from the number of checks, a chart of response times, and the outages.
- **A home screen widget** with the grades and response times (Android).

## How it works

`dart:io`'s HTTP client does not say where the time went, so a page is fetched
over a socket of its own: name lookup, TCP, TLS and the wait for the server are
timed one after the other, and it hangs up once the headers are in. The page
goes first, before the other checks, so they do not show up in its time.

Dart gives a certificate's names and dates but not the hosts it is good for or
its key, so a small [DER reader](lib/checks/certificate.dart) gets them. A
certificate that does not check out is not the end of the check: which way it
fails is the answer.

A phone's resolver only gives addresses, so the other DNS records come over
HTTPS from Cloudflare, or from Google when that does not answer. DMARC, CAA and
NS are looked up on the parent domains too, the way mail servers and
certificate authorities do.

Reports store what was measured, not the verdict. Findings and scores are
worked out from it when shown, so better rules also apply to old checks.

## Screens

| Watched sites | A report | Speed |
|---|---|---|
| ![Watched sites](docs/screenshots/home.png) | ![A report](docs/screenshots/report.png) | ![Speed](docs/screenshots/speed.png) |

| Security | Mail protection | History |
|---|---|---|
| ![Security](docs/screenshots/security.png) | ![Mail protection](docs/screenshots/mail.png) | ![History](docs/screenshots/history.png) |

The pictures are of the demo build (below): the sites are invented.

## Privacy

DomainDeck **collects nothing**. It talks to the sites being checked and to the
DNS services above, and to nobody else; the [privacy policy](PRIVACY.md) says
so in full. Values of cookies are thrown away as they arrive.

## Installing it

### Android

Download an APK from the
[releases](https://github.com/szabolevi98/domaindeck/releases) page:
`domaindeck-*-arm64.apk` for practically every phone of the last years
(smaller), or `domaindeck-*-universal.apk`, which runs on any of them. The first
time, Android asks to allow apps from unknown sources. It needs **Android 7.0
(API 24)** or later. Updates install over the old version; stay with the same
kind of APK.

### iOS

Each release also has `domaindeck-*-ios-unsigned.ipa`, built by GitHub Actions
and not signed, for sideloading with AltStore, SideStore or Sideloadly. It
needs **iOS 15** or later. It compiles on every push but has not been tried on
an iPhone yet, and has no home screen widget.

## Building it

| Layer | |
|---|---|
| Language, UI | Dart 3.13, Flutter 3.47, Material 3 |
| Checks | `dart:io` sockets, DNS over HTTPS; no packages |
| State | Riverpod 3 |
| Storage | JSON files, replaced atomically |
| Charts, PDF | fl_chart, pdf |
| Background | workmanager, flutter_local_notifications |
| Widget | home_widget, Kotlin and RemoteViews |

```
flutter pub get
flutter run
flutter test
flutter analyze
dart run tool/check.dart example.com      # the same checks, in a terminal
flutter run --dart-define=DOMAINDECK_DEMO=true   # invented sites, no network
```

The network code is tested against real sockets and a real TLS server on the
machine, with the certificates in `test/fixtures` (made for the tests, and
good for nothing else); the monitor with a clock of its own; and every screen
in every language, also with large text.

A signed release build needs `android/key.properties` (never committed):

```properties
storeFile=C:/path/to/release.jks
storePassword=...
keyAlias=release
keyPassword=...
```

### Layout

```
lib/
  checks/    the checks, what they measure, and the scoring; no Flutter in it
  monitor/   background checks, the log, notifications, the widget's data
  data/      the watched sites and the settings, and the files they are in
  ui/        the screens, the theme and shared widgets
  export/    the PDF report
  demo/      the invented sites of the demo build
  l10n/      English, Hungarian, German, Spanish and French
test/        unit and widget tests
tool/        the checks from a terminal
```

## License

[GNU AGPL-3.0](LICENSE). JetBrains Mono is under the SIL Open Font License, in
[assets/fonts](assets/fonts/JetBrainsMono-OFL.txt); Roboto, used in the PDF, is
under the Apache License 2.0.
© 2026 [szabolevi98](https://github.com/szabolevi98)
