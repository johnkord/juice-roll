import '../core/roll_engine.dart';

// Re-export result classes for backward compatibility
export '../models/results/npc_action_result.dart';

import '../models/results/npc_action_result.dart';
import 'details.dart';
import 'dungeon_generator.dart';
import 'name_generator.dart';
import 'next_scene.dart';
import 'random_event.dart';
import 'settlement.dart';

/// NPC Action preset for the Juice Oracle.
/// Determines NPC behavior using npc-action.md tables.
///
/// Header notation: Disp: d 10A/6P; Ctx: @+A/-P; WH: ΔCtx, SH: ΔCtx & +/-1
/// - Disposition: d10 for Active, d6 for Passive
/// - Context: Roll with Advantage for Active, Disadvantage for Passive
/// - Weak Hit (social check): Change Context
/// - Strong Hit (social check): Change Context AND add/subtract 1 from roll
///
/// Results store the rolls; a roll is the row of its table. Table text
/// lives in lib/i18n/<locale>/npcAction.i18n.json.
class NpcAction {
  final RollEngine _rollEngine;

  late final Details _details;
  late final NextScene _nextScene;

  // Lazy settlement to avoid circular dependency with Settlement -> NpcAction
  Settlement? _settlement;
  Settlement get _settlementLazy => _settlement ??= Settlement(_rollEngine);

