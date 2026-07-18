import 'package:drift/drift.dart';

import 'local/database.dart';

/// Thrown when a write would violate a structural invariant that reads can't
/// recover from. There are no DB-enforced foreign keys (C3); ordinary dangling
/// refs are deliberately NOT policed here — deleting a referent *preserves* the
/// reference, which renders "(missing …)" and stays user-removable. Reads stay
/// defensive. So this layer guards only the two things preservation can't:
///   1. resurrecting an orphan child whose parent was cascade-deleted mid-edit;
///   2. a location parent cycle (an unreachable subtree, not a visible "missing").
class ReferenceError implements Exception {
  ReferenceError(this.message);
  final String message;
  @override
  String toString() => 'ReferenceError: $message';
}

/// Write-path invariants (C3). Earlier revisions validated every live-picked ref
/// (class, rarity, item type, material, book, …); that was removed because the
/// validator can't distinguish a ref the user just picked from one preserved on
/// the row since a referent was deleted — so it rejected saves of entities that
/// legitimately carry a "(missing)" ref, contradicting C3. Pickers only ever
/// offer live rows, so a genuinely-dangling picked ref is near-impossible in a
/// single-user local app; when it does happen, C3 preservation handles it. Only
/// the two non-recoverable cases below remain.
class ReferenceValidator {
  ReferenceValidator(this._db);

  final AppDatabase _db;

  Future<bool> _exists(TableInfo table, String id) async {
    final rows = await (_db.select(table)..where((_) => table.columnsByName['id']!.equals(id))).get();
    return rows.isNotEmpty;
  }

  /// A journal entry must have a live parent journal. The journal can be
  /// cascade-deleted (deleteJournalCascade) while this entry's editor sits open;
  /// saving would otherwise INSERT-OR-REPLACE the entry back into existence as an
  /// invisible orphan (it belongs to no journal, so no screen lists it). This is
  /// a resurrection guard, not ref policing — the journal id is structural, not
  /// a value the user picked.
  Future<void> validateJournalEntryParent(String journalId) async {
    if (!await _exists(_db.journals, journalId)) {
      throw ReferenceError('this journal was deleted — the entry can\'t be saved');
    }
  }

  /// A location's parent chain must stay acyclic (C13). The parent picker already
  /// excludes the location's own descendants, but the invariant lives here too so
  /// no path can bury a whole subtree behind a cycle. A parent that no longer
  /// resolves is treated as top-level (mirrors the read-path orphan promotion),
  /// NOT rejected — an orphaned location must stay editable.
  Future<void> validateLocationAcyclic({String? parentId, String? selfId}) async {
    if (parentId == null || selfId == null) return; // new/root location: no chain yet
    final rows = await _db.select(_db.locations).get();
    final parentOf = {for (final l in rows) l.id: l.parentId};
    String? cur = parentId;
    final seen = <String>{};
    while (cur != null && seen.add(cur)) {
      if (cur == selfId) throw ReferenceError('that parent is inside this location — pick another');
      cur = parentOf[cur];
    }
  }
}
