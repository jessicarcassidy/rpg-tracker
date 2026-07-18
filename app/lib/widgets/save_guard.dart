import 'package:flutter/widgets.dart';

/// Re-entrancy guard for editor save/delete handlers. Every edit screen wires
/// `_save` to BOTH the header Save and the bottom Create/Save button, and a
/// double-tap used to run it twice — inserting duplicate rows (fresh UUID per
/// call) and popping two routes. Wrap the handler: `onPressed: () => guardSave(_save)`.
mixin SaveGuard<T extends StatefulWidget> on State<T> {
  bool _saveInFlight = false;

  Future<void> guardSave(Future<void> Function() body) async {
    if (_saveInFlight) return;
    _saveInFlight = true;
    try {
      await body();
    } finally {
      _saveInFlight = false;
    }
  }
}
