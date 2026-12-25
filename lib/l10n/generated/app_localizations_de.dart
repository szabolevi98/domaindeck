// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'DomainDeck';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get homeHint => 'Domain oder Link';

  @override
  String get homeCheck => 'Prüfen';

  @override
  String get homeInvalid => 'Das ist keine Domain. Versuch es so: beispiel.de.';

  @override
  String get homeWatched => 'Überwachte Websites';

  @override
  String get homeEmptyTitle => 'Wie geht es deiner Website?';

  @override
  String get homeEmpty =>
      'Gib eine Domain ein und sieh in wenigen Sekunden, wie schnell sie ist, ob Zertifikat und Sicherheit stimmen und ob andere in ihrem Namen E-Mails verschicken können. Überwache die wichtigen Websites und du bekommst eine Benachrichtigung, wenn eine ausfällt.';

  @override
  String get homeTry => 'Oder probier eine davon aus';

  @override
  String get refresh => 'Erneut prüfen';

  @override
  String get share => 'Als PDF teilen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get statusDown => 'Ausgefallen';

  @override
  String milliseconds(int ms) {
    return '$ms ms';
  }

  @override
  String get agoNow => 'gerade eben';

  @override
  String agoMinutes(int n) {
    return 'vor $n Min.';
  }

  @override
  String agoHours(int n) {
    return 'vor $n Std.';
  }

  @override
  String agoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'vor $n Tagen',
      one: 'gestern',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int m) {
    return '$m Min.';
  }

  @override
  String durationHours(int h, int m) {
    return '$h Std. $m Min.';
  }

  @override
  String durationDays(int d, int h) {
    String _temp0 = intl.Intl.pluralLogic(
      d,
      locale: localeName,
      other: '$d Tage',
      one: '1 Tag',
    );
    return '$_temp0 $h Std.';
  }

  @override
  String scanning(String host) {
    return '$host wird geprüft';
  }

  @override
  String get scanningHint => 'Das dauert ein paar Sekunden.';

  @override
  String get offlineTitle => 'Keine Verbindung';

  @override
  String get offline =>
      'Das Telefon ist offline, deshalb kann die Website nicht geprüft werden. Stell eine Verbindung her und versuch es noch einmal.';

  @override
  String get scanFailed =>
      'Die Prüfung konnte nicht abgeschlossen werden. Versuch es noch einmal.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get unreachableTitle => 'Die Website ist nicht erreichbar';

  @override
  String get watch => 'Website überwachen';

  @override
  String get watchHint =>
      'Du bekommst eine Benachrichtigung, wenn sie ausfällt und wenn sie wieder da ist.';

  @override
  String get watched => 'Wird überwacht';

  @override
  String get watchedOff =>
      'Wird überwacht, aber Hintergrundprüfungen sind in den Einstellungen ausgeschaltet';

  @override
  String get unwatch => 'Nicht mehr überwachen';

  @override
  String unwatchTitle(String host) {
    return '$host nicht mehr überwachen?';
  }

  @override
  String get unwatchMessage => 'Der Verlauf wird ebenfalls gelöscht.';

  @override
  String get watchAdded =>
      'Wird überwacht. Du bekommst eine Benachrichtigung, wenn sie ausfällt.';

  @override
  String get watchAddedOff =>
      'Zu deinen Websites hinzugefügt. Hintergrundprüfungen sind in den Einstellungen ausgeschaltet.';

  @override
  String verdict(String grade) {
    String _temp0 = intl.Intl.selectLogic(grade, {
      'a': 'In bestem Zustand',
      'b': 'In gutem Zustand',
      'c': 'Ordentlich, aber verbesserungsfähig',
      'd': 'Hier gibt es zu tun',
      'e': 'In schlechtem Zustand',
      'other': 'Ernste Probleme',
    });
    return '$_temp0';
  }

  @override
  String toFix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Punkte zu beheben',
      one: '1 Punkt zu beheben',
      zero: 'Nichts zu beheben',
    );
    return '$_temp0';
  }

  @override
  String scoreOf(int score) {
    return '$score von 100 Punkten';
  }

  @override
  String checkedAt(String when) {
    return 'Geprüft: $when';
  }

  @override
  String areaName(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Geschwindigkeit',
      'certificate': 'Zertifikat',
      'security': 'Sicherheit',
      'mail': 'E-Mail-Schutz',
      'dns': 'DNS',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String areaAbout(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'So lange warten Besucher auf das erste Byte der Seite. Gemessen von diesem Telefon aus, seine Verbindung zählt also mit.',
      'certificate': 'Es beweist, dass Besucher auf der echten Website sind, und verschlüsselt, was sie senden.',
      'security':
          'So bittet die Website den Browser, ihre Besucher zu schützen.',
      'mail': 'Ob andere E-Mails verschicken können, die aussehen, als kämen sie von dieser Domain.',
      'dns':
          'Die Einträge, die Besucher und E-Mails an den richtigen Ort führen.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get areaUnknown => 'Konnte nicht geprüft werden';

  @override
  String get timingTitle => 'Wo die Zeit bleibt';

  @override
  String timingPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'dns': 'DNS-Abfrage',
      'connect': 'Verbindung',
      'tls': 'Verschlüsselung',
      'server': 'Server',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get hopsTitle => 'Der Weg zur Seite';

  @override
  String get certTitle => 'Details';

  @override
  String get certSubject => 'Ausgestellt für';

  @override
  String get certIssuer => 'Ausgestellt von';

  @override
  String get certFrom => 'Gültig ab';

  @override
  String get certUntil => 'Gültig bis';

  @override
  String get certKey => 'Schlüssel';

  @override
  String get certNames => 'Gilt für';

  @override
  String get addressLabel => 'Serveradresse';

  @override
  String get historyTitle => 'Verlauf';

  @override
  String get historySpeed => 'Antwortzeit, ms';

  @override
  String get historyWaiting =>
      'Das Diagramm erscheint nach ein paar Hintergrundprüfungen.';

  @override
  String get uptimeDay => '24 Stunden';

  @override
  String get uptimeWeek => '7 Tage';

  @override
  String get uptimeMonth => '30 Tage';

  @override
  String get uptimeLabel => 'Verfügbarkeit';

  @override
  String get outagesTitle => 'Ausfälle';

  @override
  String get outagesNone => 'Keine in den letzten 30 Tagen';

  @override
  String get outageOngoing => 'dauert noch an';

  @override
  String problem(String problem) {
    String _temp0 = intl.Intl.selectLogic(problem, {
      'noSuchName': 'Die Domain existiert nicht oder hat keine Adresse.',
      'refused': 'Der Server lehnt die Verbindung ab.',
      'timeout': 'Der Server antwortet nicht rechtzeitig.',
      'tls': 'Es kam keine sichere Verbindung zustande.',
      'notHttp': 'Etwas antwortet, aber es ist keine Website.',
      'dropped': 'Der Server hat ohne Antwort aufgelegt.',
      'serverError': 'Der Server antwortet mit einem Fehler.',
      'certificate': 'Browser lehnen das Zertifikat ab.',
      'other': 'Sie funktioniert nicht.',
    });
    return '$_temp0';
  }

  @override
  String get notifyChannel => 'Website-Überwachung';

  @override
  String get notifyChannelHint =>
      'Eine überwachte Website ist ausgefallen oder wieder da, oder ihr Zertifikat läuft ab';

  @override
  String notifyDown(String host) {
    return '$host ist ausgefallen';
  }

  @override
  String notifyUp(String host) {
    return '$host ist wieder erreichbar';
  }

  @override
  String notifyUpBody(String time) {
    return 'Dauer des Ausfalls: $time';
  }

  @override
  String notifyCert(String host) {
    return '$host: Zertifikat läuft ab';
  }

  @override
  String notifyCertBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage. Danach warnen Browser vor der Website.',
      one: 'Noch 1 Tag. Danach warnen Browser vor der Website.',
      zero: 'Weniger als ein Tag übrig. Danach warnen Browser vor der Website.',
    );
    return '$_temp0';
  }

  @override
  String get widgetEmpty =>
      'Überwache in DomainDeck eine Website, dann erscheint sie hier.';

  @override
  String get themeTitle => 'Darstellung';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageSystem => 'Sprache des Telefons';

  @override
  String get monitorTitle => 'Hintergrundprüfungen';

  @override
  String monitorEvery(String every) {
    String _temp0 = intl.Intl.selectLogic(every, {
      'off': 'Aus',
      'm15': 'Alle 15 Minuten',
      'm30': 'Alle 30 Minuten',
      'm60': 'Jede Stunde',
      'm180': 'Alle 3 Stunden',
      'm360': 'Alle 6 Stunden',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get monitorHint =>
      'Android bestimmt den genauen Zeitpunkt und kann Prüfungen verschieben, um den Akku zu schonen.';

  @override
  String get aboutTitle => 'Über';

  @override
  String get aboutText => 'Ist eine Website gesund? Eine Note sagt es.';

  @override
  String get aboutSource => 'Quellcode';

  @override
  String get aboutPrivacy => 'Datenschutzerklärung';

  @override
  String get aboutScore => 'Wie die Note entsteht';

  @override
  String get aboutScoreText =>
      'Jeder Bereich beginnt mit 100 Punkten und verliert Punkte für das, was nicht stimmt. Die Note ist ihr gewichteter Durchschnitt: Sicherheit 30 %, Zertifikat 25 %, Geschwindigkeit 20 %, E-Mail-Schutz 15 %, DNS 10 %. Eine Website ohne HTTPS, mit einem Zertifikat, das Browser ablehnen, oder mit einem Serverfehler bekommt ein F, egal was sonst stimmt.';

  @override
  String get pdfTitle => 'Website-Bericht';

  @override
  String get pdfFix => 'Was zu beheben ist';

  @override
  String get pdfGood => 'Was in Ordnung ist';

  @override
  String get pdfFooter => 'Erstellt mit DomainDeck';

  @override
  String responseTimeTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Antwortzeit'});
    return '$_temp0';
  }

  @override
  String responseTimeText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'fast': 'Schnell: Besucher merken kaum, dass sie warten.',
      'fair': 'Spürbar, aber erträglich. Sieh nach, welcher Teil am längsten dauert.',
      'slow': 'Langsam: Manche Besucher gehen, bevor die Seite erscheint. Am meisten hilft ein Cache oder ein Server in ihrer Nähe.',
      'other': 'Sehr langsam. Prüfe die Auslastung des Servers und richte einen Cache ein.',
    });
    return '$_temp0';
  }

  @override
  String serverErrorTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Serverfehler',
      'other': 'Die Seite hat die Prüfung abgewiesen',
    });
    return '$_temp0';
  }

  @override
  String serverErrorText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Besucher sehen einen Fehler statt der Seite. Warum, steht im Protokoll des Servers.',
      'other': 'Der Server funktioniert, hat aber mit diesem Code geantwortet. Viele Websites tun das bei Programmen, die keine Browser sind.',
    });
    return '$_temp0';
  }

  @override
  String redirectsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Weiterleitungen'});
    return '$_temp0';
  }

  @override
  String redirectsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'many': 'Besucher werden mehrmals weitergeschickt und warten jedes Mal. Leite direkt zur endgültigen Adresse.',
      'other': 'So wenige, dass sie Besucher nicht aufhalten.',
    });
    return '$_temp0';
  }

  @override
  String http2Title(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'HTTP/2'});
    return '$_temp0';
  }

  @override
  String http2Text(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Website nutzt das ältere HTTP/1.1, das Bilder und Skripte langsamer lädt. Auf den meisten Servern ist es nur eine Einstellung.',
      'other':
          'Alles auf der Seite kann gleichzeitig über eine Verbindung laden.',
    });
    return '$_temp0';
  }

  @override
  String compressionTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Komprimierung'});
    return '$_temp0';
  }

  @override
  String compressionText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Seite wird unkomprimiert gesendet. Mit gzip oder Brotli wäre sie nur einen Bruchteil so groß.',
      'other': 'Die Seite wird komprimiert gesendet und kommt so schneller an.',
    });
    return '$_temp0';
  }

  @override
  String certificateTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Zertifikat'});
    return '$_temp0';
  }

  @override
  String certificateText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'ok': 'Gültig, und Browser vertrauen ihm.',
      'missing': 'Es gibt keines, daher wird alles unverschlüsselt übertragen, und Browser markieren die Website als nicht sicher. Bei Let\'s Encrypt gibt es eines kostenlos.',
      'expired': 'Es ist abgelaufen. Browser warnen vor der Website, bis es erneuert wird.',
      'notYetValid': 'Es ist noch nicht gültig. Prüfe das Datum, ab dem es gilt, und die Uhr dieses Telefons.',
      'wrongName': 'Es wurde für einen anderen Namen ausgestellt, deshalb warnen Browser vor der Website.',
      'selfSigned': 'Der Server hat es sich selbst ausgestellt, niemand bürgt also dafür. Browser warnen vor der Website.',
      'other': 'Keine bekannte Zertifizierungsstelle bürgt dafür. Oft fehlt auf dem Server nur das Zwischenzertifikat.',
    });
    return '$_temp0';
  }

  @override
  String expiryTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Ablauf'});
    return '$_temp0';
  }

  @override
  String expiryText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'soon': 'Es hätte inzwischen erneuert werden sollen. Prüfe, ob die automatische Erneuerung läuft.',
      'verySoon': 'Es läuft in den nächsten Tagen ab. Erneuere es sofort.',
      'other': 'Es ist noch reichlich Zeit.',
    });
    return '$_temp0';
  }

  @override
  String tls13Title(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'TLS 1.3'});
    return '$_temp0';
  }

  @override
  String tls13Text(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Der Server kennt nur ältere Verschlüsselung. TLS 1.3 ist sicherer und verbindet schneller.',
      'other': 'Die neueste und schnellste Verschlüsselung wird verwendet.',
    });
    return '$_temp0';
  }

  @override
  String httpsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'HTTPS'});
    return '$_temp0';
  }

  @override
  String httpsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Seite gibt es nur unverschlüsselt: Unterwegs kann jeder sie lesen oder verändern.',
      'other': 'Die Seite kommt verschlüsselt an.',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Weiterleitung zu HTTPS',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Wer die Adresse ohne https:// eingibt, bleibt auf der unverschlüsselten Seite. Leite alles zu HTTPS weiter.',
      'other': 'Besucher landen auf der verschlüsselten Seite, egal wie sie die Adresse eingeben.',
    });
    return '$_temp0';
  }

  @override
  String hstsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'HSTS'});
    return '$_temp0';
  }

  @override
  String hstsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Browser erfahren nicht, dass sie immer HTTPS verwenden sollen, der erste Besuch kann also abgehört werden. Sende den Header Strict-Transport-Security.',
      'short': 'Gesetzt, aber Browser vergessen es in weniger als einem halben Jahr. Üblich ist ein Jahr.',
      'other': 'Browser merken sich, nur HTTPS zu verwenden.',
    });
    return '$_temp0';
  }

  @override
  String cspTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Content Security Policy',
    });
    return '$_temp0';
  }

  @override
  String cspText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Nichts begrenzt, woher Skripte kommen dürfen. Ein Header Content-Security-Policy entschärft eingeschleusten Code.',
      'reportOnly':
          'Sie wird nur erprobt: Verstöße werden gemeldet, nicht verhindert.',
      'other': 'Der Browser führt nur aus, was die Website erlaubt.',
    });
    return '$_temp0';
  }

  @override
  String framingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Schutz vor Clickjacking',
    });
    return '$_temp0';
  }

  @override
  String framingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Eine andere Website kann diese in einen unsichtbaren Frame setzen und Klicks stehlen. Sende X-Frame-Options oder frame-ancestors in der CSP.',
      'other': 'Fremde können die Website nicht in einen Frame setzen.',
    });
    return '$_temp0';
  }

  @override
  String sniffingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Schutz des Dateityps',
    });
    return '$_temp0';
  }

  @override
  String sniffingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Der Browser kann eine hochgeladene Datei für ein Skript halten. Sende X-Content-Type-Options: nosniff.',
      'other': 'Der Browser rät nicht, welchen Typ eine Datei hat.',
    });
    return '$_temp0';
  }

  @override
  String referrerTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Referrer-Richtlinie',
    });
    return '$_temp0';
  }

  @override
  String referrerText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Website sagt nicht, wie viel andere von ihren Adressen sehen dürfen. Sende den Header Referrer-Policy.',
      'other': 'Die Website bestimmt, was andere von ihren Adressen sehen.',
    });
    return '$_temp0';
  }

  @override
  String cookiesTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Cookies'});
    return '$_temp0';
  }

  @override
  String cookiesText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Diesen Cookies fehlt das Attribut Secure, sie können also auch unverschlüsselt übertragen werden.',
      'other': 'Alle Cookies werden nur verschlüsselt übertragen.',
    });
    return '$_temp0';
  }

  @override
  String versionLeakTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Softwareversion'});
    return '$_temp0';
  }

  @override
  String versionLeakText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Der Server verrät jedem seine genaue Version. Das hilft Angreifern, eine bekannte Lücke zu finden. Schalte es ab.',
      'other': 'Der Server verrät seine Version nicht.',
    });
    return '$_temp0';
  }

  @override
  String spfTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'SPF'});
    return '$_temp0';
  }

  @override
  String spfText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Nirgends steht, welche Server E-Mails für die Domain verschicken dürfen, also kann es jeder. Füge einen SPF-Eintrag hinzu.',
      'several': 'Es gibt mehrere, dadurch sind alle ungültig. Fasse sie zu einem zusammen.',
      'open': 'Er erlaubt jedem, E-Mails für die Domain zu verschicken. Beende ihn mit -all oder ~all.',
      'neutral': 'Er legt sich bei nicht genannten Servern nicht fest. Beende ihn mit -all oder ~all.',
      'other':
          'Er nennt die Server, die E-Mails für die Domain verschicken dürfen.',
    });
    return '$_temp0';
  }

  @override
  String dmarcTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'DMARC'});
    return '$_temp0';
  }

  @override
  String dmarcText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Mailserver erfahren nicht, was sie mit gefälschten E-Mails tun sollen, sie kommen also leicht an. Füge einen DMARC-Eintrag hinzu.',
      'none': 'Er beobachtet nur: Gefälschte E-Mails kommen trotzdem an. Wenn die Berichte stimmen, ändere p=none zu quarantine oder reject.',
      'other': 'Gefälschte E-Mails landen im Spam oder werden abgewiesen.',
    });
    return '$_temp0';
  }

  @override
  String mxTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Mailserver'});
    return '$_temp0';
  }

  @override
  String mxText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Domain empfängt keine E-Mails. Ihr Name lässt sich trotzdem fälschen, die beiden Einträge unten sind also genauso wichtig.',
      'other': 'Die Domain kann E-Mails empfangen.',
    });
    return '$_temp0';
  }

  @override
  String dnssecTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'DNSSEC'});
    return '$_temp0';
  }

  @override
  String dnssecText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Einträge sind nicht signiert, eine gefälschte Antwort könnte Besucher also woandershin führen. Es lässt sich beim DNS-Anbieter einschalten.',
      'other': 'Die Einträge sind signiert und können unterwegs nicht gefälscht werden.',
    });
    return '$_temp0';
  }

  @override
  String caaTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'CAA'});
    return '$_temp0';
  }

  @override
  String caaText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Jede Zertifizierungsstelle darf ein Zertifikat für die Domain ausstellen. Ein CAA-Eintrag beschränkt das auf die, die du nutzt.',
      'other': 'Nur die genannten Zertifizierungsstellen dürfen Zertifikate ausstellen.',
    });
    return '$_temp0';
  }

  @override
  String ipv6Title(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'IPv6'});
    return '$_temp0';
  }

  @override
  String ipv6Text(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Die Website hat keine IPv6-Adresse. Es geht auch ohne, aber manche Mobilfunknetze erreichen sie nur über einen Umweg.',
      'other':
          'Die Website ist auch über das neuere Internetprotokoll erreichbar.',
    });
    return '$_temp0';
  }

  @override
  String nameServersTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Nameserver'});
    return '$_temp0';
  }

  @override
  String nameServersText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing':
          'Es gibt nur einen: Fällt er aus, fällt die Domain mit ihm aus.',
      'other': 'Fällt einer aus, antwortet ein anderer.',
    });
    return '$_temp0';
  }

  @override
  String daysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'noch $n Tage',
      one: 'noch 1 Tag',
      zero: 'weniger als ein Tag übrig',
    );
    return '$_temp0';
  }
}
