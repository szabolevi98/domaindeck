import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../data/app_data.dart';
import '../monitor/log.dart';
import 'texts.dart';
import 'theme.dart';
import 'widgets.dart';

/// How a watched site has done: uptime, response times and outages.
class HistorySection extends ConsumerWidget {
  const HistorySection({super.key, required this.host});
  final String host;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final log = (ref.watch(logProvider).value ?? const MonitorLog())[host];
    final now = DateTime.now();
    final timed = [
      for (final c in log.checks)
        if (c.ms != null) c,
    ];
    final outages = log.outages;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(l.historyTitle),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    for (final (label, days) in [
                      (l.uptimeDay, 1),
                      (l.uptimeWeek, 7),
                      (l.uptimeMonth, 30),
                    ])
                      Expanded(
                        child: _Uptime(
                          label,
                          log.uptime(Duration(days: days), now),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                if (timed.length < 3)
                  Text(
                    l.historyWaiting,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  )
                else ...[
                  Text(
                    l.historySpeed,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 130,
                    child: _Speed(
                      timed.length > 96
                          ? timed.sublist(timed.length - 96)
                          : timed,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        SectionLabel(l.outagesTitle),
        Card(
          child: outages.isEmpty
              ? ListTile(
                  leading: Icon(
                    Icons.check_circle_rounded,
                    color: context.status.ok,
                  ),
                  title: Text(l.outagesNone, style: context.text.bodyMedium),
                )
              : Column(
                  children: [for (final o in outages.take(10)) _OutageTile(o)],
                ),
        ),
      ],
    );
  }
}

class _Uptime extends StatelessWidget {
  const _Uptime(this.label, this.share);
  final String label;
  final double? share;

  @override
  Widget build(BuildContext context) {
    final s = share;
    // Never rounded up to a hundred: 99.99 with an outage is not 100.
    final text = s == null
        ? '–'
        : s == 1
        ? '100%'
        : '${((s * 1000).floor() / 10).toStringAsFixed(1)}%';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: mono(
            size: 17,
            weight: FontWeight.w700,
            color: s == null
                ? context.colors.onSurfaceVariant
                : s >= 0.999
                ? context.status.ok
                : s >= 0.98
                ? context.status.warn
                : context.status.bad,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: context.text.bodySmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Speed extends StatelessWidget {
  const _Speed(this.checks);
  final List<Check> checks;

  @override
  Widget build(BuildContext context) {
    final accent = context.colors.primary;
    final start = checks.first.time;
    double x(Check c) => c.time.difference(start).inMinutes.toDouble();
    final most = checks.map((c) => c.ms!).reduce((a, b) => a > b ? a : b);
    final step = switch (most) {
      <= 200 => 100.0,
      <= 500 => 250.0,
      <= 1000 => 500.0,
      _ => ((most / 2000).ceil() * 1000).toDouble(),
    };
    final style = mono(size: 10.5, color: context.colors.onSurfaceVariant);
    return LineChart(
      duration: Duration.zero,
      LineChartData(
        minY: 0,
        maxY: (most / step).ceil() * step,
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => context.colors.surfaceContainerHighest,
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(
                  '${s.y.round()} ms\n'
                  '${DateFormat.Md(Localizations.localeOf(context).toLanguageTag()).add_Hm().format(checks[s.spotIndex].time)}',
                  mono(size: 11, color: context.colors.onSurface),
                ),
            ],
          ),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: step,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: context.colors.outlineVariant, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          bottomTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: step,
              getTitlesWidget: (v, _) => Text('${v.round()}', style: style),
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: [for (final c in checks) FlSpot(x(c), c.ms!.toDouble())],
            color: accent,
            barWidth: 2.2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: accent.withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutageTile extends StatelessWidget {
  const _OutageTile(this.outage);
  final Outage outage;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final until = outage.until;
    return ListTile(
      leading: Icon(Icons.cancel_rounded, color: context.status.bad),
      title: Text(
        DateFormat.MMMd(locale).add_Hm().format(outage.from),
        style: context.text.bodyLarge,
      ),
      subtitle: Text(problemText(l, outage.problem)),
      // Wraps when the words are long or large, rather than push out the rest.
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 110),
        child: Text(
          until == null
              ? l.outageOngoing
              : durationText(l, until.difference(outage.from)),
          style: context.text.bodySmall,
          textAlign: TextAlign.end,
        ),
      ),
    );
  }
}
