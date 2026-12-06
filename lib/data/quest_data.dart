/// Static table data for Quest generator.
/// Extracted from quest.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/quest.i18n.json.
/// This file keeps only which rows roll on another table.
///
/// Reference: quest.md tables
library;

import '../i18n/strings.g.dart';

/// Tables an italic quest entry rolls on.
enum QuestExpansion {
  color,
  monsterDescriptor,
  event,
  environment,
  person,
  settlementName,
  object,
  dungeonFeature,
  dungeonName,
  naturalHazard,
  wildernessFeature,
}

/// Description row 3 (Colorful) is italic: it rolls on the color table.
const int questColorfulRow = 3;

/// Expansion of a description row, or null when the row is plain.
QuestExpansion? questDescriptionExpansion(int row) =>
    row == questColorfulRow ? QuestExpansion.color : null;

/// Focus column (d10), in roll order.
enum QuestFocus {
  enemy,
  monster(QuestExpansion.monsterDescriptor),
  event(QuestExpansion.event),
  environment(QuestExpansion.environment),
  community,
  person(QuestExpansion.person),
  information,
  location(QuestExpansion.settlementName),
  object(QuestExpansion.object),
  ally;

  const QuestFocus([this.expansion]);

  /// Table an italic entry rolls on, or null for plain entries.
  final QuestExpansion? expansion;

  static QuestFocus fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final f = t.quest.focuses;
    return switch (this) {
      enemy => f.enemy,
      monster => f.monster,
      event => f.event,
      environment => f.environment,
      community => f.community,
      person => f.person,
      information => f.information,
      location => f.location,
      object => f.object,
      ally => f.ally,
    };
  }
}

/// Location column (d10), in roll order.
enum QuestLocation {
  community,
  dungeonFeature(QuestExpansion.dungeonFeature),
  dungeon(QuestExpansion.dungeonName),
  environment(QuestExpansion.environment),
  event(QuestExpansion.event),
  naturalHazard(QuestExpansion.naturalHazard),
  outpost,
  settlement(QuestExpansion.settlementName),
  transportation,
  wildernessFeature(QuestExpansion.wildernessFeature);

  const QuestLocation([this.expansion]);

  /// Table an italic entry rolls on, or null for plain entries.
  final QuestExpansion? expansion;

  static QuestLocation fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final l = t.quest.locations;
    return switch (this) {
      community => l.community,
      dungeonFeature => l.dungeonFeature,
      dungeon => l.dungeon,
      environment => l.environment,
      event => l.event,
      naturalHazard => l.naturalHazard,
      outpost => l.outpost,
      settlement => l.settlement,
      transportation => l.transportation,
      wildernessFeature => l.wildernessFeature,
    };
  }
}
