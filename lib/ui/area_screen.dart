import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../checks/fetch.dart';
import '../checks/report.dart';
import 'texts.dart';
import 'theme.dart';
import 'widgets.dart';

Color levelColor(BuildContext context, Level level) => switch (level) {
  Level.good => context.status.ok,
  Level.info => context.status.idle,
  Level.warn => context.status.warn,
  Level.bad => context.status.bad,
};

IconData levelIcon(Level level) => switch (level) {
  Level.good => Icons.check_circle_rounded,
  Level.info => Icons.info_rounded,
  Level.warn => Icons.error_rounded,
  Level.bad => Icons.cancel_rounded,
};

/// One area of a report: what is wrong first, then what is right, then the
/// measurements behind it.
class AreaScreen extends StatelessWidget {
  const AreaScreen({super.key, required this.report, required this.area});

  final Report report;
  final Area area;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final findings = report.findings.where((f) => f.area == area).toList();
    // Mail records build on each other, so they stay in their own order.
    if (area != Area.mail) {
      final order = {for (final (i, f) in findings.indexed) f: i};
      findings.sort((a, b) {
        final byLevel = b.level.index - a.level.index;
        return byLevel != 0 ? byLevel : order[a]! - order[b]!;
      });
    }
    return Scaffold(
      appBar: AppBar(title: Text(l.areaName(area.name))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          Text(
            l.areaAbout(area.name),
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          if (area == Area.speed && report.timing != null) ...[
            _TimingCard(report.timing!),
            const SizedBox(height: 12),
          ],
          for (final f in findings)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _FindingCard(f),
            ),
          if (area == Area.speed) ..._speedDetails(context),
          if (area == Area.certificate && report.cert != null)
            ..._certDetails(context),
        ],
      ),
    );
  }

  List<Widget> _speedDetails(BuildContext context) => [
    if (report.hops.length > 1) ...[
      SectionLabel(context.l.hopsTitle),
      Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              for (final h in report.hops)
                _Row(h.url, '${h.status} · ${context.l.milliseconds(h.ms)}'),
            ],
          ),
        ),
      ),
    ],
    if (report.address != null) ...[
      const SizedBox(height: 10),
      Card(child: _Row(context.l.addressLabel, report.address!)),
    ],
  ];

  List<Widget> _certDetails(BuildContext context) {
    final l = context.l, cert = report.cert!;
    final date = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return [
      SectionLabel(l.certTitle),
      Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              _Row(l.certSubject, cert.subject),
              _Row(l.certIssuer, cert.issuer),
              _Row(l.certFrom, date.format(cert.from.toLocal())),
              _Row(l.certUntil, date.format(cert.until.toLocal())),
              if (cert.key.isNotEmpty) _Row(l.certKey, cert.key),
              if (cert.names.isNotEmpty)
                _Row(
                  l.certNames,
                  [
                    ...cert.names.take(8),
                    if (cert.names.length > 8) '+${cert.names.length - 8}',
                  ].join('\n'),
                ),
            ],
          ),
        ),
      ),
    ];
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 6,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: mono(size: 12.5, height: 1.5),
          ),
        ),
      ],
    ),
  );
}

class _FindingCard extends StatelessWidget {
  const _FindingCard(this.finding);
  final Finding finding;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final color = levelColor(context, finding.level);
    final value = findingValue(l, finding);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(levelIcon(finding.level), color: color, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          findingTitle(l, finding),
                          style: context.text.titleMedium,
                        ),
                      ),
                      if (finding.cost > 0)
                        Text(
                          '−${finding.cost}',
                          style: mono(
                            size: 13,
                            weight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    findingText(l, finding),
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  if (value != null && value.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _Value(value),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A record or header as it was sent; a tap copies it.
class _Value extends StatelessWidget {
  const _Value(this.value);
  final String value;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.surfaceContainer,
    borderRadius: BorderRadius.circular(10),
    child: InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => Clipboard.setData(ClipboardData(text: value)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: SizedBox(
          width: double.infinity,
          child: Text(
            value,
            maxLines: 8,
            overflow: TextOverflow.ellipsis,
            style: mono(size: 12, height: 1.45),
          ),
        ),
      ),
    ),
  );
}

/// The parts of the wait, each starting where the one before it ended.
class _TimingCard extends StatelessWidget {
  const _TimingCard(this.timing);
  final Timing timing;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final parts = [
      ('dns', timing.dns),
      ('connect', timing.connect),
      if (timing.tls > 0) ('tls', timing.tls),
      ('server', timing.server),
    ];
    final total = timing.total == 0 ? 1 : timing.total;
    final longest = parts.map((p) => p.$2).reduce((a, b) => a > b ? a : b);
    var before = 0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(l.timingTitle, style: context.text.titleMedium),
                ),
                Text(
                  l.milliseconds(timing.total),
                  style: mono(size: 16, weight: FontWeight.w700),
                ),
              ],
            ),
            for (final (name, ms) in parts) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: Text(l.timingPart(name))),
                  Text(
                    l.milliseconds(ms),
                    style: mono(
                      size: 12.5,
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              _bar(
                context,
                from: before / total,
                size: ms / total,
                strong: ms == longest,
                next: before += ms,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _bar(
    BuildContext context, {
    required double from,
    required double size,
    required bool strong,
    required int next,
  }) => LayoutBuilder(
    builder: (context, box) {
      final width = (box.maxWidth * size).clamp(6.0, box.maxWidth);
      final left = (box.maxWidth * from).clamp(0.0, box.maxWidth - width);
      return Container(
        height: 8,
        width: box.maxWidth,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: context.colors.surfaceContainer,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Container(
          margin: EdgeInsets.only(left: left),
          width: width,
          decoration: BoxDecoration(
            color: context.colors.primary.withValues(alpha: strong ? 1 : 0.55),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      );
    },
  );
}
