/// Static table data for Wilderness Generator.
/// Extracted from wilderness.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/wilderness.i18n.json.
/// This file keeps only the numbers and flags that drive the rolls.
///
/// Reference: wilderness-table.md
/// Formula: 2dF Env → 1dF Type; W: 1d6@E+T; M: 1d6+E
library;

import '../i18n/strings.g.dart';

/// Rows in the environment and type columns.
const int wildernessRowCount = 10;

/// Type column: weather modifier and weather skew symbol, rows 1-10.
/// The skew of row N is used for environment N.
const List<({int modifier, String skew})> wildernessTypes = [
  (modifier: 0, skew: '-'), // 1 Snowy
  (modifier: 2, skew: '-'), // 2 Rocky
  (modifier: 3, skew: '0'), // 3 Expansive
  (modifier: 2, skew: '-'), // 4 Windy
  (modifier: 4, skew: '0'), // 5 Scrub
  (modifier: 3, skew: '0'), // 6 Tropical
  (modifier: 1, skew: '+'), // 7 Dark
  (modifier: 3, skew: '+'), // 8 Exotic
  (modifier: 4, skew: '0'), // 9 Sandy
  (modifier: 4, skew: '+'), // 10 Arid
];

/// Monster level formulas (modifier + advantage type) by environment row.
const List<({int modifier, String advantage})> wildernessMonsterFormulas = [
  (modifier: 0, advantage: '-'), // 1: Arctic +0@-
  (modifier: 0, advantage: '0'), // 2: Mountains +0@0
  (modifier: 1, advantage: '-'), // 3: Cavern +1@-
  (modifier: 1, advantage: '0'), // 4: Hills +1@0
  (modifier: 3, advantage: '-'), // 5: Grassland +3@-
  (modifier: 2, advantage: '0'), // 6: Forest +2@0
  (modifier: 3, advantage: '+'), // 7: Swamp +3@+
  (modifier: 3, advantage: '0'), // 8: Water +3@0
  (modifier: 4, advantage: '-'), // 9: Coast +4@-
  (modifier: 4, advantage: '+'), // 10: Desert +4@+
];

/// Wilderness encounter table (d10), in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum WildernessEncounter {
  naturalHazard(isItalic: true, requiresFollowUp: true),
  monster(isItalic: true, requiresFollowUp: true),
  weather(isItalic: true, requiresFollowUp: true),
  challenge(isItalic: true, requiresFollowUp: true),
  dungeon(isItalic: true, requiresFollowUp: true),
  riverRoad(isItalic: false),
  feature(isItalic: true, requiresFollowUp: true),
  // Only "Settlement" is italic in the reference table, see settlementCampRich.
  settlementCamp(isItalic: true),
  advancePlot(isItalic: false),
  destinationLost(isItalic: false);

  const WildernessEncounter({
    required this.isItalic,
    this.requiresFollowUp = false,
  });

  /// Italicized in the reference table: these need another roll.
  final bool isItalic;
  final bool requiresFollowUp;

  /// Encounter for a d10 (or d6 when lost) roll.
  static WildernessEncounter fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final e = t.wilderness.encounters;
    return switch (this) {
      naturalHazard => e.naturalHazard,
      monster => e.monster,
      weather => e.weather,
      challenge => e.challenge,
      dungeon => e.dungeon,
      riverRoad => e.riverRoad,
      feature => e.feature,
      settlementCamp => e.settlementCamp,
      advancePlot => e.advancePlot,
      destinationLost => e.destinationLost,
    };
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before encounters were stored by name.
  static WildernessEncounter? parse({String? name, String? legacyLabel}) {
    if (name != null) {
      for (final value in values) {
        if (value.name == name) return value;
      }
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

/// Wilderness tables rolled as a follow-up to an encounter.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum WildernessDetailKind {
  naturalHazard,
  feature;

  String label(Translations t) => switch (this) {
        naturalHazard => t.wilderness.encounters.naturalHazard,
        feature => t.wilderness.encounters.feature,
      };

  List<String> table(Translations t) => switch (this) {
        naturalHazard => t.wilderness.naturalHazards,
        feature => t.wilderness.features,
      };

  static WildernessDetailKind? parse({String? name, String? legacyLabel}) {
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
