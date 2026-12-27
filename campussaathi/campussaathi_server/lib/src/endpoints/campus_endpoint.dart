import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../places.dart';

bool highPriority(String kind, int votes, Duration age) =>
    const {leak, 'No water supply', 'No drinking water'}.contains(kind) ||
    votes >= 3 ||
    age.inMinutes >= 60;

// An opaque, per-session ID lets us block accidental repeat clicks in the demo.
// It is not a login or a verified student identity.
bool _visitorOk(String visitor) => RegExp(r'^[a-f0-9]{32}$').hasMatch(visitor);

class CampusEndpoint extends Endpoint {
  Future<Overview> fetch(Session session, String visitor) async {
    final tickets = await Ticket.db.find(
      session,
      orderBy: (t) => t.id,
    );
    final confirmations = await Confirmation.db.find(session);
    final counts = <int, int>{};
    final seen = <int>{};
    for (final c in confirmations) {
      counts[c.ticketId] = (counts[c.ticketId] ?? 0) + 1;
      if (c.visitor == visitor) seen.add(c.ticketId);
    }
    final now = DateTime.now().toUtc();
    final issues = tickets.map((t) {
      final n = t.id!;
      final votes = counts[n] ?? 0;
      return IssueView(
        number: n,
        place: t.place,
        kind: t.kind,
        flow: t.flow,
        opened: t.opened,
        fixed: t.fixed,
        votes: votes,
        participated: t.creator == visitor || seen.contains(n),
        high: highPriority(
          t.kind,
          votes,
          (t.fixed ?? now).difference(t.opened),
        ),
      );
    }).toList();
    return Overview(places: places, issues: issues, serverTime: now);
  }

  Future<bool> report(
    Session session,
    String visitor,
    String code,
    String kind,
    double flow,
  ) async {
    if (!_visitorOk(visitor) ||
        !places.any((p) => p.code == code && p.problems.contains(kind)))
      return false;
    if (kind == leak && (!flow.isFinite || flow < .01 || flow > 30))
      return false;
    // A unique database index also handles two simultaneous reports.
    final created = await Ticket.db.insert(session, [
      Ticket(
        place: code,
        kind: kind,
        flow: kind == leak ? flow : 0,
        opened: DateTime.now().toUtc(),
        creator: visitor,
        openKey: '$code|$kind',
      ),
    ], ignoreConflicts: true);
    return created.isNotEmpty;
  }

  Future<bool> confirm(Session session, String visitor, int number) async {
    if (!_visitorOk(visitor)) return false;
    return session.db.transaction((tx) async {
      final ticket = await Ticket.db.findById(
        session,
        number,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (ticket == null || ticket.fixed != null || ticket.creator == visitor)
        return false;
      final added = await Confirmation.db.insert(
        session,
        [Confirmation(ticketId: number, visitor: visitor)],
        transaction: tx,
        ignoreConflicts: true,
      );
      return added.isNotEmpty;
    });
  }

  // Public simulator. A real rollout would require a staff role here.
  Future<bool> resolve(Session session, int number) async {
    return session.db.transaction((tx) async {
      final ticket = await Ticket.db.findById(
        session,
        number,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (ticket == null || ticket.fixed != null) return false;
      ticket.fixed = DateTime.now().toUtc();
      ticket.openKey = null; // This fault can be reported again in the future.
      await Ticket.db.updateRow(session, ticket, transaction: tx);
      return true;
    });
  }
}
