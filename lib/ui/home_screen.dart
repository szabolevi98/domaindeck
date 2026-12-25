import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../checks/domain.dart';
import '../checks/scanner.dart';
import '../data/app_data.dart';
import '../data/models.dart';
import '../monitor/home_widget.dart';
import '../monitor/log.dart';
import 'grade.dart';
import 'report_screen.dart';
import 'settings_screen.dart';
import 'texts.dart';
import 'theme.dart';
import 'widgets.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  final _input = TextEditingController();
  String? _error;

  static const _examples = ['wikipedia.org', 'github.com', 'neverssl.com'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _input.dispose();
    super.dispose();
  }

  /// The background may have looked at the sites in the meantime.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) ref.invalidate(logProvider);
  }

  void _check(String text) {
    final host = parseDomain(text);
    if (host == null) {
      setState(() => _error = context.l.homeInvalid);
      return;
    }
    setState(() => _error = null);
    FocusScope.of(context).unfocus();
    _input.clear();
    _open(host);
  }

  void _open(String host) => Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => ReportScreen(host: host)),
  );

  Future<void> _refresh() async {
    try {
      await ref.read(appDataProvider.notifier).refreshAll();
    } on OfflineException {
      if (mounted) showMessage(context, context.l.offline, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final data = ref.watch(appDataProvider).value;
    final log = ref.watch(logProvider).value ?? const MonitorLog();
    final sites = data?.sites ?? const <Site>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle, style: context.text.headlineMedium),
        toolbarHeight: 72,
        actions: [
          IconButton(
            tooltip: l.settingsTitle,
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        notificationPredicate: (n) => sites.isNotEmpty && n.depth == 0,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
          children: [
            TextField(
              controller: _input,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.search,
              autocorrect: false,
              enableSuggestions: false,
              inputFormatters: [LengthLimitingTextInputFormatter(2000)],
              onSubmitted: _check,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
              decoration: InputDecoration(
                hintText: l.homeHint,
                errorText: _error,
                prefixIcon: const Icon(Icons.language_rounded),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(5),
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => _check(_input.text),
                    child: Text(l.homeCheck),
                  ),
                ),
              ),
            ),
            if (data != null && sites.isEmpty) ...[
              const SizedBox(height: 28),
              EmptyState(
                icon: Icons.monitor_heart_rounded,
                title: l.homeEmptyTitle,
                message: l.homeEmpty,
              ),
              Center(
                child: Text(
                  l.homeTry,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final e in _examples)
                    ActionChip(label: Text(e), onPressed: () => _open(e)),
                ],
              ),
            ],
            if (sites.isNotEmpty) ...[
              SectionLabel(l.homeWatched),
              for (final s in sites)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _SiteCard(
                    site: s,
                    status: SiteStatus.of(s, log[s.host]),
                    onTap: () => _open(s.host),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SiteCard extends StatelessWidget {
  const _SiteCard({
    required this.site,
    required this.status,
    required this.onTap,
  });

  final Site site;
  final SiteStatus status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final ago = agoText(l, status.time);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              GradeBadge(site.report.reached ? site.report.score.grade : null),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayDomain(site.host),
                      style: context.text.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      status.up ? ago : problemText(l, status.problem!),
                      style: context.text.bodySmall?.copyWith(
                        color: status.up
                            ? context.colors.onSurfaceVariant
                            : context.status.bad,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 150),
                child: StatusPill(
                  label: status.up
                      ? l.milliseconds(status.ms ?? 0)
                      : l.statusDown,
                  color: status.up ? context.status.ok : context.status.bad,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
