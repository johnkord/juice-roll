/// Static table data for Dungeon Generator.
/// Extracted from dungeon_generator.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/dungeon.i18n.json.
/// This file keeps only the structure that drives the rolls.
///
/// Reference: Dungeon tables from juice-oracle docs
/// Heading: NA: 1d10@- Until Doubles, Then NA: 1d10@+
library;

import '../i18n/strings.g.dart';

/// Next Area results - d10
/// Disadvantage = Sprawling, Branching Dungeons
/// Advantage = Interconnected Dungeons with many Exits
enum DungeonAreaType {
  passage,
  smallChamber3Doors,
  largeChamber3Doors,
  smallChamber2Doors,
  smallChamber1Door,
  lockedDoor,
  knownExpected,
  exitStairs,
  connection;

  /// Next Area table rows 1-10, in roll order.
  static const List<DungeonAreaType> rows = [
    passage, // 1
    smallChamber3Doors, // 2
    largeChamber3Doors, // 3
    smallChamber2Doors, // 4
    smallChamber1Door, // 5 (dead end!)
    lockedDoor, // 6
    knownExpected, // 7
    exitStairs, // 8
    connection, // 9
    passage, // 0/10
  ];

  static DungeonAreaType fromRoll(int roll) => rows[roll - 1];

  String label(Translations t) {
    final a = t.dungeon.areaTypes;
    return switch (this) {
      passage => a.passage,
      smallChamber3Doors => a.smallChamber3Doors,
      largeChamber3Doors => a.largeChamber3Doors,
      smallChamber2Doors => a.smallChamber2Doors,
      smallChamber1Door => a.smallChamber1Door,
      lockedDoor => a.lockedDoor,
      knownExpected => a.knownExpected,
      exitStairs => a.exitStairs,
      connection => a.connection,
    };
  }
}

/// Dungeon encounter types - d10, in roll order.
/// Die Size: d6 = Lingering (10+ min in unsafe area), d10 = First entry
/// Skew: Advantage = Better Encounters, Disadvantage = Worse Encounters
///
/// Heading: 10m 1d6 (NH: d6); Trap: 10m AP@+ A/L, PP L/T
enum DungeonEncounterType {
  monster,
  naturalHazard,
  challenge,
  immersion,
  safety,
  known,
  trap,
  feature,
  key,
  treasure;

  static DungeonEncounterType fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final e = t.dungeon.encounters;
    return switch (this) {
      monster => e.monster,
      naturalHazard => e.naturalHazard,
      challenge => e.challenge,
      immersion => e.immersion,
      safety => e.safety,
      known => e.known,
      trap => e.trap,
      feature => e.feature,
      key => e.key,
      treasure => e.treasure,
    };
  }
}

/// Single dungeon tables rolled by [DungeonDetailResult].
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DungeonDetailKind {
  passage,
  condition,
  encounter,
  feature,
  // Dungeons share the Wilderness natural hazard table.
  naturalHazard;

  String label(Translations t) {
    final k = t.dungeon.detailKinds;
    return switch (this) {
      passage => k.passage,
      condition => k.condition,
      encounter => k.encounter,
      feature => k.feature,
      naturalHazard => k.naturalHazard,
    };
  }

  /// Table rows in roll order.
  List<String> table(Translations t) => switch (this) {
        passage => t.dungeon.passages,
        condition => t.dungeon.conditions,
        encounter => [for (final e in DungeonEncounterType.values) e.label(t)],
        feature => t.dungeon.features,
        naturalHazard => t.wilderness.naturalHazards,
      };

  /// Reads a value saved by name, or by English label in sessions saved
  /// before kinds were stored by name.
  static DungeonDetailKind? parse({String? name, String? legacyLabel}) {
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

/// Outcome of a trap perception check.
enum TrapOutcome {
  avoid,
  locate,
  trigger;

  String label(Translations t) => switch (this) {
        avoid => t.dungeon.trapOutcomes.avoid,
        locate => t.dungeon.trapOutcomes.locate,
        trigger => t.dungeon.trapOutcomes.trigger,
      };

  String description(Translations t) => switch (this) {
        avoid => t.dungeon.trapOutcomeDescriptions.avoid,
        locate => t.dungeon.trapOutcomeDescriptions.locate,
        trigger => t.dungeon.trapOutcomeDescriptions.trigger,
      };
}
