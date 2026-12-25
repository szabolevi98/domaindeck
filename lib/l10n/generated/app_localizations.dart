import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hu'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'DomainDeck'**
  String get appTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @homeHint.
  ///
  /// In en, this message translates to:
  /// **'A domain or a link'**
  String get homeHint;

  /// No description provided for @homeCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get homeCheck;

  /// No description provided for @homeInvalid.
  ///
  /// In en, this message translates to:
  /// **'That is not a domain. Try something like example.com.'**
  String get homeInvalid;

  /// No description provided for @homeWatched.
  ///
  /// In en, this message translates to:
  /// **'Watched sites'**
  String get homeWatched;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'How is your website doing?'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type a domain, and in a few seconds see how fast it is, whether its certificate and security are right, and whether others can send mail in its name. Watch the sites that matter, and get a notification when one goes down.'**
  String get homeEmpty;

  /// No description provided for @homeTry.
  ///
  /// In en, this message translates to:
  /// **'Or try one of these'**
  String get homeTry;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get refresh;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share as PDF'**
  String get share;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @statusDown.
  ///
  /// In en, this message translates to:
  /// **'Not working'**
  String get statusDown;

  /// No description provided for @milliseconds.
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String milliseconds(int ms);

  /// No description provided for @agoNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get agoNow;

  /// No description provided for @agoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String agoMinutes(int n);

  /// No description provided for @agoHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String agoHours(int n);

  /// No description provided for @agoDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{yesterday} other{{n} days ago}}'**
  String agoDays(int n);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m} min'**
  String durationMinutes(int m);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String durationHours(int h, int m);

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'{d} d {h} h'**
  String durationDays(int d, int h);

  /// No description provided for @scanning.
  ///
  /// In en, this message translates to:
  /// **'Checking {host}'**
  String scanning(String host);

  /// No description provided for @scanningHint.
  ///
  /// In en, this message translates to:
  /// **'This takes a few seconds.'**
  String get scanningHint;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get offlineTitle;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'The phone is offline, so the site cannot be checked. Connect and try again.'**
  String get offline;

  /// No description provided for @scanFailed.
  ///
  /// In en, this message translates to:
  /// **'The check could not be finished. Try again.'**
  String get scanFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @unreachableTitle.
  ///
  /// In en, this message translates to:
  /// **'The site cannot be reached'**
  String get unreachableTitle;

  /// No description provided for @watch.
  ///
  /// In en, this message translates to:
  /// **'Watch this site'**
  String get watch;

  /// No description provided for @watchHint.
  ///
  /// In en, this message translates to:
  /// **'Get a notification when it goes down and when it is back.'**
  String get watchHint;

  /// No description provided for @watched.
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get watched;

  /// No description provided for @watchedOff.
  ///
  /// In en, this message translates to:
  /// **'Watched, but background checks are off in the settings'**
  String get watchedOff;

  /// No description provided for @unwatch.
  ///
  /// In en, this message translates to:
  /// **'Stop watching'**
  String get unwatch;

  /// No description provided for @unwatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop watching {host}?'**
  String unwatchTitle(String host);

  /// No description provided for @unwatchMessage.
  ///
  /// In en, this message translates to:
  /// **'Its history goes too.'**
  String get unwatchMessage;

  /// No description provided for @watchAdded.
  ///
  /// In en, this message translates to:
  /// **'Watching it. You get a notification if it goes down.'**
  String get watchAdded;

  /// No description provided for @watchAddedOff.
  ///
  /// In en, this message translates to:
  /// **'Added to your sites. Background checks are off in the settings.'**
  String get watchAddedOff;

  /// No description provided for @verdict.
  ///
  /// In en, this message translates to:
  /// **'{grade, select, a{In great shape} b{In good shape} c{Fair, with things to fix} d{Needs work} e{In poor shape} other{Serious problems}}'**
  String verdict(String grade);

  /// No description provided for @toFix.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Nothing to fix} =1{1 thing to fix} other{{n} things to fix}}'**
  String toFix(int n);

  /// No description provided for @scoreOf.
  ///
  /// In en, this message translates to:
  /// **'{score} of 100 points'**
  String scoreOf(int score);

  /// No description provided for @checkedAt.
  ///
  /// In en, this message translates to:
  /// **'Checked {when}'**
  String checkedAt(String when);

  /// No description provided for @areaName.
  ///
  /// In en, this message translates to:
  /// **'{area, select, speed{Speed} certificate{Certificate} security{Security} mail{Mail protection} dns{DNS} other{}}'**
  String areaName(String area);

  /// No description provided for @areaAbout.
  ///
  /// In en, this message translates to:
  /// **'{area, select, speed{How long a visitor waits for the first byte of the page. It is measured from this phone, so its connection counts too.} certificate{It proves that visitors reach the real site, and encrypts what they send.} security{How the site asks browsers to protect its visitors.} mail{Whether others can send mail that looks like it came from this domain.} dns{The records that lead visitors and mail to the right place.} other{}}'**
  String areaAbout(String area);

  /// No description provided for @areaUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not be checked'**
  String get areaUnknown;

  /// No description provided for @timingTitle.
  ///
  /// In en, this message translates to:
  /// **'Where the time goes'**
  String get timingTitle;

  /// No description provided for @timingPart.
  ///
  /// In en, this message translates to:
  /// **'{part, select, dns{DNS lookup} connect{Connection} tls{Encryption} server{Server} other{}}'**
  String timingPart(String part);

  /// No description provided for @hopsTitle.
  ///
  /// In en, this message translates to:
  /// **'The way to the page'**
  String get hopsTitle;

  /// No description provided for @certTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get certTitle;

  /// No description provided for @certSubject.
  ///
  /// In en, this message translates to:
  /// **'Issued to'**
  String get certSubject;

  /// No description provided for @certIssuer.
  ///
  /// In en, this message translates to:
  /// **'Issued by'**
  String get certIssuer;

  /// No description provided for @certFrom.
  ///
  /// In en, this message translates to:
  /// **'Valid from'**
  String get certFrom;

  /// No description provided for @certUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get certUntil;

  /// No description provided for @certKey.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get certKey;

  /// No description provided for @certNames.
  ///
  /// In en, this message translates to:
  /// **'Good for'**
  String get certNames;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get addressLabel;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historySpeed.
  ///
  /// In en, this message translates to:
  /// **'Response time, ms'**
  String get historySpeed;

  /// No description provided for @historyWaiting.
  ///
  /// In en, this message translates to:
  /// **'The chart appears after a few background checks.'**
  String get historyWaiting;

  /// No description provided for @uptimeDay.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get uptimeDay;

  /// No description provided for @uptimeWeek.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get uptimeWeek;

  /// No description provided for @uptimeMonth.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get uptimeMonth;

  /// No description provided for @uptimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get uptimeLabel;

  /// No description provided for @outagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Outages'**
  String get outagesTitle;

  /// No description provided for @outagesNone.
  ///
  /// In en, this message translates to:
  /// **'None in the last 30 days'**
  String get outagesNone;

  /// No description provided for @outageOngoing.
  ///
  /// In en, this message translates to:
  /// **'still going on'**
  String get outageOngoing;

  /// No description provided for @problem.
  ///
  /// In en, this message translates to:
  /// **'{problem, select, noSuchName{The domain does not exist or has no address.} refused{The server refuses the connection.} timeout{The server does not answer in time.} tls{No secure connection could be made.} notHttp{Something answers, but it is not a website.} dropped{The server hung up without an answer.} serverError{The server answers with an error.} certificate{Browsers reject the certificate.} other{It does not work.}}'**
  String problem(String problem);

  /// No description provided for @notifyChannel.
  ///
  /// In en, this message translates to:
  /// **'Site monitoring'**
  String get notifyChannel;

  /// No description provided for @notifyChannelHint.
  ///
  /// In en, this message translates to:
  /// **'A watched site went down or came back, or its certificate runs out'**
  String get notifyChannelHint;

  /// No description provided for @notifyDown.
  ///
  /// In en, this message translates to:
  /// **'{host} is down'**
  String notifyDown(String host);

  /// No description provided for @notifyUp.
  ///
  /// In en, this message translates to:
  /// **'{host} is back'**
  String notifyUp(String host);

  /// No description provided for @notifyUpBody.
  ///
  /// In en, this message translates to:
  /// **'It was down for {time}.'**
  String notifyUpBody(String time);

  /// No description provided for @notifyCert.
  ///
  /// In en, this message translates to:
  /// **'{host}: certificate runs out'**
  String notifyCert(String host);

  /// No description provided for @notifyCertBody.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Less than a day left. After that browsers will warn visitors away.} =1{1 day left. After that browsers will warn visitors away.} other{{days} days left. After that browsers will warn visitors away.}}'**
  String notifyCertBody(int days);

  /// No description provided for @widgetEmpty.
  ///
  /// In en, this message translates to:
  /// **'Watch a site in DomainDeck to see it here.'**
  String get widgetEmpty;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get languageSystem;

  /// No description provided for @monitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Background checks'**
  String get monitorTitle;

  /// No description provided for @monitorEvery.
  ///
  /// In en, this message translates to:
  /// **'{every, select, off{Off} m15{Every 15 minutes} m30{Every 30 minutes} m60{Every hour} m180{Every 3 hours} m360{Every 6 hours} other{}}'**
  String monitorEvery(String every);

  /// No description provided for @monitorHint.
  ///
  /// In en, this message translates to:
  /// **'Android decides the exact moment, and may put checks off to save the battery.'**
  String get monitorHint;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'Is a website healthy? One grade says it.'**
  String get aboutText;

  /// No description provided for @aboutSource.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get aboutSource;

  /// No description provided for @aboutPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get aboutPrivacy;

  /// No description provided for @aboutScore.
  ///
  /// In en, this message translates to:
  /// **'How the grade is made'**
  String get aboutScore;

  /// No description provided for @aboutScoreText.
  ///
  /// In en, this message translates to:
  /// **'Each area starts from 100 points and loses some for what is wrong. The grade is their weighted average: security 30%, certificate 25%, speed 20%, mail protection 15%, DNS 10%. A site without HTTPS, with a certificate browsers reject, or with a server error gets an F whatever else is right.'**
  String get aboutScoreText;

  /// No description provided for @pdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Website report'**
  String get pdfTitle;

  /// No description provided for @pdfFix.
  ///
  /// In en, this message translates to:
  /// **'What to fix'**
  String get pdfFix;

  /// No description provided for @pdfGood.
  ///
  /// In en, this message translates to:
  /// **'What is right'**
  String get pdfGood;

  /// No description provided for @pdfFooter.
  ///
  /// In en, this message translates to:
  /// **'Made with DomainDeck'**
  String get pdfFooter;

  /// No description provided for @responseTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Response time}}'**
  String responseTimeTitle(String state);

  /// No description provided for @responseTimeText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, fast{Quick: visitors hardly notice the wait.} fair{Noticeable, but bearable. See which part takes the longest.} slow{Slow: some visitors leave before the page appears. A cache or a server closer to them helps most.} other{Very slow. Check the load of the server and add a cache.}}'**
  String responseTimeText(String state);

  /// No description provided for @serverErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select, server{Server error} other{The page turned the check away}}'**
  String serverErrorTitle(String state);

  /// No description provided for @serverErrorText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, server{Visitors see an error instead of the page. The server log says why.} other{The server works, but answered with this code. Many sites do so to programs that are not browsers.}}'**
  String serverErrorText(String state);

  /// No description provided for @redirectsTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Redirects}}'**
  String redirectsTitle(String state);

  /// No description provided for @redirectsText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, many{The visitor is sent on several times, and waits each time. Lead straight to the final address.} other{Few enough not to slow the visitor down.}}'**
  String redirectsText(String state);

  /// No description provided for @http2Title.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{HTTP/2}}'**
  String http2Title(String state);

  /// No description provided for @http2Text.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The site uses the older HTTP/1.1, which loads pictures and scripts more slowly. It is one setting on most servers.} other{Everything on the page can load at once over one connection.}}'**
  String http2Text(String state);

  /// No description provided for @compressionTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Compression}}'**
  String compressionTitle(String state);

  /// No description provided for @compressionText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The page is sent uncompressed. With gzip or Brotli it would be a fraction of the size.} other{The page is sent compressed, so it arrives sooner.}}'**
  String compressionText(String state);

  /// No description provided for @certificateTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Certificate}}'**
  String certificateTitle(String state);

  /// No description provided for @certificateText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, ok{Valid, and browsers trust it.} missing{There is none, so everything travels unencrypted and browsers mark the site as not secure. Let\'s Encrypt gives one for free.} expired{It has run out. Browsers warn visitors away until it is renewed.} notYetValid{It is not valid yet. Check the date it starts from, and the clock of this phone.} wrongName{It was issued to another name, so browsers warn visitors away.} selfSigned{The server issued it to itself, so nobody vouches for it. Browsers warn visitors away.} other{No known authority vouches for it. Often the intermediate certificate is missing from the server.}}'**
  String certificateText(String state);

  /// No description provided for @expiryTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Expiry}}'**
  String expiryTitle(String state);

  /// No description provided for @expiryText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, soon{It should have been renewed by now. Check that the automatic renewal runs.} verySoon{It runs out any day now. Renew it at once.} other{There is plenty of time left.}}'**
  String expiryText(String state);

  /// No description provided for @tls13Title.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{TLS 1.3}}'**
  String tls13Title(String state);

  /// No description provided for @tls13Text.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The server only knows older encryption. TLS 1.3 is safer, and connects faster.} other{The newest and fastest encryption is in use.}}'**
  String tls13Text(String state);

  /// No description provided for @httpsTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{HTTPS}}'**
  String httpsTitle(String state);

  /// No description provided for @httpsText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The page is only there unencrypted: anyone on the way can read or change it.} other{The page arrives encrypted.}}'**
  String httpsText(String state);

  /// No description provided for @httpsRedirectTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Redirect to HTTPS}}'**
  String httpsRedirectTitle(String state);

  /// No description provided for @httpsRedirectText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Whoever types the address without https:// stays on the unencrypted page. Redirect everything to HTTPS.} other{Visitors land on the encrypted page however they type the address.}}'**
  String httpsRedirectText(String state);

  /// No description provided for @hstsTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{HSTS}}'**
  String hstsTitle(String state);

  /// No description provided for @hstsText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Browsers are not told to always use HTTPS, so the first visit can be tapped. Send a Strict-Transport-Security header.} short{Set, but browsers forget it in less than half a year. A year is usual.} other{Browsers remember to use HTTPS only.}}'**
  String hstsText(String state);

  /// No description provided for @cspTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Content Security Policy}}'**
  String cspTitle(String state);

  /// No description provided for @cspText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Nothing limits where scripts may come from. A Content-Security-Policy header blunts injected code.} reportOnly{It is only being tried out: violations are reported, not stopped.} other{The browser only runs what the site allows.}}'**
  String cspText(String state);

  /// No description provided for @framingTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Clickjacking protection}}'**
  String framingTitle(String state);

  /// No description provided for @framingText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Another site can put this one in an invisible frame and steal clicks. Send X-Frame-Options, or frame-ancestors in the CSP.} other{Strangers cannot put the site in a frame.}}'**
  String framingText(String state);

  /// No description provided for @sniffingTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Content type protection}}'**
  String sniffingTitle(String state);

  /// No description provided for @sniffingText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The browser may take an uploaded file for a script. Send X-Content-Type-Options: nosniff.} other{The browser does not guess at file types.}}'**
  String sniffingText(String state);

  /// No description provided for @referrerTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Referrer policy}}'**
  String referrerTitle(String state);

  /// No description provided for @referrerText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The site does not say how much of its addresses other sites may see. Send a Referrer-Policy header.} other{The site decides what others see of its addresses.}}'**
  String referrerText(String state);

  /// No description provided for @cookiesTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Cookies}}'**
  String cookiesTitle(String state);

  /// No description provided for @cookiesText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{These cookies lack the Secure flag, so they can also travel unencrypted.} other{Every cookie travels encrypted only.}}'**
  String cookiesText(String state);

  /// No description provided for @versionLeakTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Software version}}'**
  String versionLeakTitle(String state);

  /// No description provided for @versionLeakText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The server tells everyone its exact version, which helps attackers pick a known hole. Turn it off.} other{The server does not give its version away.}}'**
  String versionLeakText(String state);

  /// No description provided for @spfTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{SPF}}'**
  String spfTitle(String state);

  /// No description provided for @spfText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Nothing says which servers may send mail for the domain, so anyone can. Add an SPF record.} several{There is more than one, which makes all of them void. Merge them into one.} open{It lets anyone send mail for the domain. End it with -all or ~all.} neutral{It takes no stand on servers that are not listed. End it with -all or ~all.} other{It lists the servers that may send mail for the domain.}}'**
  String spfText(String state);

  /// No description provided for @dmarcTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{DMARC}}'**
  String dmarcTitle(String state);

  /// No description provided for @dmarcText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Mail servers are not told what to do with forged mail, so it may well arrive. Add a DMARC record.} none{It only watches: forged mail still arrives. When the reports look right, change p=none to quarantine or reject.} other{Forged mail is put in spam or turned away.}}'**
  String dmarcText(String state);

  /// No description provided for @mxTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Mail servers}}'**
  String mxTitle(String state);

  /// No description provided for @mxText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The domain takes no mail. Its name can still be forged, so the two records below matter all the same.} other{The domain can receive mail.}}'**
  String mxText(String state);

  /// No description provided for @dnssecTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{DNSSEC}}'**
  String dnssecTitle(String state);

  /// No description provided for @dnssecText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The records are not signed, so a forged answer could lead visitors elsewhere. It can be turned on at the DNS provider.} other{The records are signed, so they cannot be forged on the way.}}'**
  String dnssecText(String state);

  /// No description provided for @caaTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{CAA}}'**
  String caaTitle(String state);

  /// No description provided for @caaText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{Any authority may issue a certificate for the domain. A CAA record narrows it to the one you use.} other{Only the listed authorities may issue certificates.}}'**
  String caaText(String state);

  /// No description provided for @ipv6Title.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{IPv6}}'**
  String ipv6Title(String state);

  /// No description provided for @ipv6Text.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{The site has no IPv6 address. It works without one, but some mobile networks reach it by a detour.} other{The site can be reached over the newer internet protocol too.}}'**
  String ipv6Text(String state);

  /// No description provided for @nameServersTitle.
  ///
  /// In en, this message translates to:
  /// **'{state, select,  other{Name servers}}'**
  String nameServersTitle(String state);

  /// No description provided for @nameServersText.
  ///
  /// In en, this message translates to:
  /// **'{state, select, missing{There is only one: if it stops, the domain stops with it.} other{If one stops, another answers.}}'**
  String nameServersText(String state);

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{less than a day left} =1{1 day left} other{{n} days left}}'**
  String daysLeft(int n);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'hu'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
