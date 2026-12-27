import 'package:campussaathi_client/campussaathi_client.dart';

void check(bool ok, String action) {
  if (!ok) throw StateError(action);
  print('PASS  $action');
}

// Deliberately localhost-only. This creates and closes two sample reports.
Future<void> main() async {
  final first = Client('http://127.0.0.1:8080/');
  final second = Client('http://127.0.0.1:8080/');
  final a = first.campus, b = second.campus;
  final one = 'a' * 32, two = 'b' * 32;
  try {
    check((await a.fetch(one)).places.length == 6, 'Six sample facilities');
    check(
      !await a.report(one, 'W01', 'Leaking tap', 0),
      'Invalid flow rejected',
    );
    check(
      !await a.report(one, 'W01', 'Cleaning needed', 0),
      'Wrong issue type rejected',
    );
    check(await a.report(one, 'W01', 'Leaking tap', .50), 'Open leak at W01');
    check(!await b.report(two, 'W01', 'Leaking tap', .50), 'Duplicate blocked');
    final leak = (await b.fetch(two)).issues.singleWhere(
      (i) => i.fixed == null && i.place == 'W01' && i.kind == 'Leaking tap',
    );
    check(
      leak.high && !leak.participated,
      'Other session sees a high priority leak',
    );
    check(!await a.confirm(one, leak.number), 'Reporter cannot self-confirm');
    check(await b.confirm(two, leak.number), 'Second session confirms');
    check(!await b.confirm(two, leak.number), 'Cannot confirm twice');
    check(
      (await a.fetch(
            one,
          )).issues.singleWhere((i) => i.number == leak.number).votes ==
          1,
      'Count shared across sessions',
    );
    check(await a.resolve(leak.number), 'Issue closed');
    check(!await b.confirm('c' * 32, leak.number), 'Cannot vote after closure');
    check(!await b.resolve(leak.number), 'Cannot overwrite closure time');
    final results = await Future.wait([
      a.report(one, 'W01', 'Leaking tap', .4),
      b.report(two, 'W01', 'Leaking tap', .6),
    ]);
    check(
      results.where((r) => r).length == 1,
      'Reopening allowed, concurrent duplicate blocked',
    );
    final next = (await a.fetch(one)).issues.singleWhere(
      (i) => i.fixed == null && i.place == 'W01' && i.kind == 'Leaking tap',
    );
    check(await a.resolve(next.number), 'Close second sample');
  } finally {
    first.close();
    second.close();
  }
}
