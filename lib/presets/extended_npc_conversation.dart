import '../core/roll_engine.dart';
import '../data/extended_npc_conversation_data.dart' as data;
import '../i18n/strings.g.dart';
import 'details.dart' show SkewType;

// Re-export result classes for backward compatibility
export '../models/results/extended_npc_conversation_result.dart'
    show InformationResult, CompanionResponseResult, DialogTopicResult;
export '../data/extended_npc_conversation_data.dart' show CompanionFavor;

// Import result classes for internal use
import '../models/results/extended_npc_conversation_result.dart';

/// Extended NPC Conversation Tables preset for the Juice Oracle.
///
/// Alternative to the Dialog Grid mini-game for NPC conversations.
/// Provides tables for:
/// - Information (2d100): Type of Information + Topic of Information
/// - Companion Response (1d100): Ordered responses to "the plan"
/// - Extended NPC Dialog Topic (1d100): What NPCs are talking about
///
/// From the Juice instructions:
/// "NPCs make the world feel alive. Talking with them can help you world-build,
/// give you side quests, or give information that your character would otherwise
/// not have access to."
///
/// **Data Separation:**
/// Table text is stored in lib/i18n/<locale>/conversation.i18n.json.
/// The accessors below expand it to one entry per die face.
class ExtendedNpcConversation {
  final RollEngine _rollEngine;

  // ========== Static Accessors (one entry per d100 face) ==========

  static List<String> _byRoll(String Function(int roll) lookup) =>
      List.generate(100, (i) => lookup(i + 1));

  /// Type of Information (1d100) - What kind of information the NPC provides
  static List<String> informationTypes(Translations t) =>
      _byRoll((roll) => data.informationTypeForRoll(t, roll));

  /// Topic of Information (1d100) - What the information is about
  static List<String> informationTopics(Translations t) =>
      _byRoll((roll) => data.informationTopicForRoll(t, roll));

  /// Companion Response (1d100) - Ordered from opposed (1) to in favor (100)
  static List<String> companionResponses(Translations t) =>
      _byRoll((roll) => data.companionResponseForRoll(t, roll));

  /// Extended NPC Dialog Topic (1d100) - What NPCs are talking about
  static List<String> dialogTopics(Translations t) =>
      _byRoll((roll) => data.dialogTopicForRoll(t, roll));

  ExtendedNpcConversation([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine();

  /// Roll 2d100 for Information (Type + Topic).
  /// Used when asking an NPC for information or overhearing a conversation.
  InformationResult rollInformation() {
    final typeRoll = _rollEngine.rollDie(100);
    final topicRoll = _rollEngine.rollDie(100);

    return InformationResult(
      typeRoll: typeRoll,
      topicRoll: topicRoll,
    );
  }

  /// Roll 1d100 for Companion Response.
  /// Ordered such that bigger numbers are more in favor with "the plan".
  /// Use advantage for companions likely to agree, disadvantage for opposition.
  CompanionResponseResult rollCompanionResponse({SkewType skew = SkewType.none}) {
    int roll;
    List<int> allRolls = [];

    switch (skew) {
      case SkewType.advantage:
        final result = _rollEngine.rollWithAdvantage(1, 100);
        roll = result.chosenSum;
        allRolls = [result.sum1, result.sum2];
        break;
      case SkewType.disadvantage:
        final result = _rollEngine.rollWithDisadvantage(1, 100);
        roll = result.chosenSum;
        allRolls = [result.sum1, result.sum2];
        break;
      case SkewType.none:
        roll = _rollEngine.rollDie(100);
        allRolls = [roll];
    }

    return CompanionResponseResult(
      roll: roll,
      skew: skew,
      allRolls: allRolls,
    );
  }

  /// Roll 1d100 for Extended NPC Dialog Topic.
  /// Can also be used for News, letters, books, writing on walls, etc.
  DialogTopicResult rollDialogTopic() {
    final roll = _rollEngine.rollDie(100);

    return DialogTopicResult(roll: roll);
  }
}
