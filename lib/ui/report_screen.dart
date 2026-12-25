import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../checks/domain.dart';
import '../checks/report.dart';
import '../checks/scanner.dart';
import '../data/app_data.dart';
import '../export/pdf_report.dart';
import '../l10n/generated/app_localizations.dart';
import '../monitor/notify.dart';
import 'area_screen.dart';
import 'grade.dart';
import 'history.dart';
import 'texts.dart';
import 'theme.dart';
import 'widgets.dart';

/// Checks a site and shows what came of it. A watched one opens with its last
/// report.
class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key, required this.host});
  final String host;

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  Report? _report;
  bool _running = false;
  String? _errorTitle;
  String? _error;
  final _done = <Area>{};

  String get _name => displayDomain(widget.host);

  @override
  void initState() {
    super.initState();
    _report = ref.read(appDataProvider).value?.site(widget.host)?.report;
    if (_report == null) _scan();
  }

  Future<void> _scan() async {
    setState(() {
      _running = true;
      _error = _errorTitle = null;
      _done.clear();
    });
    try {
      final report = await ref
          .read(scannerProvider)
          .scan(
            widget.host,
            onDone: (a) {
              if (mounted) setState(() => _done.add(a));
            },
          );
      if (!mounted) return;
      setState(() => _report = report);
      await ref.read(appDataProvider.notifier).record(report);
    } on OfflineException {
      _fail((l) => (l.offlineTitle, l.offline));
    } on Exception {
      _fail((l) => (null, l.scanFailed));
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  void _fail((String?, String) Function(AppLocalizations l) texts) {
    if (!mounted) return;
    final l = context.l;
    final (title, text) = texts(l);
    if (_report != null) {
      showMessage(context, text, error: true);
    } else {
      setState(() {
        _errorTitle = title;
        _error = text;
      });
    }
  }

  Future<void> _watch() async {
    final notifier = ref.read(appDataProvider.notifier);
    await notifier.watch(_report!);
    if (!mounted) return;
    final on = ref.read(appDataProvider).value!.settings.minutes > 0;
    showMessage(context, on ? context.l.watchAdded : context.l.watchAddedOff);
    if (on && ref.read(systemProvider)) await requestNotificationPermission();
  }

  Future<void> _unwatch() async {
    final l = context.l;
    final ok = await confirm(
      context,
      title: l.unwatchTitle(_name),
      message: l.unwatchMessage,
      action: l.unwatch,
      destructive: true,
    );
    if (ok) await ref.read(appDataProvider.notifier).unwatch(widget.host);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final report = _report;
    final data = ref.watch(appDataProvider).value;
    final watched = data?.site(widget.host) != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(_name),
        actions: [
          if (report != null) ...[
            IconButton(
              tooltip: l.refresh,
              icon: const Icon(Icons.refresh_rounded),
              onPressed: _running ? null : _scan,
            ),
            if (report.reached)
              IconButton(
                tooltip: l.share,
                icon: const Icon(Icons.share_rounded),
                onPressed: () => sharePdf(context, report),
              ),
          ],
          const SizedBox(width: 4),
        ],
        bottom: _running && report != null
            ? const PreferredSize(
                preferredSize: Size.fromHeight(3),
                child: LinearProgressIndicator(minHeight: 3),
              )
            : null,
      ),
      body: report != null
          ? _Result(
              report: report,
              watched: watched,
              minutes: data?.settings.minutes ?? 0,
              onWatch: _watch,
              onUnwatch: _unwatch,
              onRefresh: _scan,
            )
          : _error != null
          ? EmptyState(
              icon: Icons.cloud_off_rounded,
              title: _errorTitle ?? _name,
              message: _error!,
              action: FilledButton(onPressed: _scan, child: Text(l.retry)),
            )
          : _Progress(name: _name, done: _done),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.name, required this.done});
  final String name;
  final Set<Area> done;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 32, 16, 32),
    children: [
      Center(
        child: SizedBox.square(
          dimension: 72,
          child: CircularProgressIndicator(
            strokeWidth: 6,
            strokeCap: StrokeCap.round,
            value: done.isEmpty ? null : done.length / Area.values.length,
          ),
        ),
      ),
      const SizedBox(height: 24),
      Text(
        context.l.scanning(name),
        textAlign: TextAlign.center,
        style: context.text.titleLarge,
      ),
      const SizedBox(height: 6),
      Text(
        context.l.scanningHint,
        textAlign: TextAlign.center,
        style: context.text.bodyMedium?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: 28),
      Card(
        child: Column(
          children: [
            for (final a in Area.values)
              ListTile(
                leading: Icon(areaIcon(a)),
                title: Text(context.l.areaName(a.name)),
                trailing: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: done.contains(a)
                      ? Icon(
                          Icons.check_circle_rounded,
                          key: const ValueKey(true),
                          color: context.status.ok,
                        )
                      : const SizedBox.square(
                          key: ValueKey(false),
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                ),
              ),
          ],
        ),
      ),
    ],
  );
}

