import 'package:flutter_riverpod/flutter_riverpod.dart';

extension AsyncValueX<T> on AsyncValue<T> {
  /// The data if available, else null (never throws) — for "value or fallback"
  /// reads. Uses `.value` so a refresh (AsyncLoading/AsyncError carrying the
  /// previous value, e.g. every settings-cache invalidation) keeps returning the
  /// last data instead of flashing screens to their empty/fallback state.
  T? get dataOrNull => value;
}
