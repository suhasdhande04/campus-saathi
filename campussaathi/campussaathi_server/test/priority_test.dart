import 'package:campussaathi_server/src/endpoints/campus_endpoint.dart';
import 'package:test/test.dart';

void main() {
  test('Leaks and outages are high priority immediately', () {
    for (final fault in [
      'Leaking tap',
      'No drinking water',
      'No water supply',
    ]) {
      expect(highPriority(fault, 0, Duration.zero), isTrue);
    }
  });
  test('Other issues wait for three confirmations or an hour', () {
    expect(
      highPriority('Cleaning needed', 2, const Duration(minutes: 59)),
      isFalse,
    );
    expect(highPriority('Cleaning needed', 3, Duration.zero), isTrue);
    expect(
      highPriority('Cleaning needed', 0, const Duration(minutes: 60)),
      isTrue,
    );
  });
}
