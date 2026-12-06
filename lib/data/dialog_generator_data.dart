/// Static data tables for the Dialog Generator preset.
///
/// The Dialog Grid is a 5x5 grid-based mini-game for generating NPC conversations.
///
/// Display text lives in lib/i18n/<locale>/dialogGenerator.i18n.json.
library;

import '../i18n/strings.g.dart';

/// What the NPC says in a Dialog Grid cell.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DialogFragment {
  fact,
  query,
  need,
  want,
  action,
  denial,
  support;

  String label(Translations t) {
    final f = t.dialogGenerator.fragments;
    return switch (this) {
      fact => f.fact,
      query => f.query,
      need => f.need,
      want => f.want,
      action => f.action,
      denial => f.denial,
      support => f.support,
    };
  }

  String description(Translations t) {
    final d = t.dialogGenerator.fragmentDescriptions;
    return switch (this) {
      fact => d.fact,
      query => d.query,
      need => d.need,
      want => d.want,
      action => d.action,
      denial => d.denial,
      support => d.support,
    };
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before fragments were stored by name.
  static DialogFragment? parse({String? name, String? legacyLabel}) =>
      _parse(values, name, legacyLabel, (v, t) => v.label(t));
}

/// Move on the grid, from the first d10.
///
/// Persisted by [name] (the same 'up'/'down'/… strings older versions saved).
enum DialogDirection {
  up('↑'),
  left('←'),
  right('→'),
  down('↓');

  const DialogDirection(this.arrow);

  final String arrow;

  /// 1-2: up, 3-5: left, 6-8: right, 9-0: down.
  static DialogDirection fromRoll(int roll) {
    final normalized = roll == 10 ? 0 : roll;
    if (normalized >= 1 && normalized <= 2) return up;
    if (normalized >= 3 && normalized <= 5) return left;
    if (normalized >= 6 && normalized <= 8) return right;
    return down; // 9, 0
  }

  static DialogDirection? parse(String? name) =>
      _parse(values, name, null, (v, t) => v.name);
}

/// Tone of the NPC, from the first d10.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DialogTone {
  neutral,
  defensive,
  aggressive,
  helpful;

  /// 1-2: neutral, 3-5: defensive, 6-8: aggressive, 9-0: helpful.
  static DialogTone fromRoll(int roll) =>
      values[DialogDirection.fromRoll(roll).index];

  String label(Translations t) {
    final tones = t.dialogGenerator.tones;
    return switch (this) {
      neutral => tones.neutral,
      defensive => tones.defensive,
      aggressive => tones.aggressive,
      helpful => tones.helpful,
    };
  }

  static DialogTone? parse({String? name, String? legacyLabel}) =>
      _parse(values, name, legacyLabel, (v, t) => v.label(t));
}

/// Who the NPC talks about, from the second d10.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DialogSubject {
  them,
  me,
  you,
  us;

  /// 1-2: them, 3-5: me, 6-8: you, 9-0: us.
  static DialogSubject fromRoll(int roll) =>
      values[DialogDirection.fromRoll(roll).index];

  String label(Translations t) {
    final s = t.dialogGenerator.subjects;
    return switch (this) {
      them => s.them,
      me => s.me,
      you => s.you,
      us => s.us,
    };
  }

  static DialogSubject? parse({String? name, String? legacyLabel}) =>
      _parse(values, name, legacyLabel, (v, t) => v.label(t));
}

T? _parse<T extends Enum>(
  List<T> values,
  String? name,
  String? legacyLabel,
  String Function(T value, Translations t) label,
) {
  if (name != null) {
    for (final value in values) {
      if (value.name == name) return value;
    }
  }
  if (legacyLabel != null) {
    final en = AppLocale.en.translations;
    for (final value in values) {
      if (label(value, en) == legacyLabel) return value;
    }
  }
  return null;
}

/// The 5x5 Dialog Grid
/// Row 0-1: Past tense (italics in pocketfold)
/// Row 2-4: Present tense
/// Center (2,2): "Fact" - starting position
const List<List<DialogFragment>> grid = [
  // Row 0 (Past)
  [DialogFragment.fact, DialogFragment.denial, DialogFragment.query, DialogFragment.denial, DialogFragment.action],
  // Row 1 (Past)
  [DialogFragment.want, DialogFragment.query, DialogFragment.need, DialogFragment.query, DialogFragment.fact],
  // Row 2 (Present) - Center row
  [DialogFragment.action, DialogFragment.need, DialogFragment.fact, DialogFragment.action, DialogFragment.denial],
  // Row 3 (Present)
  [DialogFragment.need, DialogFragment.query, DialogFragment.denial, DialogFragment.query, DialogFragment.want],
  // Row 4 (Present)
  [DialogFragment.query, DialogFragment.support, DialogFragment.query, DialogFragment.support, DialogFragment.need],
];
