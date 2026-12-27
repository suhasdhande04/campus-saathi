// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:campussaathi_client/campussaathi_client.dart';
import 'design.dart';

class Pulse extends StatelessWidget {
  final Overview board;
  final bool desk;
  final VoidCallback? onReport;
  final ValueChanged<IssueView>? onAction;
  const Pulse(
    this.board, {
    super.key,
    required this.desk,
    required this.onReport,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final active = board.issues.where((i) => i.fixed == null).toList()
      ..sort((a, b) {
        if (a.high != b.high) return a.high ? -1 : 1;
        if (a.votes != b.votes) return b.votes.compareTo(a.votes);
        return a.opened.compareTo(b.opened);
      });
    final done = board.issues.reversed.where((i) => i.fixed != null);
    final compact = MediaQuery.sizeOf(context).width < 550;
    final heading = Text(
      desk ? 'Maintenance simulator' : 'Campus Pulse',
      style: title,
    );
    final report = FilledButton.icon(
      onPressed: onReport,
      icon: const Icon(Icons.add_rounded),
      label: const Text('Report a problem'),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (desk) ...[
          heading,
          gap,
          panel(
            const Text(
              'Anyone can close sample reports here. No official maintenance request is sent.',
            ),
            color: pale,
            pad: 14,
          ),
        ] else if (compact) ...[
          heading,
          gap,
          report,
        ] else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [heading, report],
          ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _counter(
              'Open issues',
              active.length,
              green,
              Icons.inbox_outlined,
              compact,
            ),
            const SizedBox(width: 8),
            _counter(
              'High priority',
              active.where((i) => i.high).length,
              amber,
              Icons.bolt_outlined,
              compact,
            ),
            const SizedBox(width: 8),
            _counter(
              'Resolved',
              done.length,
              const Color(0xff305d96),
              Icons.check_circle_outline,
              compact,
            ),
          ],
        ),
        const SizedBox(height: 18),
        if (active.isEmpty)
          panel(
            Column(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: mint,
                  child: Icon(Icons.done_all_rounded, color: green),
                ),
                gap,
                Text('No open issues', style: title.copyWith(fontSize: 18)),
                small,
                Text(
                  desk
                      ? 'New reports will appear here.'
                      : 'Spot a problem? Report it here for others to confirm.',
                  textAlign: TextAlign.center,
                  style: sub,
                ),
              ],
            ),
            pad: 24,
          ),
        for (final i in active) ...[_card(i), gap],
        if (done.isNotEmpty)
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('Resolved issues (${done.length})'),
            children: [
              for (final i in done) ...[_card(i), gap],
            ],
          ),
        if (!desk)
          const ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('How is priority decided?'),
            childrenPadding: EdgeInsets.only(bottom: 16),
            children: [
              Text(
                'Leaks and water outages have high priority immediately. Other reports move up after three additional confirmations or one hour. Each session can confirm once. A new session can vote again, so counts are estimates of participation.',
                style: sub,
              ),
            ],
          ),
      ],
    );
  }

  Widget _counter(
    String text,
    int count,
    Color tone,
    IconData icon,
    bool compact,
  ) => Expanded(
    child: panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('$count', style: title.copyWith(fontSize: 26, color: tone)),
              const Spacer(),
              if (!compact) Icon(icon, color: tone),
            ],
          ),
          small,
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(text, style: sub.copyWith(fontWeight: FontWeight.w500)),
          ),
        ],
      ),
      pad: compact ? 10 : 17,
    ),
  );

  Widget _card(IssueView i) {
    final closed = i.fixed != null;
    final duration = (i.fixed ?? board.serverTime).difference(i.opened);
    final minutes = duration.inMilliseconds / 60000;
    final place = board.places.firstWhere((p) => p.code == i.place);
    final time = closed
        ? 'Closed after ${minutes.toStringAsFixed(1)} min'
        : duration.inMinutes < 1
        ? 'Just reported'
        : 'Open for ${duration.inMinutes} min';
    return panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            runSpacing: 6,
            spacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              tag(
                closed
                    ? 'Resolved'
                    : i.high
                    ? 'High priority'
                    : 'Normal priority',
                warn: !closed && i.high,
              ),
              Text('#${i.number}  ·  $time', style: sub),
            ],
          ),
          gap,
          Text(i.kind, style: title.copyWith(fontSize: 20)),
          small,
          Text(
            '${place.building} · ${place.floor} · ${place.facility} ${place.code}',
          ),
          if (i.flow > 0) ...[
            gap,
            panel(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${(minutes * i.flow).toStringAsFixed(2)} L',
                    style: title.copyWith(color: green, fontSize: 24),
                  ),
                  Text(
                    closed
                        ? 'Estimated loss before closure'
                        : 'Estimated loss since report',
                    style: const TextStyle(
                      color: ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  small,
                  Text(
                    'Assumes continuous flow at ${i.flow.toStringAsFixed(2)} L/min · ${(60 * i.flow).toStringAsFixed(1)} L/hour',
                    style: sub,
                  ),
                ],
              ),
              color: mint,
              pad: 14,
            ),
          ],
          gap,
          Text(
            '1 report · ${i.votes} additional confirmation${i.votes == 1 ? "" : "s"}',
            style: sub,
          ),
          if (!closed) ...[
            small,
            if (!desk && i.participated)
              const Text(
                'You reported or confirmed this issue.',
                style: TextStyle(color: green, fontWeight: FontWeight.w500),
              )
            else
              OutlinedButton.icon(
                icon: Icon(
                  desk ? Icons.check_circle_outline : Icons.thumb_up_outlined,
                  size: 18,
                ),
                label: Text(desk ? 'Mark fixed in demo' : 'I see this too'),
                onPressed: onAction == null ? null : () => onAction!(i),
              ),
          ],
        ],
      ),
    );
  }
}
