// ignore_for_file: deprecated_member_use
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:campussaathi_client/campussaathi_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'design.dart';
import 'facilities.dart';
import 'pulse.dart';
import 'report.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Serverpod serves the API address for the current deployment.
  final uri = Uri.parse(await getServerUrl());
  final client = Client(
    uri.replace(path: '/').toString(),
    connectionTimeout: const Duration(seconds: 12),
  )..connectivityMonitor = FlutterConnectivityMonitor();
  runApp(CampusApp(client));
}

class CampusApp extends StatelessWidget {
  final Client client;
  const CampusApp(this.client, {super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CampusSaathi',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(
        seedColor: green,
      ).copyWith(primary: green, onSurface: ink, surface: Colors.white),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      dividerColor: line,
    ),
    home: Home(client.campus),
  );
}

String sessionId() {
  final rng = Random.secure();
  return List.generate(
    16,
    (_) => rng.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
}

class Home extends StatefulWidget {
  final EndpointCampus api;
  const Home(this.api, {super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final visitor = sessionId();
  final scroll = ScrollController();
  Overview? data;
  int tab = 0, request = 0;
  bool offline = false, saving = false, reading = false;
  late final Timer timer;
  @override
  void initState() {
    super.initState();
    refresh();
    timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!saving &&
          !reading &&
          WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused)
        refresh();
    });
  }

  @override
  void dispose() {
    timer.cancel();
    scroll.dispose();
    super.dispose();
  }

  Future<void> refresh() async {
    // An earlier poll should never overwrite a more recent action.
    final id = ++request;
    reading = true;
    try {
      final board = await widget.api.fetch(visitor);
      if (mounted && id == request)
        setState(() {
          data = board;
          offline = false;
        });
    } catch (_) {
      if (mounted && id == request) setState(() => offline = true);
    } finally {
      if (id == request) reading = false;
    }
  }

  void switchTab(int index) {
    setState(() => tab = index);
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  Future<void> save(
    Future<bool> Function() send,
    String success,
    String conflict, {
    bool toPulse = false,
  }) async {
    if (saving) return;
    setState(() => saving = true);
    String message;
    try {
      final ok = await send();
      message = ok ? success : conflict;
      if (mounted && toPulse) switchTab(0);
    } catch (_) {
      message = 'Could not verify the change. Check the board before retrying.';
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
      );
    await refresh();
    if (mounted) setState(() => saving = false);
  }

  Future<void> report(String initial) async {
    final result = await showDialog<Report>(
      context: context,
      builder: (_) => ReportDialog(data!, initial),
    );
    if (!mounted || result == null) return;
    if (result.kind.isEmpty) {
      switchTab(0);
      return;
    }
    await save(
      () => widget.api.report(visitor, result.code, result.kind, result.rate),
      'Report added to Pulse.',
      'Check Pulse for an existing report.',
      toPulse: true,
    );
  }

  void takeAction(IssueView issue) {
    if (tab == 2) {
      save(
        () => widget.api.resolve(issue.number),
        'Marked fixed in the demo.',
        'This issue is already closed.',
      );
    } else {
      save(
        () => widget.api.confirm(visitor, issue.number),
        'Confirmation added.',
        'Already counted or closed.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 570;
    final board = data;
    final enabled = !offline && !saving;
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 940),
            child: ListView(
              controller: scroll,
              padding: EdgeInsets.fromLTRB(
                compact ? 14 : 28,
                compact ? 14 : 30,
                compact ? 14 : 28,
                48,
              ),
              children: [
                const CampusBanner(),
                gap,
                panel(
                  Row(
                    children: [
                      for (final (n, label, icon) in [
                        (0, 'Pulse', Icons.monitor_heart_outlined),
                        (1, 'Facilities', Icons.place_outlined),
                        (2, 'Demo desk', Icons.build_outlined),
                      ])
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                              backgroundColor: tab == n ? mint : Colors.white,
                              foregroundColor: tab == n ? green : muted,
                            ),
                            onPressed: () => switchTab(n),
                            child: Wrap(
                              spacing: 7,
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (!compact) Icon(icon, size: 19),
                                Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: compact ? 13 : 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  pad: 4,
                ),
                gap,
                Row(
                  children: [
                    const Icon(Icons.info_outline, size: 16, color: muted),
                    const SizedBox(width: 7),
                    const Expanded(
                      child: Text(
                        'Fictional locations · Shared demo · No official alerts',
                        style: sub,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh board',
                      onPressed: refresh,
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: green,
                        size: 21,
                      ),
                    ),
                  ],
                ),
                gap,
                if (offline) ...[
                  panel(
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      children: [
                        Text(
                          board == null
                              ? 'Could not reach Serverpod.'
                              : 'Connection lost. Showing the last update.',
                        ),
                        TextButton(
                          onPressed: refresh,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                    color: pale,
                    pad: 12,
                  ),
                  gap,
                ],
                if (board == null && !offline) const LinearProgressIndicator(),
                if (board != null)
                  if (tab == 1)
                    Facilities(board, enabled ? report : null)
                  else
                    Pulse(
                      board,
                      desk: tab == 2,
                      onReport: enabled
                          ? () => report(board.places.first.code)
                          : null,
                      onAction: enabled ? takeAction : null,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
