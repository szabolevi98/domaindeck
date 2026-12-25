import 'package:flutter/material.dart';

import '../checks/fetch.dart';
import '../checks/report.dart';
import '../l10n/generated/app_localizations.dart';
import '../monitor/log.dart';

typedef _Text = String Function(String state);

(_Text, _Text) _texts(AppLocalizations l, Topic topic) => switch (topic) {
  Topic.responseTime => (l.responseTimeTitle, l.responseTimeText),
  Topic.serverError => (l.serverErrorTitle, l.serverErrorText),
  Topic.redirects => (l.redirectsTitle, l.redirectsText),
  Topic.http2 => (l.http2Title, l.http2Text),
  Topic.compression => (l.compressionTitle, l.compressionText),
  Topic.certificate => (l.certificateTitle, l.certificateText),
  Topic.expiry => (l.expiryTitle, l.expiryText),
  Topic.tls13 => (l.tls13Title, l.tls13Text),
  Topic.https => (l.httpsTitle, l.httpsText),
  Topic.httpsRedirect => (l.httpsRedirectTitle, l.httpsRedirectText),
  Topic.hsts => (l.hstsTitle, l.hstsText),
  Topic.csp => (l.cspTitle, l.cspText),
  Topic.framing => (l.framingTitle, l.framingText),
  Topic.sniffing => (l.sniffingTitle, l.sniffingText),
  Topic.referrer => (l.referrerTitle, l.referrerText),
  Topic.cookies => (l.cookiesTitle, l.cookiesText),
  Topic.versionLeak => (l.versionLeakTitle, l.versionLeakText),
  Topic.spf => (l.spfTitle, l.spfText),
  Topic.dmarc => (l.dmarcTitle, l.dmarcText),
  Topic.mx => (l.mxTitle, l.mxText),
  Topic.dnssec => (l.dnssecTitle, l.dnssecText),
  Topic.caa => (l.caaTitle, l.caaText),
  Topic.ipv6 => (l.ipv6Title, l.ipv6Text),
  Topic.nameServers => (l.nameServersTitle, l.nameServersText),
};

String findingTitle(AppLocalizations l, Finding f) =>
    _texts(l, f.topic).$1(f.state);

String findingText(AppLocalizations l, Finding f) =>
    _texts(l, f.topic).$2(f.state);

/// What was seen, in words where it is a bare number.
String? findingValue(AppLocalizations l, Finding f) => switch (f.topic) {
  Topic.expiry => l.daysLeft(int.parse(f.value!)),
  Topic.serverError => 'HTTP ${f.value}',
  // Said by the sentence already.
  Topic.cookies when f.level == Level.good => null,
  _ => f.value,
};

/// The one line an area shows in the report: its worst news, or its figure.
String areaSummary(AppLocalizations l, Report r, Area area) {
  final own = r.findings.where((f) => f.area == area).toList();
  if (own.isEmpty) return l.areaUnknown;
  final wrong = own.where((f) => f.cost > 0).toList()
    ..sort((a, b) => b.cost - a.cost);
  if (area == Area.speed && r.timing != null) {
    return l.milliseconds(r.timing!.total);
  }
  if (wrong.isEmpty) {
    return area == Area.certificate
        ? l.daysLeft(r.cert!.daysLeft(r.time))
        : l.toFix(0);
  }
  return l.toFix(wrong.length);
}

String problemText(AppLocalizations l, Problem p) => l.problem(p.name);
String failureText(AppLocalizations l, Failure f) => l.problem(f.name);

String agoText(AppLocalizations l, DateTime time, [DateTime? now]) {
  final d = (now ?? DateTime.now()).difference(time);
  if (d.inMinutes < 1) return l.agoNow;
  if (d.inHours < 1) return l.agoMinutes(d.inMinutes);
  if (d.inDays < 1) return l.agoHours(d.inHours);
  return l.agoDays(d.inDays);
}

String durationText(AppLocalizations l, Duration d) {
  if (d.inHours < 1) {
    return l.durationMinutes(d.inMinutes < 1 ? 1 : d.inMinutes);
  }
  if (d.inDays < 1) return l.durationHours(d.inHours, d.inMinutes % 60);
  return l.durationDays(d.inDays, d.inHours % 24);
}

IconData areaIcon(Area area) => switch (area) {
  Area.speed => Icons.bolt_rounded,
  Area.certificate => Icons.lock_rounded,
  Area.security => Icons.shield_rounded,
  Area.mail => Icons.mail_rounded,
  Area.dns => Icons.public_rounded,
};
