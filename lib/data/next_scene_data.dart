/// Static data for the Next Scene preset.
///
/// Display text lives in lib/i18n/<locale>/nextScene.i18n.json.
library;

import '../i18n/strings.g.dart';

/// Types of scene transitions from the Juice Oracle.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SceneType {
  normal,
  alterAdd,
  alterRemove,
  interruptFavorable,
  interruptUnfavorable;

  String label(Translations t) {
    final s = t.nextScene.sceneTypes;
    return switch (this) {
      normal => s.normal,
      alterAdd => s.alterAdd,
      alterRemove => s.alterRemove,
      interruptFavorable => s.interruptFavorable,
      interruptUnfavorable => s.interruptUnfavorable,
    };
  }

  String description(Translations t) {
    final d = t.nextScene.sceneDescriptions;
    return switch (this) {
      normal => d.normal,
      alterAdd => d.alterAdd,
      alterRemove => d.alterRemove,
      interruptFavorable => d.interruptFavorable,
      interruptUnfavorable => d.interruptUnfavorable,
    };
  }

  /// Whether this result requires a follow-up roll.
  bool get requiresFollowUp => this != normal;

  /// Name of the follow-up table, or null for a normal scene.
  String? followUpRoll(Translations t) => switch (this) {
        normal => null,
        alterAdd || alterRemove => t.nextScene.followUps.focus,
        interruptFavorable ||
        interruptUnfavorable =>
          t.nextScene.followUps.plotPoint,
      };

  /// Whether this is an Alter scene type that needs interpretation guidance.
  bool get isAlter => this == alterAdd || this == alterRemove;

  /// Contextual guidance for Alter scene types.
  String? alterGuidance(Translations t) => switch (this) {
        alterAdd => t.nextScene.alterGuidance.alterAdd,
        alterRemove => t.nextScene.alterGuidance.alterRemove,
        _ => null,
      };

  /// Example interpretations for Alter scene types, as (focus, text) pairs.
  List<(String, String)>? alterExamples(Translations t) {
    final e = t.nextScene.alterExamples;
    return switch (this) {
      alterAdd => [
          (e.alterAdd.ally.focus, e.alterAdd.ally.text),
          (e.alterAdd.enemy.focus, e.alterAdd.enemy.text),
          (e.alterAdd.environment.focus, e.alterAdd.environment.text),
        ],
      alterRemove => [
          (
            e.alterRemove.environmentArctic.focus,
            e.alterRemove.environmentArctic.text
          ),
          (e.alterRemove.enemy.focus, e.alterRemove.enemy.text),
          (e.alterRemove.community.focus, e.alterRemove.community.text),
        ],
      _ => null,
    };
  }
}

/// Focus table (d10, 0 is row 10), in roll order.
/// Entries in italics in the reference table point to other tables.
enum SceneFocus {
  enemy,
  monster,
  event,
  environment,
  community,
  person,
  information,
  location,
  object,
  ally;

  /// Focus for a d10 roll (1-10).
  static SceneFocus fromRoll(int roll) => values[roll - 1];

  String label(Translations t) => t.nextScene.focuses[index];
}
