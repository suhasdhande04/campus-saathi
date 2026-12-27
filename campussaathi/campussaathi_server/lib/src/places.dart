import 'generated/protocol.dart';

// Sample locations only. No campus floor plans or personal records.
const leak = 'Leaking tap';
const water = [leak, 'No drinking water', 'Damaged dispenser'];
const wash = [leak, 'No water supply', 'Cleaning needed'];

Place _place(String code, String building, String floor, String directions) {
  final filter = code.startsWith('W');
  return Place(
    code: code,
    facility: filter ? 'Water filter' : 'Washroom',
    building: building,
    floor: floor,
    direction: directions,
    problems: filter ? water : wash,
  );
}

final places = [
  _place(
    'W01',
    'Lecture Hall A',
    'Ground floor',
    'Enter through the main doors and turn left at the noticeboard.',
  ),
  _place(
    'W02',
    'Library',
    'First floor',
    'Look opposite the lift beside the reading room.',
  ),
  _place(
    'W03',
    'Student Centre',
    'Ground floor',
    'Follow the covered walkway to the canteen entrance.',
  ),
  _place(
    'R01',
    'Lecture Hall A',
    'First floor',
    'Turn right at the stairs and follow the corridor to the end.',
  ),
  _place(
    'R02',
    'Library',
    'Ground floor',
    'Walk past the issue desk and take the first left.',
  ),
  _place(
    'R03',
    'Sports Hall',
    'Ground floor',
    'Go through the lobby towards the changing rooms.',
  ),
];
