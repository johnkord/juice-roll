/// Static table data for Extended NPC Conversation tables.
/// Extracted from extended_npc_conversation.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/conversation.i18n.json.
/// Each JSON row covers several d100 faces; this file maps rolls to rows.
///
/// Reference: Extended NPC Conversation tables from Juice instructions
///
/// Alternative to the Dialog Grid mini-game for NPC conversations.
/// Provides tables for:
/// - Information (2d100): Type of Information + Topic of Information
/// - Companion Response (1d100): Ordered responses to "the plan"
/// - Extended NPC Dialog Topic (1d100): What NPCs are talking about
library;

import '../i18n/strings.g.dart';

/// Row (1-34) of the information type and topic tables for a d100 roll.
/// Rows cover three faces each (1-3, 4-6, …, 97-99); 100 has its own row.
int informationRowForRoll(int roll) => roll >= 100 ? 34 : (roll - 1) ~/ 3 + 1;

/// Row (1-50) of the companion response and dialog topic tables for a d100
/// roll. Rows cover two faces each.
int pairedRowForRoll(int roll) => (roll - 1) ~/ 2 + 1;

/// Type of Information for a d100 roll.
String informationTypeForRoll(Translations t, int roll) =>
    t.conversation.informationTypes[informationRowForRoll(roll) - 1];

/// Topic of Information for a d100 roll.
String informationTopicForRoll(Translations t, int roll) =>
    t.conversation.informationTopics[informationRowForRoll(roll) - 1];

/// Companion Response for a d100 roll.
String companionResponseForRoll(Translations t, int roll) =>
    t.conversation.companionResponses[pairedRowForRoll(roll) - 1];

/// Extended NPC Dialog Topic for a d100 roll.
String dialogTopicForRoll(Translations t, int roll) =>
    t.conversation.dialogTopics[pairedRowForRoll(roll) - 1];

/// How much a companion response favors "the plan". Derived from the roll,
/// not stored.
///
/// The table is only ordered at its ends: rows past 60 are mostly outbursts
/// ("Watch out!", "Help!"), so only 89-100 clearly agree.
enum CompanionFavor {
  opposed(1, 20),
  mixed(21, 88),
  inFavor(89, 100);

  const CompanionFavor(this.minRoll, this.maxRoll);

  final int minRoll;
  final int maxRoll;

  static CompanionFavor fromRoll(int roll) {
    if (roll <= opposed.maxRoll) return opposed;
    if (roll <= mixed.maxRoll) return mixed;
    return inFavor;
  }

  String label(Translations t) {
    final f = t.conversation.favor;
    return switch (this) {
      opposed => f.opposed,
      mixed => f.mixed,
      inFavor => f.inFavor,
    };
  }
}
