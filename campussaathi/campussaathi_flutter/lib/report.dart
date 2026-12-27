// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:campussaathi_client/campussaathi_client.dart';
import 'design.dart';

typedef Report = ({String code, String kind, double rate});

class ReportDialog extends StatefulWidget {
  final Overview board;
  final String initial;
  const ReportDialog(this.board, this.initial, {super.key});
  @override
  State<ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<ReportDialog> {
  late String code = widget.initial;
  Place get place => widget.board.places.firstWhere((p) => p.code == code);
  late String kind = place.problems.first;
  String rate = '0.50';

  @override
  Widget build(BuildContext context) {
    final leak = kind == 'Leaking tap';
    final flow = double.tryParse(rate.trim()) ?? 0;
    final valid = !leak || (flow.isFinite && flow >= .01 && flow <= 30);
    final duplicate = widget.board.issues
        .where((t) => t.fixed == null && t.place == code && t.kind == kind)
        .firstOrNull;
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 22),
      scrollable: true,
      backgroundColor: Colors.white,
      title: const Text('Report a problem', style: title),
      content: SizedBox(
        width: 430,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Shared demo only. No messages go to staff.',
              style: sub,
            ),
            gap,
            choice(
              'Facility',
              widget.board.places.map((p) => p.code).toList(),
              code,
              (c) => setState(() {
                code = c;
                if (!place.problems.contains(kind)) kind = place.problems.first;
              }),
              display: (c) {
                final p = widget.board.places.firstWhere((p) => p.code == c);
                return '${p.code} · ${p.building} · ${p.facility}';
              },
            ),
            small,
            Text('${place.floor} · ${place.direction}', style: sub),
            gap,
            choice(
              'Problem',
              place.problems,
              kind,
              (v) => setState(() => kind = v),
            ),
            gap,
            if (duplicate != null)
              panel(
                Text(
                  'Already on Pulse as #${duplicate.number}. ${duplicate.participated ? "You already participated." : "Confirm it there if you saw it too."}',
                ),
                color: mint,
                pad: 12,
              )
            else if (leak) ...[
              TextFormField(
                initialValue: rate,
                onChanged: (s) => setState(() => rate = s),
                decoration: InputDecoration(
                  labelText: 'Estimated flow (L/min)',
                  errorText: valid ? null : 'Enter 0.01 to 30 L/min',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              if (valid) ...[
                small,
                Text(
                  'At this rate, a continuous leak would lose ${(flow * 60).toStringAsFixed(1)} litres per hour.',
                  style: sub,
                ),
              ],
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        if (duplicate == null)
          FilledButton(
            onPressed: valid
                ? () => Navigator.pop<Report>(context, (
                    code: code,
                    kind: kind,
                    rate: leak ? flow : 0.0,
                  ))
                : null,
            child: const Text('Submit report'),
          )
        else
          FilledButton(
            onPressed: () => Navigator.pop<Report>(context, (
              code: code,
              kind: '',
              rate: 0.0,
            )),
            child: const Text('View Pulse'),
          ),
      ],
    );
  }
}
