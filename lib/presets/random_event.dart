import '../core/roll_engine.dart';
import '../data/random_event_data.dart';
import '../i18n/strings.g.dart';

// Re-export result classes for backward compatibility
export '../models/results/random_event_result.dart';

import '../models/results/random_event_result.dart';

/// Random Event preset for the Juice Oracle.
/// Generates random events using the tables from random-event-challenge.md and random-tables.md.
/// Uses 3d10: Event Focus + Modifier + Idea.
class RandomEvent {
  final RollEngine _rollEngine;

  // ========== Static Accessors ==========
  // English text. Quest, NPC Action and other generators that are not
  // localized yet read these.

  /// Event focus types - d10 (from random-event-challenge.md)
  static List<String> get eventFocusTypes => [
        for (final focus in EventFocus.values)
          focus.label(AppLocale.en.translations),
      ];

  /// Modifier words - d10 (from random-tables.md)
  static List<String> get modifierWords =>
      AppLocale.en.translations.randomEvent.modifiers;

  /// Idea words (1-3) - d10
  static List<String> get ideaWords =>
      AppLocale.en.translations.randomEvent.ideas;

  /// Event words (4-6) - d10
  static List<String> get eventWords =>
      AppLocale.en.translations.randomEvent.events;

  /// Person words (7-8) - d10
  static List<String> get personWords =>
      AppLocale.en.translations.randomEvent.people;

  /// Object words (9-0) - d10
  static List<String> get objectWords =>
      AppLocale.en.translations.randomEvent.objects;

  RandomEvent([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine();

  int _rollD10() => _rollEngine.rollDie(randomEventRowCount);

  /// Generate a random event (3d10).
  RandomEventResult generate() {
    final focusRoll = _rollD10();
    final modifierRoll = _rollD10();

    // Roll for idea category (d10) - separate from word roll
    final category = IdeaCategory.fromRoll(_rollD10());
    final ideaRoll = _rollD10();

    return RandomEventResult.rolled(
      focusRoll: focusRoll,
      eventFocus: EventFocus.fromRoll(focusRoll),
      modifierRoll: modifierRoll,
      modifierWord: TableWord(modifierRoll),
      ideaRoll: ideaRoll,
      category: category,
      ideaWord: TableWord(ideaRoll),
    );
  }

  /// Generate just a modifier + idea pair (for Alter Scene).
  /// If category is specified, uses that category's word list.
  IdeaResult generateIdea({IdeaCategory? category}) {
    final modifierRoll = _rollD10();
    final ideaRoll = _rollD10();

    // Roll separately to determine category (1-3: Idea, 4-6: Event, 7-8: Person, 9-0: Object)
    final resolvedCategory = category ?? IdeaCategory.fromRoll(_rollD10());

    return IdeaResult(
      modifierRoll: modifierRoll,
      modifierWord: TableWord(modifierRoll),
      ideaRoll: ideaRoll,
      category: resolvedCategory,
      ideaWord: TableWord(ideaRoll),
    );
  }

  /// Generate a random event focus only (for Fate Check triggers).
  RandomEventFocusResult generateFocus() {
    final focusRoll = _rollD10();
    return RandomEventFocusResult(
      focusRoll: focusRoll,
      eventFocus: EventFocus.fromRoll(focusRoll),
    );
  }

  SingleTableResult _rollTable(RandomTable table) {
    final roll = _rollD10();
    return SingleTableResult(roll: roll, table: table, word: TableWord(roll));
  }

  /// Roll on the Modifier table only (d10).
  SingleTableResult rollModifier() => _rollTable(RandomTable.modifier);

  /// Roll on the Idea table only (d10).
  SingleTableResult rollIdea() => _rollTable(RandomTable.idea);

  /// Roll on the Event table only (d10).
  SingleTableResult rollEvent() => _rollTable(RandomTable.event);

  /// Roll on the Person table only (d10).
  SingleTableResult rollPerson() => _rollTable(RandomTable.person);

  /// Roll on the Object table only (d10).
  SingleTableResult rollObject() => _rollTable(RandomTable.object);

  /// Roll Modifier + Idea (2d10) - replaces Random Event in Simple mode.
  /// Also used when Next Scene is "Altered".
  IdeaResult rollModifierPlusIdea() =>
      generateIdea(category: IdeaCategory.idea);
}
