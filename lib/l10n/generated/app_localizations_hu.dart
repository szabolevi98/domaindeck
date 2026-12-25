// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'DomainDeck';

  @override
  String get cancel => 'Mégse';

  @override
  String get homeHint => 'Domain vagy link';

  @override
  String get homeCheck => 'Ellenőrzés';

  @override
  String get homeInvalid => 'Ez nem domain. Próbáld így: pelda.hu.';

  @override
  String get homeWatched => 'Figyelt oldalak';

  @override
  String get homeEmptyTitle => 'Hogy van a weboldalad?';

  @override
  String get homeEmpty =>
      'Írj be egy domaint, és pár másodperc múlva látod, milyen gyors, rendben van-e a tanúsítványa és a biztonsága, és küldhet-e más levelet a nevében. A fontos oldalakat figyelheted is, és értesítést kapsz, ha valamelyik leáll.';

  @override
  String get homeTry => 'Vagy próbáld ki valamelyiket';

  @override
  String get refresh => 'Újraellenőrzés';

  @override
  String get share => 'Megosztás PDF-ben';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get statusDown => 'Nem működik';

  @override
  String milliseconds(int ms) {
    return '$ms ms';
  }

  @override
  String get agoNow => 'most';

  @override
  String agoMinutes(int n) {
    return '$n perce';
  }

  @override
  String agoHours(int n) {
    return '$n órája';
  }

  @override
  String agoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n napja',
      one: 'tegnap',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int m) {
    return '$m perc';
  }

  @override
  String durationHours(int h, int m) {
    return '$h óra $m perc';
  }

  @override
  String durationDays(int d, int h) {
    return '$d nap $h óra';
  }

  @override
  String scanning(String host) {
    return '$host ellenőrzése';
  }

  @override
  String get scanningHint => 'Ez pár másodpercig tart.';

  @override
  String get offlineTitle => 'Nincs kapcsolat';

  @override
  String get offline =>
      'A telefon nincs a hálózaton, ezért az oldal most nem ellenőrizhető. Csatlakozz, és próbáld újra.';

  @override
  String get scanFailed =>
      'Az ellenőrzést nem sikerült befejezni. Próbáld újra.';

  @override
  String get retry => 'Újra';

  @override
  String get unreachableTitle => 'Az oldal nem érhető el';

  @override
  String get watch => 'Oldal figyelése';

  @override
  String get watchHint =>
      'Értesítést kapsz, ha leáll, és akkor is, ha újra működik.';

  @override
  String get watched => 'Figyelve';

  @override
  String get watchedOff =>
      'Figyelve, de a háttérellenőrzés ki van kapcsolva a beállításokban';

  @override
  String get unwatch => 'Figyelés leállítása';

  @override
  String unwatchTitle(String host) {
    return 'Leállítod a(z) $host figyelését?';
  }

  @override
  String get unwatchMessage => 'Az előzményei is törlődnek.';

  @override
  String get watchAdded => 'Figyelem. Értesítést kapsz, ha leáll.';

  @override
  String get watchAddedOff =>
      'Felkerült a listádra. A háttérellenőrzés ki van kapcsolva a beállításokban.';

  @override
  String verdict(String grade) {
    String _temp0 = intl.Intl.selectLogic(grade, {
      'a': 'Kiváló állapotban van',
      'b': 'Jó állapotban van',
      'c': 'Elfogadható, de van mit javítani',
      'd': 'Ráfér a javítás',
      'e': 'Rossz állapotban van',
      'other': 'Komoly gondok vannak',
    });
    return '$_temp0';
  }

  @override
  String toFix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n javítanivaló',
      zero: 'Nincs javítanivaló',
    );
    return '$_temp0';
  }

  @override
  String scoreOf(int score) {
    return '$score pont a 100-ból';
  }

  @override
  String checkedAt(String when) {
    return 'Ellenőrizve: $when';
  }

  @override
  String areaName(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Gyorsaság',
      'certificate': 'Tanúsítvány',
      'security': 'Biztonság',
      'mail': 'E-mail-védelem',
      'dns': 'DNS',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String areaAbout(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Ennyit vár a látogató az oldal első bájtjára. Erről a telefonról mérve, így a saját kapcsolatod is számít.',
      'certificate': 'Ez igazolja, hogy a látogató a valódi oldalon jár, és ez titkosítja, amit elküld.',
      'security':
          'Ezekkel kéri az oldal a böngészőt, hogy védje a látogatókat.',
      'mail': 'Küldhet-e más olyan levelet, amely látszólag erről a domainről jött.',
      'dns':
          'Ezek a rekordok vezetik a látogatókat és a leveleket a jó helyre.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get areaUnknown => 'Nem sikerült ellenőrizni';

  @override
  String get timingTitle => 'Mire megy el az idő';

  @override
  String timingPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'dns': 'DNS-lekérdezés',
      'connect': 'Kapcsolódás',
      'tls': 'Titkosítás',
      'server': 'Szerver',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get hopsTitle => 'Út az oldalig';

  @override
  String get certTitle => 'Részletek';

  @override
  String get certSubject => 'Kinek szól';

  @override
  String get certIssuer => 'Kiállító';

  @override
  String get certFrom => 'Érvényesség kezdete';

  @override
  String get certUntil => 'Érvényesség vége';

  @override
  String get certKey => 'Kulcs';

  @override
  String get certNames => 'Ezekre jó';

  @override
  String get addressLabel => 'Szerver címe';

  @override
  String get historyTitle => 'Előzmények';

  @override
  String get historySpeed => 'Válaszidő, ms';

  @override
  String get historyWaiting =>
      'A grafikon pár háttérellenőrzés után jelenik meg.';

  @override
  String get uptimeDay => '24 óra';

  @override
  String get uptimeWeek => '7 nap';

  @override
  String get uptimeMonth => '30 nap';

  @override
  String get uptimeLabel => 'Rendelkezésre állás';

  @override
  String get outagesTitle => 'Kiesések';

  @override
  String get outagesNone => 'Nem volt az elmúlt 30 napban';

  @override
  String get outageOngoing => 'még tart';

  @override
  String problem(String problem) {
    String _temp0 = intl.Intl.selectLogic(problem, {
      'noSuchName': 'A domain nem létezik, vagy nincs címe.',
      'refused': 'A szerver elutasítja a kapcsolatot.',
      'timeout': 'A szerver nem válaszol időben.',
      'tls': 'Nem jött létre biztonságos kapcsolat.',
      'notHttp': 'Válaszol valami, de az nem weboldal.',
      'dropped': 'A szerver válasz nélkül bontotta a kapcsolatot.',
      'serverError': 'A szerver hibával válaszol.',
      'certificate': 'A böngészők elutasítják a tanúsítványt.',
      'other': 'Nem működik.',
    });
    return '$_temp0';
  }

  @override
  String get notifyChannel => 'Oldalak figyelése';

  @override
  String get notifyChannelHint =>
      'Egy figyelt oldal leállt vagy visszajött, vagy lejár a tanúsítványa';

  @override
  String notifyDown(String host) {
    return '$host nem működik';
  }

  @override
  String notifyUp(String host) {
    return '$host újra működik';
  }

  @override
  String notifyUpBody(String time) {
    return 'Ennyi ideig állt: $time.';
  }

  @override
  String notifyCert(String host) {
    return '$host: lejár a tanúsítvány';
  }

  @override
  String notifyCertBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days nap van hátra. Utána a böngészők elriasztják a látogatókat.',
      zero: 'Kevesebb mint egy nap van hátra. Utána a böngészők elriasztják a látogatókat.',
    );
    return '$_temp0';
  }

  @override
  String get widgetEmpty =>
      'Figyelj egy oldalt a DomainDeckben, és itt megjelenik.';

  @override
  String get themeTitle => 'Téma';

  @override
  String get themeSystem => 'Rendszer';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeDark => 'Sötét';

  @override
  String get languageTitle => 'Nyelv';

  @override
  String get languageSystem => 'A telefon nyelve';

  @override
  String get monitorTitle => 'Háttérellenőrzés';

  @override
  String monitorEvery(String every) {
    String _temp0 = intl.Intl.selectLogic(every, {
      'off': 'Kikapcsolva',
      'm15': '15 percenként',
      'm30': '30 percenként',
      'm60': 'Óránként',
      'm180': '3 óránként',
      'm360': '6 óránként',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get monitorHint =>
      'A pontos időpontot az Android dönti el, és akkukímélés miatt késleltetheti.';

  @override
  String get aboutTitle => 'Névjegy';

  @override
  String get aboutText => 'Jól van egy weboldal? Egy osztályzat megmondja.';

  @override
  String get aboutSource => 'Forráskód';

  @override
  String get aboutPrivacy => 'Adatvédelmi irányelv';

  @override
  String get aboutScore => 'Hogyan készül az osztályzat';

  @override
  String get aboutScoreText =>
      'Minden terület 100 pontról indul, és a hibákért pontot veszít. Az osztályzat ezek súlyozott átlaga: biztonság 30%, tanúsítvány 25%, gyorsaság 20%, e-mail-védelem 15%, DNS 10%. HTTPS nélkül, a böngészők által elutasított tanúsítvánnyal vagy szerverhibával minden mástól függetlenül F jár.';

  @override
  String get pdfTitle => 'Weboldal-jelentés';

  @override
  String get pdfFix => 'Mit érdemes javítani';

  @override
  String get pdfGood => 'Ami rendben van';

  @override
  String get pdfFooter => 'Készült a DomainDeckkel';

  @override
  String responseTimeTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Válaszidő'});
    return '$_temp0';
  }

  @override
  String responseTimeText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'fast': 'Gyors: a látogató alig veszi észre a várakozást.',
      'fair': 'Érezhető, de még elviselhető. Nézd meg, melyik rész tart a legtovább.',
      'slow': 'Lassú: a látogatók egy része továbbáll, mire megjelenik az oldal. Gyorsítótár vagy közelebbi szerver segít a legtöbbet.',
      'other': 'Nagyon lassú. Nézd meg a szerver terhelését, és használj gyorsítótárat.',
    });
    return '$_temp0';
  }

  @override
  String serverErrorTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Szerverhiba',
      'other': 'Az oldal elutasította az ellenőrzést',
    });
    return '$_temp0';
  }

  @override
  String serverErrorText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'A látogatók hibát látnak az oldal helyett. Az okát a szerver naplója mondja meg.',
      'other': 'A szerver működik, de ezzel a kóddal válaszolt. Sok oldal így fogadja azokat a programokat, amelyek nem böngészők.',
    });
    return '$_temp0';
  }

  @override
  String redirectsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Átirányítások'});
    return '$_temp0';
  }

  @override
  String redirectsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'many': 'A látogatót többször is továbbküldik, és mindannyiszor várnia kell. Vezesd egyből a végső címre.',
      'other': 'Nincs annyi, hogy lassítsa a látogatót.',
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
      'missing': 'Az oldal a régebbi HTTP/1.1-et használja, amely lassabban tölti a képeket és a szkripteket. A legtöbb szerveren egyetlen beállítás.',
      'other': 'Az oldal minden része egyszerre, egy kapcsolaton töltődhet.',
    });
    return '$_temp0';
  }

  @override
  String compressionTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Tömörítés'});
    return '$_temp0';
  }

  @override
  String compressionText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Az oldal tömörítetlenül érkezik. Gzip vagy Brotli tömörítéssel a töredéke lenne.',
      'other': 'Az oldal tömörítve érkezik, így hamarabb megjön.',
    });
    return '$_temp0';
  }

  @override
  String certificateTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Tanúsítvány'});
    return '$_temp0';
  }

  @override
  String certificateText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'ok': 'Érvényes, és a böngészők megbíznak benne.',
      'missing': 'Nincs, ezért minden titkosítatlanul utazik, és a böngészők nem biztonságosnak jelölik az oldalt. A Let\'s Encrypt ingyen ad egyet.',
      'expired': 'Lejárt. A böngészők elriasztják a látogatókat, amíg meg nem újítják.',
      'notYetValid':
          'Még nem érvényes. Nézd meg a kezdő dátumát és a telefon óráját.',
      'wrongName': 'Más névre állították ki, ezért a böngészők elriasztják a látogatókat.',
      'selfSigned': 'A szerver saját magának állította ki, így senki nem kezeskedik érte. A böngészők elriasztják a látogatókat.',
      'other': 'Egyetlen ismert kiállító sem kezeskedik érte. Gyakran csak a köztes tanúsítvány hiányzik a szerverről.',
    });
    return '$_temp0';
  }

  @override
  String expiryTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Lejárat'});
    return '$_temp0';
  }

  @override
  String expiryText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'soon': 'Mostanra már meg kellett volna újulnia. Nézd meg, fut-e az automatikus megújítás.',
      'verySoon': 'Napokon belül lejár. Újítsd meg azonnal.',
      'other': 'Bőven van még idő.',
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
      'missing': 'A szerver csak régebbi titkosítást ismer. A TLS 1.3 biztonságosabb, és gyorsabban kapcsolódik.',
      'other': 'A legújabb és leggyorsabb titkosítás is elérhető.',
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
      'missing': 'Az oldal csak titkosítatlanul érhető el: útközben bárki elolvashatja vagy megváltoztathatja.',
      'other': 'Az oldal titkosítva érkezik.',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Átirányítás HTTPS-re',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Aki https:// nélkül írja be a címet, a titkosítatlan oldalon marad. Irányíts át mindent HTTPS-re.',
      'other': 'Bárhogy írja be a címet a látogató, a titkosított oldalra jut.',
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
      'missing': 'A böngésző nem tudja, hogy mindig HTTPS-t használjon, így az első látogatás lehallgatható. Küldj Strict-Transport-Security fejlécet.',
      'short': 'Be van állítva, de a böngésző fél éven belül elfelejti. Egy év a szokásos.',
      'other': 'A böngésző megjegyzi, hogy csak HTTPS-t használjon.',
    });
    return '$_temp0';
  }

  @override
  String cspTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Tartalombiztonsági szabályzat (CSP)',
    });
    return '$_temp0';
  }

  @override
  String cspText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Semmi nem korlátozza, honnan futhat szkript. A Content-Security-Policy fejléc megfogja a becsempészett kódot.',
      'reportOnly': 'Még csak próbaüzemben megy: a szabálysértéseket jelenti, de nem állítja meg.',
      'other': 'A böngésző csak azt futtatja, amit az oldal megenged.',
    });
    return '$_temp0';
  }

  @override
  String framingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Kattintáslopás elleni védelem',
    });
    return '$_temp0';
  }

  @override
  String framingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Más oldal láthatatlan keretbe teheti ezt, és ellophatja a kattintásokat. Küldj X-Frame-Options fejlécet, vagy frame-ancestors szabályt a CSP-ben.',
      'other': 'Idegen oldal nem teheti keretbe.',
    });
    return '$_temp0';
  }

  @override
  String sniffingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Fájltípus-védelem',
    });
    return '$_temp0';
  }

  @override
  String sniffingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'A böngésző szkriptnek nézhet egy feltöltött fájlt. Küldj X-Content-Type-Options: nosniff fejlécet.',
      'other': 'A böngésző nem találgatja a fájlok típusát.',
    });
    return '$_temp0';
  }

  @override
  String referrerTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Hivatkozó adatainak védelme',
    });
    return '$_temp0';
  }

  @override
  String referrerText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Az oldal nem mondja meg, mennyit láthatnak a címeiből más oldalak. Küldj Referrer-Policy fejlécet.',
      'other': 'Az oldal megszabja, mit látnak mások a címeiből.',
    });
    return '$_temp0';
  }

  @override
  String cookiesTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Sütik'});
    return '$_temp0';
  }

  @override
  String cookiesText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Ezekről a sütikről hiányzik a Secure jelölés, így titkosítatlanul is utazhatnak.',
      'other': 'Minden süti csak titkosítva utazik.',
    });
    return '$_temp0';
  }

  @override
  String versionLeakTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Szoftververzió'});
    return '$_temp0';
  }

  @override
  String versionLeakText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'A szerver mindenkinek elárulja a pontos verzióját, ami segít a támadónak ismert rést keresni. Kapcsold ki.',
      'other': 'A szerver nem árulja el a verzióját.',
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
      'missing': 'Semmi nem mondja meg, mely szerverek küldhetnek levelet a domain nevében, így bárki küldhet. Vegyél fel SPF rekordot.',
      'several':
          'Több is van belőle, ezért mind érvénytelen. Vond össze őket egybe.',
      'open': 'Bárkinek megengedi, hogy a domain nevében küldjön. A végére -all vagy ~all kell.',
      'neutral': 'Nem foglal állást a fel nem sorolt szerverekről. A végére -all vagy ~all kell.',
      'other':
          'Felsorolja, mely szerverek küldhetnek levelet a domain nevében.',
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
      'missing': 'A levelezőszerverek nem tudják, mit tegyenek a hamis levelekkel, így azok könnyen célba érnek. Vegyél fel DMARC rekordot.',
      'none': 'Csak megfigyel: a hamis levél így is megérkezik. Ha a jelentések rendben vannak, a p=none helyett legyen quarantine vagy reject.',
      'other': 'A hamis levél a spambe kerül, vagy vissza is utasítják.',
    });
    return '$_temp0';
  }

  @override
  String mxTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Levelezőszerverek',
    });
    return '$_temp0';
  }

  @override
  String mxText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'A domain nem fogad levelet. A nevével attól még vissza lehet élni, ezért a két alábbi rekord ugyanúgy számít.',
      'other': 'A domain tud levelet fogadni.',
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
      'missing': 'A rekordok nincsenek aláírva, így egy hamis válasz máshová vezetheti a látogatókat. A DNS-szolgáltatónál kapcsolható be.',
      'other': 'A rekordok alá vannak írva, így útközben nem hamisíthatók.',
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
      'missing': 'Bármelyik kiállító adhat ki tanúsítványt a domainre. A CAA rekord leszűkíti arra, amelyiket használod.',
      'other': 'Csak a felsorolt kiállítók adhatnak ki tanúsítványt.',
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
      'missing': 'Az oldalnak nincs IPv6-címe. Enélkül is működik, de néhány mobilhálózat csak kerülőúton éri el.',
      'other': 'Az oldal az újabb internetprotokollon is elérhető.',
    });
    return '$_temp0';
  }

  @override
  String nameServersTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Névszerverek'});
    return '$_temp0';
  }

  @override
  String nameServersText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Csak egy van: ha leáll, vele áll a domain is.',
      'other': 'Ha az egyik leáll, válaszol a másik.',
    });
    return '$_temp0';
  }

  @override
  String daysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'még $n nap',
      zero: 'egy napon belül lejár',
    );
    return '$_temp0';
  }
}
