// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DomainDeck';

  @override
  String get cancel => 'Cancel';

  @override
  String get homeHint => 'A domain or a link';

  @override
  String get homeCheck => 'Check';

  @override
  String get homeInvalid =>
      'That is not a domain. Try something like example.com.';

  @override
  String get homeWatched => 'Watched sites';

  @override
  String get homeEmptyTitle => 'How is your website doing?';

  @override
  String get homeEmpty =>
      'Type a domain, and in a few seconds see how fast it is, whether its certificate and security are right, and whether others can send mail in its name. Watch the sites that matter, and get a notification when one goes down.';

  @override
  String get homeTry => 'Or try one of these';

  @override
  String get refresh => 'Check again';

  @override
  String get share => 'Share as PDF';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get statusDown => 'Not working';

  @override
  String milliseconds(int ms) {
    return '$ms ms';
  }

  @override
  String get agoNow => 'just now';

  @override
  String agoMinutes(int n) {
    return '$n min ago';
  }

  @override
  String agoHours(int n) {
    return '$n h ago';
  }

  @override
  String agoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days ago',
      one: 'yesterday',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int m) {
    return '$m min';
  }

  @override
  String durationHours(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durationDays(int d, int h) {
    return '$d d $h h';
  }

  @override
  String scanning(String host) {
    return 'Checking $host';
  }

  @override
  String get scanningHint => 'This takes a few seconds.';

  @override
  String get offlineTitle => 'No connection';

  @override
  String get offline =>
      'The phone is offline, so the site cannot be checked. Connect and try again.';

  @override
  String get scanFailed => 'The check could not be finished. Try again.';

  @override
  String get retry => 'Try again';

  @override
  String get unreachableTitle => 'The site cannot be reached';

  @override
  String get watch => 'Watch this site';

  @override
  String get watchHint =>
      'Get a notification when it goes down and when it is back.';

  @override
  String get watched => 'Watched';

  @override
  String get watchedOff =>
      'Watched, but background checks are off in the settings';

  @override
  String get unwatch => 'Stop watching';

  @override
  String unwatchTitle(String host) {
    return 'Stop watching $host?';
  }

  @override
  String get unwatchMessage => 'Its history goes too.';

  @override
  String get watchAdded =>
      'Watching it. You get a notification if it goes down.';

  @override
  String get watchAddedOff =>
      'Added to your sites. Background checks are off in the settings.';

  @override
  String verdict(String grade) {
    String _temp0 = intl.Intl.selectLogic(grade, {
      'a': 'In great shape',
      'b': 'In good shape',
      'c': 'Fair, with things to fix',
      'd': 'Needs work',
      'e': 'In poor shape',
      'other': 'Serious problems',
    });
    return '$_temp0';
  }

  @override
  String toFix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n things to fix',
      one: '1 thing to fix',
      zero: 'Nothing to fix',
    );
    return '$_temp0';
  }

  @override
  String scoreOf(int score) {
    return '$score of 100 points';
  }

  @override
  String checkedAt(String when) {
    return 'Checked $when';
  }

  @override
  String areaName(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Speed',
      'certificate': 'Certificate',
      'security': 'Security',
      'mail': 'Mail protection',
      'dns': 'DNS',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String areaAbout(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'How long a visitor waits for the first byte of the page. It is measured from this phone, so its connection counts too.',
      'certificate': 'It proves that visitors reach the real site, and encrypts what they send.',
      'security': 'How the site asks browsers to protect its visitors.',
      'mail': 'Whether others can send mail that looks like it came from this domain.',
      'dns': 'The records that lead visitors and mail to the right place.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get areaUnknown => 'Could not be checked';

  @override
  String get timingTitle => 'Where the time goes';

  @override
  String timingPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'dns': 'DNS lookup',
      'connect': 'Connection',
      'tls': 'Encryption',
      'server': 'Server',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get hopsTitle => 'The way to the page';

  @override
  String get certTitle => 'Details';

  @override
  String get certSubject => 'Issued to';

  @override
  String get certIssuer => 'Issued by';

  @override
  String get certFrom => 'Valid from';

  @override
  String get certUntil => 'Valid until';

  @override
  String get certKey => 'Key';

  @override
  String get certNames => 'Good for';

  @override
  String get addressLabel => 'Server address';

  @override
  String get historyTitle => 'History';

  @override
  String get historySpeed => 'Response time, ms';

  @override
  String get historyWaiting =>
      'The chart appears after a few background checks.';

  @override
  String get uptimeDay => '24 hours';

  @override
  String get uptimeWeek => '7 days';

  @override
  String get uptimeMonth => '30 days';

  @override
  String get uptimeLabel => 'Uptime';

  @override
  String get outagesTitle => 'Outages';

  @override
  String get outagesNone => 'None in the last 30 days';

  @override
  String get outageOngoing => 'still going on';

  @override
  String problem(String problem) {
    String _temp0 = intl.Intl.selectLogic(problem, {
      'noSuchName': 'The domain does not exist or has no address.',
      'refused': 'The server refuses the connection.',
      'timeout': 'The server does not answer in time.',
      'tls': 'No secure connection could be made.',
      'notHttp': 'Something answers, but it is not a website.',
      'dropped': 'The server hung up without an answer.',
      'serverError': 'The server answers with an error.',
      'certificate': 'Browsers reject the certificate.',
      'other': 'It does not work.',
    });
    return '$_temp0';
  }

  @override
  String get notifyChannel => 'Site monitoring';

  @override
  String get notifyChannelHint =>
      'A watched site went down or came back, or its certificate runs out';

  @override
  String notifyDown(String host) {
    return '$host is down';
  }

  @override
  String notifyUp(String host) {
    return '$host is back';
  }

  @override
  String notifyUpBody(String time) {
    return 'It was down for $time.';
  }

  @override
  String notifyCert(String host) {
    return '$host: certificate runs out';
  }

  @override
  String notifyCertBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left. After that browsers will warn visitors away.',
      one: '1 day left. After that browsers will warn visitors away.',
      zero:
          'Less than a day left. After that browsers will warn visitors away.',
    );
    return '$_temp0';
  }

  @override
  String get widgetEmpty => 'Watch a site in DomainDeck to see it here.';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'Same as the phone';

  @override
  String get monitorTitle => 'Background checks';

  @override
  String monitorEvery(String every) {
    String _temp0 = intl.Intl.selectLogic(every, {
      'off': 'Off',
      'm15': 'Every 15 minutes',
      'm30': 'Every 30 minutes',
      'm60': 'Every hour',
      'm180': 'Every 3 hours',
      'm360': 'Every 6 hours',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get monitorHint =>
      'Android decides the exact moment, and may put checks off to save the battery.';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutText => 'Is a website healthy? One grade says it.';

  @override
  String get aboutSource => 'Source code';

  @override
  String get aboutPrivacy => 'Privacy policy';

  @override
  String get aboutScore => 'How the grade is made';

  @override
  String get aboutScoreText =>
      'Each area starts from 100 points and loses some for what is wrong. The grade is their weighted average: security 30%, certificate 25%, speed 20%, mail protection 15%, DNS 10%. A site without HTTPS, with a certificate browsers reject, or with a server error gets an F whatever else is right.';

  @override
  String get pdfTitle => 'Website report';

  @override
  String get pdfFix => 'What to fix';

  @override
  String get pdfGood => 'What is right';

  @override
  String get pdfFooter => 'Made with DomainDeck';

  @override
  String responseTimeTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Response time'});
    return '$_temp0';
  }

  @override
  String responseTimeText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'fast': 'Quick: visitors hardly notice the wait.',
      'fair': 'Noticeable, but bearable. See which part takes the longest.',
      'slow': 'Slow: some visitors leave before the page appears. A cache or a server closer to them helps most.',
      'other': 'Very slow. Check the load of the server and add a cache.',
    });
    return '$_temp0';
  }

  @override
  String serverErrorTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Server error',
      'other': 'The page turned the check away',
    });
    return '$_temp0';
  }

  @override
  String serverErrorText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server':
          'Visitors see an error instead of the page. The server log says why.',
      'other': 'The server works, but answered with this code. Many sites do so to programs that are not browsers.',
    });
    return '$_temp0';
  }

  @override
  String redirectsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Redirects'});
    return '$_temp0';
  }

  @override
  String redirectsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'many': 'The visitor is sent on several times, and waits each time. Lead straight to the final address.',
      'other': 'Few enough not to slow the visitor down.',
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
      'missing': 'The site uses the older HTTP/1.1, which loads pictures and scripts more slowly. It is one setting on most servers.',
      'other': 'Everything on the page can load at once over one connection.',
    });
    return '$_temp0';
  }

  @override
  String compressionTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Compression'});
    return '$_temp0';
  }

  @override
  String compressionText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'The page is sent uncompressed. With gzip or Brotli it would be a fraction of the size.',
      'other': 'The page is sent compressed, so it arrives sooner.',
    });
    return '$_temp0';
  }

  @override
  String certificateTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Certificate'});
    return '$_temp0';
  }

  @override
  String certificateText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'ok': 'Valid, and browsers trust it.',
      'missing': 'There is none, so everything travels unencrypted and browsers mark the site as not secure. Let\'s Encrypt gives one for free.',
      'expired':
          'It has run out. Browsers warn visitors away until it is renewed.',
      'notYetValid': 'It is not valid yet. Check the date it starts from, and the clock of this phone.',
      'wrongName':
          'It was issued to another name, so browsers warn visitors away.',
      'selfSigned': 'The server issued it to itself, so nobody vouches for it. Browsers warn visitors away.',
      'other': 'No known authority vouches for it. Often the intermediate certificate is missing from the server.',
    });
    return '$_temp0';
  }

  @override
  String expiryTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Expiry'});
    return '$_temp0';
  }

  @override
  String expiryText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'soon': 'It should have been renewed by now. Check that the automatic renewal runs.',
      'verySoon': 'It runs out any day now. Renew it at once.',
      'other': 'There is plenty of time left.',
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
      'missing': 'The server only knows older encryption. TLS 1.3 is safer, and connects faster.',
      'other': 'The newest and fastest encryption is in use.',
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
      'missing': 'The page is only there unencrypted: anyone on the way can read or change it.',
      'other': 'The page arrives encrypted.',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Redirect to HTTPS',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Whoever types the address without https:// stays on the unencrypted page. Redirect everything to HTTPS.',
      'other':
          'Visitors land on the encrypted page however they type the address.',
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
      'missing': 'Browsers are not told to always use HTTPS, so the first visit can be tapped. Send a Strict-Transport-Security header.',
      'short': 'Set, but browsers forget it in less than half a year. A year is usual.',
      'other': 'Browsers remember to use HTTPS only.',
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
      'missing': 'Nothing limits where scripts may come from. A Content-Security-Policy header blunts injected code.',
      'reportOnly':
          'It is only being tried out: violations are reported, not stopped.',
      'other': 'The browser only runs what the site allows.',
    });
    return '$_temp0';
  }

  @override
  String framingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Clickjacking protection',
    });
    return '$_temp0';
  }

  @override
  String framingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Another site can put this one in an invisible frame and steal clicks. Send X-Frame-Options, or frame-ancestors in the CSP.',
      'other': 'Strangers cannot put the site in a frame.',
    });
    return '$_temp0';
  }

  @override
  String sniffingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Content type protection',
    });
    return '$_temp0';
  }

  @override
  String sniffingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'The browser may take an uploaded file for a script. Send X-Content-Type-Options: nosniff.',
      'other': 'The browser does not guess at file types.',
    });
    return '$_temp0';
  }

  @override
  String referrerTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Referrer policy'});
    return '$_temp0';
  }

  @override
  String referrerText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'The site does not say how much of its addresses other sites may see. Send a Referrer-Policy header.',
      'other': 'The site decides what others see of its addresses.',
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
      'missing': 'These cookies lack the Secure flag, so they can also travel unencrypted.',
      'other': 'Every cookie travels encrypted only.',
    });
    return '$_temp0';
  }

  @override
  String versionLeakTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Software version'});
    return '$_temp0';
  }

  @override
  String versionLeakText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'The server tells everyone its exact version, which helps attackers pick a known hole. Turn it off.',
      'other': 'The server does not give its version away.',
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
      'missing': 'Nothing says which servers may send mail for the domain, so anyone can. Add an SPF record.',
      'several': 'There is more than one, which makes all of them void. Merge them into one.',
      'open':
          'It lets anyone send mail for the domain. End it with -all or ~all.',
      'neutral': 'It takes no stand on servers that are not listed. End it with -all or ~all.',
      'other': 'It lists the servers that may send mail for the domain.',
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
      'missing': 'Mail servers are not told what to do with forged mail, so it may well arrive. Add a DMARC record.',
      'none': 'It only watches: forged mail still arrives. When the reports look right, change p=none to quarantine or reject.',
      'other': 'Forged mail is put in spam or turned away.',
    });
    return '$_temp0';
  }

  @override
  String mxTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Mail servers'});
    return '$_temp0';
  }

  @override
  String mxText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'The domain takes no mail. Its name can still be forged, so the two records below matter all the same.',
      'other': 'The domain can receive mail.',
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
      'missing': 'The records are not signed, so a forged answer could lead visitors elsewhere. It can be turned on at the DNS provider.',
      'other': 'The records are signed, so they cannot be forged on the way.',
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
      'missing': 'Any authority may issue a certificate for the domain. A CAA record narrows it to the one you use.',
      'other': 'Only the listed authorities may issue certificates.',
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
      'missing': 'The site has no IPv6 address. It works without one, but some mobile networks reach it by a detour.',
      'other': 'The site can be reached over the newer internet protocol too.',
    });
    return '$_temp0';
  }

  @override
  String nameServersTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Name servers'});
    return '$_temp0';
  }

  @override
  String nameServersText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'There is only one: if it stops, the domain stops with it.',
      'other': 'If one stops, another answers.',
    });
    return '$_temp0';
  }

  @override
  String daysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days left',
      one: '1 day left',
      zero: 'less than a day left',
    );
    return '$_temp0';
  }
}
