/// Static table data for NPC Action generator.
/// Extracted from npc_action.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/npcAction.i18n.json.
/// This file keeps only the identifiers that logic checks.
///
/// Reference: npc-action.md tables
/// Header notation: Disp: d 10A/6P; Ctx: @+A/-P; WH: ΔCtx, SH: ΔCtx & +/-1
library;

import '../i18n/strings.g.dart';
import 'next_scene_data.dart';

/// Rows in every NPC table. A d10 roll is the row; d6 rolls reach rows 1-6.
const int npcTableRowCount = 10;

/// Motive/Topic table (d10), in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum NpcMotive {
  history,
  family,
  experience,
  flaws,
  reputation,
  superiors,
  wealth,
  equipment,
  treasure,
  focus;

  /// Motive for a d10 roll.
  static NpcMotive fromRoll(int roll) => values[roll - 1];

  /// Italic in the reference table: rolls on another table.
  bool get requiresFollowUp => this == history || this == focus;

  String label(Translations t) {
    final m = t.npcAction.motives;
    return switch (this) {
      history => m.history,
      family => m.family,
      experience => m.experience,
      flaws => m.flaws,
      reputation => m.reputation,
      superiors => m.superiors,
      wealth => m.wealth,
      equipment => m.equipment,
      treasure => m.treasure,
      focus => m.focus,
    };
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before motives were stored by name.
  static NpcMotive? parse({String? name, String? legacyLabel}) {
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

/// Focus table entries (Next Scene, d10) that are italic in the reference
/// table: NPC Action rolls once more on the table each one names.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum NpcFocusExpansion {
  monster,
  event,
  environment,
  person,
  location,
  object;

  /// Expansion for a Focus table entry, or null when the entry needs none.
  static NpcFocusExpansion? fromFocus(SceneFocus focus) => switch (focus) {
        SceneFocus.monster => monster,
        SceneFocus.event => event,
        SceneFocus.environment => environment,
        SceneFocus.person => person,
        SceneFocus.location => location,
        SceneFocus.object => object,
        SceneFocus.enemy ||
        SceneFocus.community ||
        SceneFocus.information ||
        SceneFocus.ally =>
          null,
      };

  /// Table of words this expansion rolls on (d10), or null for [location],
  /// which rolls a settlement name.
  List<String>? table(Translations t) => switch (this) {
        monster => t.dungeon.monster.descriptors,
        event => t.randomEvent.events,
        environment => t.wilderness.environments,
        person => t.randomEvent.people,
        location => null,
        object => t.randomEvent.objects,
      };

  static NpcFocusExpansion? parse(String? name) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return null;
  }
}