class _Result extends StatelessWidget {
  const _Result({
    required this.report,
    required this.watched,
    required this.minutes,
    required this.onWatch,
    required this.onUnwatch,
    required this.onRefresh,
  });

  final Report report;
  final bool watched;

  /// How often watched sites are looked at; 0 when that is off.
  final int minutes;
  final VoidCallback onWatch;
  final VoidCallback onUnwatch;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: report.reached
                      ? _Verdict(report)
                      : _Unreachable(report),
                ),
                const Divider(indent: 20, endIndent: 20),
                if (watched)
                  _Watched(minutes: minutes)
                else
                  _WatchOffer(onWatch: onWatch),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (report.reached)
            Card(
              child: Column(
                children: [
                  for (final (i, a) in Area.values.indexed) ...[
                    if (i > 0) const Divider(indent: 72, endIndent: 16),
                    _AreaTile(report: report, area: a),
                  ],
                ],
              ),
            ),
          if (watched) ...[
            const SizedBox(height: 16),
            HistorySection(host: report.host),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onUnwatch,
              icon: const Icon(Icons.notifications_off_rounded),
              label: Text(l.unwatch),
            ),
          ],
        ],
      ),
    );
  }
}

/// Right under the grade, where everybody looks: that a site can be watched,
/// and what that is good for.
class _WatchOffer extends StatelessWidget {
  const _WatchOffer({required this.onWatch});
  final VoidCallback onWatch;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l.watchHint,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: onWatch,
          icon: const Icon(Icons.notifications_active_rounded),
          label: Text(context.l.watch),
        ),
      ],
    ),
  );
}

class _Watched extends StatelessWidget {
  const _Watched({required this.minutes});
  final int minutes;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final on = minutes > 0;
    final color = on ? context.colors.primary : context.colors.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
      child: Row(
        children: [
          Icon(
            on
                ? Icons.notifications_active_rounded
                : Icons.notifications_paused_rounded,
            size: 20,
            color: color,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              on
                  ? '${l.watched} · ${l.monitorEvery('m$minutes')}'
                  : l.watchedOff,
              style: context.text.bodyMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _Verdict extends StatelessWidget {
  const _Verdict(this.report);
  final Report report;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final score = report.score;
    final muted = context.text.bodyMedium?.copyWith(
      color: context.colors.onSurfaceVariant,
    );
    return Row(
      children: [
        Semantics(
          label: '${score.grade.letter}, ${l.scoreOf(score.total)}',
          excludeSemantics: true,
          child: GradeRing(score),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.verdict(score.grade.name), style: context.text.titleLarge),
              const SizedBox(height: 6),
              Text(
                l.toFix(report.findings.where((f) => f.cost > 0).length),
                style: muted,
              ),
              const SizedBox(height: 2),
              Text(l.checkedAt(agoText(l, report.time)), style: muted),
            ],
          ),
        ),
      ],
    );
  }
}

class _Unreachable extends StatelessWidget {
  const _Unreachable(this.report);
  final Report report;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Row(
      children: [
        const GradeBadge(null, size: 64),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.unreachableTitle, style: context.text.titleLarge),
              const SizedBox(height: 6),
              Text(
                '${failureText(l, report.failure!)}\n'
                '${l.checkedAt(agoText(l, report.time))}',
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AreaTile extends StatelessWidget {
  const _AreaTile({required this.report, required this.area});
  final Report report;
  final Area area;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final score = report.score.areas[area];
    final worst = report.findings
        .where((f) => f.area == area)
        .fold(Level.good, (w, f) => f.level.index > w.index ? f.level : w);
    final color = score == null
        ? context.status.idle
        : levelColor(context, worst == Level.info ? Level.good : worst);
    return ListTile(
      contentPadding: const EdgeInsets.fromLTRB(16, 6, 12, 6),
      leading: TintedIcon(areaIcon(area), color: color, size: 42),
      title: Text(l.areaName(area.name)),
      subtitle: Text(
        areaSummary(l, report, area),
        style: context.text.bodySmall?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (score != null)
            Text(
              '$score',
              style: mono(size: 15, weight: FontWeight.w600, color: color),
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
      onTap: score == null
          ? null
          : () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => AreaScreen(report: report, area: area),
              ),
            ),
    );
  }
}
