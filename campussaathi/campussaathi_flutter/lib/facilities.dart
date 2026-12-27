// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:campussaathi_client/campussaathi_client.dart';
import 'design.dart';

class Facilities extends StatefulWidget {
  final Overview board;
  final ValueChanged<String>? onReport;
  const Facilities(this.board, this.onReport, {super.key});
  @override
  State<Facilities> createState() => _FacilitiesState();
}

class _FacilitiesState extends State<Facilities> {
  String need = 'Water filter';
  String building = 'All buildings';

  @override
  Widget build(BuildContext context) {
    final places = widget.board.places;
    final buildings = places.map((p) => p.building).toSet().toList()..sort();
    final same = places.where((p) => p.facility == need);
    final matches = same.where(
      (p) => building == 'All buildings' || p.building == building,
    );
    final alerts = widget.board.issues
        .where((i) => i.fixed == null)
        .map((i) => i.place)
        .toSet();
    final other = same
        .where((p) => !alerts.contains(p.code))
        .map((p) => p.building)
        .join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Find a facility', style: title),
        gap,
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final item in ['Water filter', 'Washroom'])
              ChoiceChip(
                label: Text(item),
                selected: need == item,
                showCheckmark: false,
                selectedColor: mint,
                avatar: Icon(
                  item == 'Water filter'
                      ? Icons.water_drop_outlined
                      : Icons.wc_outlined,
                  size: 18,
                  color: green,
                ),
                onSelected: (_) => setState(() => need = item),
              ),
          ],
        ),
        gap,
        choice(
          'Building',
          ['All buildings', ...buildings],
          building,
          (v) => setState(() => building = v),
        ),
        gap,
        if (matches.isEmpty)
          panel(
            Column(
              children: [
                const Text('No matching facility in this building.'),
                TextButton(
                  onPressed: () => setState(() => building = 'All buildings'),
                  child: const Text('Show all buildings'),
                ),
              ],
            ),
          ),
        for (final p in matches) ...[
          panel(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        p.building,
                        style: title.copyWith(fontSize: 19),
                      ),
                    ),
                    tag(p.code),
                  ],
                ),
                small,
                Text('${p.facility} · ${p.floor}', style: sub),
                gap,
                Text(p.direction),
                gap,
                if (alerts.contains(p.code)) ...[
                  tag('Issue reported', warn: true),
                  small,
                  Text(
                    other.isEmpty
                        ? 'All sample locations have open reports.'
                        : 'Other locations without open reports · $other',
                    style: sub,
                  ),
                ] else
                  const Text(
                    'No open reports · Availability unverified',
                    style: sub,
                  ),
                gap,
                OutlinedButton.icon(
                  onPressed: widget.onReport == null
                      ? null
                      : () => widget.onReport!(p.code),
                  icon: const Icon(Icons.outlined_flag, size: 18),
                  label: const Text('Report a problem'),
                ),
              ],
            ),
          ),
          gap,
        ],
      ],
    );
  }
}