  NpcAction([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine() {
    _details = Details(_rollEngine);
    _nextScene = NextScene(_rollEngine);
  }

  /// Roll for a single NPC action with disposition and context.
  ///
  /// Per the instructions:
  /// - Passive Disposition: Roll d6
  /// - Active Disposition: Roll d10
  /// - Active Context: Roll with advantage
  /// - Passive Context: Roll with disadvantage
  NpcActionResult rollAction({
    NpcDisposition disposition = NpcDisposition.active,
    NpcContext context = NpcContext.active,
  }) {
    final dieSize = disposition == NpcDisposition.passive ? 6 : 10;
    int roll;
    List<int> allRolls = [];

    if (context == NpcContext.active) {
      // Roll with advantage
      final result = _rollEngine.rollWithAdvantage(1, dieSize);
      roll = result.chosenSum;
      allRolls = [result.sum1, result.sum2];
    } else if (context == NpcContext.passive) {
      // Roll with disadvantage
      final result = _rollEngine.rollWithDisadvantage(1, dieSize);
      roll = result.chosenSum;
      allRolls = [result.sum1, result.sum2];
    } else {
      roll = _rollEngine.rollDie(dieSize);
      allRolls = [roll];
    }

    return NpcActionResult(
      column: NpcColumn.action,
      roll: roll,
      dieSize: dieSize,
      allRolls: allRolls,
      disposition: disposition,
      context: context,
    );
  }

  /// Roll for NPC personality (2 traits recommended for primary/secondary).
  NpcActionResult rollPersonality() {
    final roll = _rollEngine.rollDie(10);

    return NpcActionResult(
      column: NpcColumn.personality,
      roll: roll,
    );
  }

  /// Roll for NPC need with optional skew.
  /// Disadvantage = more primitive needs (sustenance, shelter)
  /// Advantage = more complex needs (status, recognition, fulfillment)
  NpcActionResult rollNeed({NeedSkew skew = NeedSkew.none}) {
    final (:roll, :allRolls) = _rollEngine.rollWithSkewEnum(
      10,
      skew,
      noneValue: NeedSkew.none,
      advantageValue: NeedSkew.complex,
    );

    return NpcActionResult(
      column: NpcColumn.need,
      roll: roll,
      allRolls: allRolls,
      needSkew: skew,
    );
  }

  /// Roll for NPC motive/topic.
  /// Note: If result is "History" or "Focus", roll on those respective tables.
  NpcActionResult rollMotive() {
    final roll = _rollEngine.rollDie(10);

    return NpcActionResult(
      column: NpcColumn.motive,
      roll: roll,
    );
  }

  /// Expand an italic Focus entry by rolling on the table it names.
  /// Returns null if no expansion is needed.
  ///
  /// Italic Focus entries that need expansion:
  /// - Monster → Monster Descriptors table
  /// - Event → Event table
  /// - Environment → Environment table
  /// - Person → Person table
  /// - Location → Settlement Name
  /// - Object → Object table
  ({NpcFocusExpansion kind, int roll, String? text})? _expandFocus(
      FocusResult focus) {
    final kind = NpcFocusExpansion.fromFocusRow(focus.roll);
    if (kind == null) return null;

    final subRoll = _rollEngine.rollDie(10);
    final subIndex = subRoll == 10 ? 9 : subRoll - 1;
    final text = switch (kind) {
      NpcFocusExpansion.monster => DungeonGenerator.monsterDescriptors[subIndex],
      NpcFocusExpansion.event => RandomEvent.eventWords[subIndex],
      // The result renders it from the localized Wilderness table.
      NpcFocusExpansion.environment => null,
      NpcFocusExpansion.person => RandomEvent.personWords[subIndex],
      NpcFocusExpansion.location => _settlementLazy.generateName().name,
      NpcFocusExpansion.object => RandomEvent.objectWords[subIndex],
    };
    return (kind: kind, roll: subRoll, text: text);
  }

  /// Roll the follow-up of a motive.
  ///
  /// History rolls on the History table. Focus rolls on the Focus table
  /// and expands italic focus entries further.
  NpcMotiveFollowUp _expandMotive(NpcMotive motive) {
    switch (motive) {
      case NpcMotive.history:
        return NpcMotiveFollowUp(history: _details.rollHistory());
      case NpcMotive.focus:
        final focusResult = _nextScene.rollFocus();
        final expansion = _expandFocus(focusResult);
        return NpcMotiveFollowUp(
          focus: focusResult,
          expansion: expansion?.kind,
          expansionRoll: expansion?.roll,
          expanded: expansion?.text,
        );
      case NpcMotive.family:
      case NpcMotive.experience:
      case NpcMotive.flaws:
      case NpcMotive.reputation:
      case NpcMotive.superiors:
      case NpcMotive.wealth:
      case NpcMotive.equipment:
      case NpcMotive.treasure:
        return const NpcMotiveFollowUp();
    }
  }

  /// Roll for NPC motive/topic with automatic follow-up.
  /// If result is "History", automatically rolls on the History table.
  /// If result is "Focus", automatically rolls on the Focus table,
  /// and if that Focus is italic (Monster/Event/Environment/Person/Location/Object),
  /// further expands it by rolling on the appropriate sub-table.
  MotiveWithFollowUpResult rollMotiveWithFollowUp() {
    final roll = _rollEngine.rollDie(10);

    return MotiveWithFollowUpResult(
      roll: roll,
      followUp: _expandMotive(NpcMotive.fromRoll(roll)),
    );
  }

  /// Roll for combat action with focus and objective.
  ///
  /// Per the instructions:
  /// - Passive Focus: Roll d6 (defensive/warning actions)
  /// - Active Focus: Roll d10 (full combat actions)
  /// - Defensive Objective: Roll with disadvantage
  /// - Offensive Objective: Roll with advantage
  NpcActionResult rollCombatAction({
    NpcFocus focus = NpcFocus.active,
    NpcObjective objective = NpcObjective.offensive,
  }) {
    final dieSize = focus == NpcFocus.passive ? 6 : 10;
    int roll;
    List<int> allRolls = [];

    if (objective == NpcObjective.offensive) {
      // Roll with advantage
      final result = _rollEngine.rollWithAdvantage(1, dieSize);
      roll = result.chosenSum;
      allRolls = [result.sum1, result.sum2];
    } else {
      // Roll with disadvantage
      final result = _rollEngine.rollWithDisadvantage(1, dieSize);
      roll = result.chosenSum;
      allRolls = [result.sum1, result.sum2];
    }

    return NpcActionResult(
      column: NpcColumn.combat,
      roll: roll,
      dieSize: dieSize,
      allRolls: allRolls,
      focus: focus,
      objective: objective,
    );
  }

  /// Generate a full NPC profile.
  /// Per instructions (page 128-129): Full NPC profile includes:
  /// - 2 Personality traits (primary + secondary)
  /// - Need (with optional skew - advantage for people, disadvantage for monsters)
  /// - Motive (with automatic expansion for History/Focus)
  /// - Color (1d10)
  /// - Two Properties (1d10+1d6 each)
  NpcProfileResult generateProfile({NeedSkew needSkew = NeedSkew.none}) {
    // Two personality traits
    final persRoll1 = _rollEngine.rollDie(10);
    final persRoll2 = _rollEngine.rollDie(10);

    // Handle need with skew
    final (roll: needRoll, allRolls: needAllRolls) = _rollEngine.rollWithSkewEnum(
      10,
      needSkew,
      noneValue: NeedSkew.none,
      advantageValue: NeedSkew.complex,
    );

    final motiveRoll = _rollEngine.rollDie(10);

    // Handle motive expansion for History and Focus
    final followUp = _expandMotive(NpcMotive.fromRoll(motiveRoll));

    // Color (1d10)
    final colorResult = _details.rollColor();

    // Two Properties (1d10+1d6 each)
    final property1 = _details.rollProperty();
    final property2 = _details.rollProperty();

    return NpcProfileResult(
      primaryPersonalityRoll: persRoll1,
      secondaryPersonalityRoll: persRoll2,
      needRoll: needRoll,
      motiveRoll: motiveRoll,
      needSkew: needSkew,
      needAllRolls: needAllRolls,
      followUp: followUp,
      color: colorResult,
      property1: property1,
      property2: property2,
    );
  }

  /// Generate a simple NPC profile (personality + need + motive only).
  /// Per instructions (page 128): Simple NPC has just:
  /// - 1 Personality trait
  /// - Need
  /// - Motive (with automatic expansion for History/Focus)
  /// Used for NPCs like shop owners where you don't need full detail.
  SimpleNpcProfileResult generateSimpleProfile({NeedSkew needSkew = NeedSkew.none}) {
    final persRoll = _rollEngine.rollDie(10);

    // Handle need with skew
    final (roll: needRoll, allRolls: needAllRolls) = _rollEngine.rollWithSkewEnum(
      10,
      needSkew,
      noneValue: NeedSkew.none,
      advantageValue: NeedSkew.complex,
    );

    final motiveRoll = _rollEngine.rollDie(10);

    // Handle motive expansion for History and Focus
    final followUp = _expandMotive(NpcMotive.fromRoll(motiveRoll));

    return SimpleNpcProfileResult(
      personalityRoll: persRoll,
      needRoll: needRoll,
      motiveRoll: motiveRoll,
      needSkew: needSkew,
      needAllRolls: needAllRolls,
      followUp: followUp,
    );
  }

  /// Generate a dual personality (primary + secondary traits).
  /// Per instructions: "You can optionally give them a secondary personality trait."
  /// Example: "Confident, yet Reserved"
  DualPersonalityResult rollDualPersonality() {
    final roll1 = _rollEngine.rollDie(10);
    final roll2 = _rollEngine.rollDie(10);

    return DualPersonalityResult(
      primaryRoll: roll1,
      secondaryRoll: roll2,
    );
  }

  /// Generate a complex NPC profile.
  /// Per instructions (page 128-129): For complex NPCs like sidekicks:
  /// - Name (via NameGenerator)
  /// - 2 Personality traits (primary, optionally secondary)
  /// - Need (with advantage for people, disadvantage for monsters)
  /// - Motive (with automatic expansion for History/Focus)
  /// - Color (1d10)
  /// - Two Properties (1d10+1d6 each)
  ///
  /// Example from instructions:
  /// "Demor is someone with high self esteem who always sees the best in people,
  /// and yearns for people to someday see the best in them as well. They are
  /// trying to earn money. Demor has average looks and is pretty thin."
  ComplexNpcResult generateComplexNpc({
    NeedSkew needSkew = NeedSkew.complex, // Default to @+ for people NPCs
    bool includeName = true,
    bool dualPersonality = true,
  }) {
    final details = Details(_rollEngine);

    // Name (optional)
    NameResult? nameResult;
    if (includeName) {
      final nameGen = NameGenerator(_rollEngine);
      nameResult = nameGen.generatePatternNeutral();
    }

    // Personality (1 or 2 traits)
    final persRoll1 = _rollEngine.rollDie(10);
    int? persRoll2;
    if (dualPersonality) {
      persRoll2 = _rollEngine.rollDie(10);
    }

    // Need with skew
    final (roll: needRoll, allRolls: needAllRolls) = _rollEngine.rollWithSkewEnum(
      10,
      needSkew,
      noneValue: NeedSkew.none,
      advantageValue: NeedSkew.complex,
    );

    // Motive with expansion for History/Focus
    final motiveRoll = _rollEngine.rollDie(10);
    final followUp = _expandMotive(NpcMotive.fromRoll(motiveRoll));

    // Color (1d10)
    final colorResult = details.rollColor();

    // Two Properties (1d10+1d6 each)
    final property1 = details.rollProperty();
    final property2 = details.rollProperty();

    return ComplexNpcResult(
      name: nameResult,
      primaryPersonalityRoll: persRoll1,
      secondaryPersonalityRoll: persRoll2,
      needRoll: needRoll,
      needSkew: needSkew,
      needAllRolls: needAllRolls,
      motiveRoll: motiveRoll,
      followUp: followUp,
      color: colorResult,
      property1: property1,
      property2: property2,
    );
  }
}
