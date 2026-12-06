import '../core/roll_engine.dart';
import '../data/quest_data.dart';
import '../models/roll_result.dart';
import 'dungeon_generator.dart';
import 'random_event.dart';
import 'settlement.dart';
import 'wilderness.dart';

// Re-export result class for backward compatibility
export '../models/results/quest_result.dart';

import '../models/results/quest_result.dart';

/// Quest generator preset for the Juice Oracle.
/// Uses quest.md to generate full quest descriptions.
/// 
/// Entries in italics reference other tables and are automatically expanded:
/// - Description row 3: Colorful → Color table
/// - Focus row 2: Monster → Monster Descriptors
/// - Focus row 3: Event → Event table
/// - Focus row 4: Environment → Environment table
/// - Focus row 6: Person → Person table
/// - Focus row 8: Location → Settlement Name
/// - Focus row 9: Object → Object table
/// - Location row 2: Dungeon Feature → Dungeon Feature table
/// - Location row 3: Dungeon → Dungeon Name
/// - Location row 4: Environment → Environment table
/// - Location row 5: Event → Event table
/// - Location row 6: Natural Hazard → Natural Hazard table
/// - Location row 8: Settlement → Settlement Name
/// - Location row 0/10: Wilderness Feature → Wilderness Feature table
class Quest {
  final RollEngine _rollEngine;
  // ignore: unused_field
  final RandomEvent _randomEvent;
  // ignore: unused_field
  final Wilderness _wilderness;
  final DungeonGenerator _dungeon;
  final Settlement _settlement;

  Quest([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine(),
        _randomEvent = RandomEvent(rollEngine),
        _wilderness = Wilderness(rollEngine),
        _dungeon = DungeonGenerator(rollEngine),
        _settlement = Settlement(rollEngine);

  /// Roll on the table an italic entry refers to.
  ///
  /// Returns the sub-roll, which is the row of a table word. Name entries
  /// also roll a name, returned as its result.
  (int, RollResult?) _expand(QuestExpansion expansion) {
    final subRoll = _rollEngine.rollDie(10);
    final name = switch (expansion) {
      QuestExpansion.dungeonName => _dungeon.generateName(),
      QuestExpansion.settlementName => _settlement.generateName(),
      _ => null,
    };
    return (subRoll, name);
  }

  /// Generate a complete quest with expanded sub-table references.
  QuestResult generate() {
    final objRoll = _rollEngine.rollDie(10);
    final descRoll = _rollEngine.rollDie(10);
    final focusRoll = _rollEngine.rollDie(10);
    final prepRoll = _rollEngine.rollDie(10);
    final locRoll = _rollEngine.rollDie(10);

    // Expand italicized entries
    final descriptionExpansion = switch (questDescriptionExpansion(descRoll)) {
      final expansion? => _expand(expansion),
      null => null,
    };
    final focusExpansion = switch (QuestFocus.fromRoll(focusRoll).expansion) {
      final expansion? => _expand(expansion),
      null => null,
    };
    final locationExpansion =
        switch (QuestLocation.fromRoll(locRoll).expansion) {
      final expansion? => _expand(expansion),
      null => null,
    };

    return QuestResult(
      objectiveRoll: objRoll,
      descriptionRoll: descRoll,
      descriptionSubRoll: descriptionExpansion?.$1,
      focusRoll: focusRoll,
      focusSubRoll: focusExpansion?.$1,
      focusName: focusExpansion?.$2 as SettlementNameResult?,
      prepositionRoll: prepRoll,
      locationRoll: locRoll,
      locationSubRoll: locationExpansion?.$1,
      locationName: locationExpansion?.$2,
    );
  }
}
