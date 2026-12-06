/// Guidance data for Detail table results.
///
/// Based on the Juice Oracle instructions (pages 29-31), each detail
/// modifier has specific interpretation guidance and may require follow-up rolls.
///
/// Guidance text lives in lib/i18n/<locale>/details.i18n.json.
///
/// Reference: Details section of juice_081425_instructions-1.md
library;

import '../i18n/strings.g.dart';

/// Detail modifier categories for determining guidance type.
enum DetailModifierCategory {
  emotion,      // Negative/Positive Emotion
  pc,           // Favors/Disfavors PC
  thread,       // Favors/Disfavors Thread
  npc,          // Favors/Disfavors NPC
  followUp,     // History, Property (requires sub-roll)
}

/// Detail column of the Details table (d10), in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DetailModifier {
  negativeEmotion(DetailModifierCategory.emotion, isPositive: false),
  disfavorsPc(DetailModifierCategory.pc, isPositive: false),
  disfavorsThread(DetailModifierCategory.thread, isPositive: false),
  disfavorsNpc(DetailModifierCategory.npc, isPositive: false),
  // Neutral, but marked positive for display.
  history(DetailModifierCategory.followUp, isPositive: true),
  property(DetailModifierCategory.followUp, isPositive: true),
  favorsNpc(DetailModifierCategory.npc, isPositive: true),
  favorsThread(DetailModifierCategory.thread, isPositive: true),
  favorsPc(DetailModifierCategory.pc, isPositive: true),
  positiveEmotion(DetailModifierCategory.emotion, isPositive: true);

  const DetailModifier(this.category, {required this.isPositive});

  final DetailModifierCategory category;
  final bool isPositive;

  /// History and Property send you to another table.
  bool get requiresFollowUp => this == history || this == property;

  /// Modifier for a d10 roll (10 is the last row).
  static DetailModifier fromRow(int row) => values[row - 1];

  String label(Translations t) {
    final m = t.details.modifiers;
    return switch (this) {
      negativeEmotion => m.negativeEmotion,
      disfavorsPc => m.disfavorsPc,
      disfavorsThread => m.disfavorsThread,
      disfavorsNpc => m.disfavorsNpc,
      history => m.history,
      property => m.property,
      favorsNpc => m.favorsNpc,
      favorsThread => m.favorsThread,
      favorsPc => m.favorsPc,
      positiveEmotion => m.positiveEmotion,
    };
  }

  DetailModifierGuidance guidance(Translations t) {
    final g = t.details.guidance;
    final DetailGuidanceText text = switch (this) {
      negativeEmotion => g.texts.negativeEmotion,
      disfavorsPc => g.texts.disfavorsPc,
      disfavorsThread => g.texts.disfavorsThread,
      disfavorsNpc => g.texts.disfavorsNpc,
      history => g.texts.history,
      property => g.texts.property,
      favorsNpc => g.texts.favorsNpc,
      favorsThread => g.texts.favorsThread,
      favorsPc => g.texts.favorsPc,
      positiveEmotion => g.texts.positiveEmotion,
    };
    return DetailModifierGuidance(
      modifier: this,
      description: text.description,
      prompt: text.prompt,
      examples: text.examples,
      followUpRoll: switch (this) {
        history => g.followUpRolls.history,
        property => g.followUpRolls.property,
        _ => switch (category) {
            DetailModifierCategory.thread => g.followUpRolls.thread,
            DetailModifierCategory.npc => g.followUpRolls.npc,
            _ => null,
          },
      },
      skewNote: switch (this) {
        history => g.skewNotes.history,
        _ => category == DetailModifierCategory.emotion
            ? g.skewNotes.emotion
            : null,
      },
    );
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before modifiers were stored by name.
  static DetailModifier? parse({String? name, String? legacyLabel}) {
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

/// Guidance data for a specific detail modifier result.
class DetailModifierGuidance {
  final DetailModifier modifier;
  final String description;
  final String prompt;
  final String? followUpRoll;
  final List<String> examples;
  final String? skewNote;

  const DetailModifierGuidance({
    required this.modifier,
    required this.description,
    required this.prompt,
    this.followUpRoll,
    required this.examples,
    this.skewNote,
  });

  DetailModifierCategory get category => modifier.category;
  bool get isPositive => modifier.isPositive;
}
