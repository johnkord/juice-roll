/// Static table data for Immersion generator.
/// Extracted from immersion.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/immersion.i18n.json.
///
/// Reference: immersion.md tables
library;

import '../i18n/strings.g.dart';

/// Sense column of the Immersion table: the first d10 picks the column
/// of details.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum Sense {
  see,
  hear,
  smell,
  feel;

  /// Sense for a d10 (or d6) roll: 1-3 see, 4-6 hear, 7-8 smell, 9-0 feel.
  static Sense fromRoll(int roll) => switch (roll) {
        1 || 2 || 3 => see,
        4 || 5 || 6 => hear,
        7 || 8 => smell,
        _ => feel,
      };

  String label(Translations t) => switch (this) {
        see => t.immersion.senses.see,
        hear => t.immersion.senses.hear,
        smell => t.immersion.senses.smell,
        feel => t.immersion.senses.feel,
      };

  /// Detail table for this sense, d10 rows 1-10.
  List<String> details(Translations t) => switch (this) {
        see => t.immersion.details.see,
        hear => t.immersion.details.hear,
        smell => t.immersion.details.smell,
        feel => t.immersion.details.feel,
      };

  /// Reads a value saved by name, or by English label in sessions saved
  /// before senses were stored by name.
  static Sense? parse({String? name, String? legacyLabel}) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    if (legacyLabel != null) {
      final en = AppLocale.en.translations;
      for (final value in values) {
        if (value.label(en) == legacyLabel) return value;
      }
    }
    return null;
  }
}
