import '../../models/value_objects.dart';

/// The static journal "hand" font registry (C17) — ~6 Google-Docs-matchable
/// faces, all bundled offline (no runtime google_fonts). Each carries a [sizeAdj]
/// that balances its optical size against the chosen point size. `family` is the
/// Flutter fontFamily (registered in pubspec).
enum JournalFontKind { serif, hand, script, sans }

class JournalFont {
  final String id;
  final String label;
  final String family;
  final JournalFontKind kind;
  final double sizeAdj;
  const JournalFont(this.id, this.label, this.family, this.kind, this.sizeAdj);

  /// Hand + script faces get the cursive treatment (used for titles/dates too).
  bool get isHand => kind == JournalFontKind.hand || kind == JournalFontKind.script;
}

const journalFonts = <JournalFont>[
  JournalFont('garamond', 'Garamond', 'EB Garamond', JournalFontKind.serif, 1.0),
  JournalFont('kalam', 'Kalam', 'Kalam', JournalFontKind.hand, 1.0),
  JournalFont('patrick', 'Patrick Hand', 'Patrick Hand', JournalFontKind.hand, 1.08),
  JournalFont('caveat', 'Caveat', 'Caveat', JournalFontKind.hand, 1.28),
  JournalFont('dancing', 'Dancing Script', 'Dancing Script', JournalFontKind.script, 1.18),
  JournalFont('nunito', 'Nunito', 'Nunito', JournalFontKind.sans, 0.95),
];

/// App default hand (C17): Garamond / 17.
const defaultHand = WritingStyle(font: 'garamond', size: 17);

JournalFont journalFontById(String? id) =>
    journalFonts.firstWhere((f) => f.id == id, orElse: () => journalFonts.first);

/// Effective reading hand (C17): entry override → author's writing_style → app
/// default. A null override inherits, so updating a character's hand live
/// restyles all their non-overridden entries.
WritingStyle effectiveHand(WritingStyle? entryOverride, WritingStyle? authorStyle) =>
    entryOverride ?? authorStyle ?? defaultHand;

/// Whether two hands are the same font + size (used to decide inherit-vs-override
/// on save so C17's live-restyle keeps working).
bool sameHand(WritingStyle a, WritingStyle b) => a.font == b.font && a.size == b.size;
