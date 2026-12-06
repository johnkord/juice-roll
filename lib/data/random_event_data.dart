/// Static table data for Random Event generator.
/// Extracted from random_event.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/randomEvent.i18n.json.
/// This file keeps the table structure: which rolls pick which table.
///
/// Reference: random-event-challenge.md and random-tables.md
library;

import '../i18n/strings.g.dart';

/// Rows in every Random Event table (d10, 0 is row 10).
const int randomEventRowCount = 10;

/// Random Event focus table (d10), in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum EventFocus {
  advanceTime,
  closeThread,
  convergeThread,
  divergeThread,
  immersion,
  keyedEvent,
  newCharacter,
  npcAction,
  plotArmor,
  remoteEvent;

  /// Focus for a d10 roll (1-10).
  static EventFocus fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final f = t.randomEvent.focuses;
    return switch (this) {
      advanceTime => f.advanceTime,
      closeThread => f.closeThread,
      convergeThread => f.convergeThread,
      divergeThread => f.divergeThread,
      immersion => f.immersion,
      keyedEvent => f.keyedEvent,
      newCharacter => f.newCharacter,
      npcAction => f.npcAction,
      plotArmor => f.plotArmor,
      remoteEvent => f.remoteEvent,
    };
  }

  /// How to interpret and use this focus.
  /// Reference: Juice Oracle instructions - Random Event section.
  String description(Translations t) {
    final d = t.randomEvent.focusDescriptions;
    return switch (this) {
      advanceTime => d.advanceTime,
      closeThread => d.closeThread,
      convergeThread => d.convergeThread,
      divergeThread => d.divergeThread,
      immersion => d.immersion,
      keyedEvent => d.keyedEvent,
      newCharacter => d.newCharacter,
      npcAction => d.npcAction,
      plotArmor => d.plotArmor,
      remoteEvent => d.remoteEvent,
    };
  }

  /// A question that guides interpretation.
  String prompt(Translations t) {
    final p = t.randomEvent.focusPrompts;
    return switch (this) {
      advanceTime => p.advanceTime,
      closeThread => p.closeThread,
      convergeThread => p.convergeThread,
      divergeThread => p.divergeThread,
      immersion => p.immersion,
      keyedEvent => p.keyedEvent,
      newCharacter => p.newCharacter,
      npcAction => p.npcAction,
      plotArmor => p.plotArmor,
      remoteEvent => p.remoteEvent,
    };
  }

  /// Deeper context beyond [description].
  String extendedGuidance(Translations t) {
    final g = t.randomEvent.focusGuidance;
    return switch (this) {
      advanceTime => g.advanceTime,
      closeThread => g.closeThread,
      convergeThread => g.convergeThread,
      divergeThread => g.divergeThread,
      immersion => g.immersion,
      keyedEvent => g.keyedEvent,
      newCharacter => g.newCharacter,
      npcAction => g.npcAction,
      plotArmor => g.plotArmor,
      remoteEvent => g.remoteEvent,
    };
  }

  /// Suggested follow-up actions. Plot Armor needs none: the problem is solved.
  List<EventFocusAction> actions(Translations t) {
    final a = t.randomEvent.actions;
    final h = t.randomEvent.actionHints;
    return switch (this) {
      advanceTime => [
          EventFocusAction('weather', a.weather, h.advanceTime.weather),
          EventFocusAction('news', a.news, h.advanceTime.news),
        ],
      closeThread => [
          EventFocusAction('threadList', a.threadList, h.closeThread.threadList),
          EventFocusAction('discoverMeaning', a.discoverMeaning,
              h.closeThread.discoverMeaning),
        ],
      convergeThread => [
          EventFocusAction(
              'threadList', a.threadList, h.convergeThread.threadList),
          EventFocusAction('discoverMeaning', a.discoverMeaning,
              h.convergeThread.discoverMeaning),
        ],
      divergeThread => [
          EventFocusAction(
              'threadList', a.threadList, h.divergeThread.threadList),
          EventFocusAction('discoverMeaning', a.discoverMeaning,
              h.divergeThread.discoverMeaning),
        ],
      immersion => [
          EventFocusAction('immersion', a.immersion, h.immersion.immersion),
        ],
      keyedEvent => [
          EventFocusAction(
              'keyedEventList', a.keyedEventList, h.keyedEvent.keyedEventList),
          EventFocusAction('plotPoint', a.plotPoint, h.keyedEvent.plotPoint),
        ],
      newCharacter => [
          EventFocusAction('npc', a.npc, h.newCharacter.npc),
          EventFocusAction('name', a.name, h.newCharacter.name),
        ],
      npcAction => [
          EventFocusAction(
              'characterList', a.characterList, h.npcAction.characterList),
          EventFocusAction('npcAction', a.npcAction, h.npcAction.npcAction),
          EventFocusAction('companion', a.companion, h.npcAction.companion),
        ],
      plotArmor => const [],
      remoteEvent => [
          EventFocusAction(
              'locationList', a.locationList, h.remoteEvent.locationList),
          EventFocusAction(
              'locationGrid', a.locationGrid, h.remoteEvent.locationGrid),
          EventFocusAction('discoverMeaning', a.discoverMeaning,
              h.remoteEvent.discoverMeaning),
        ],
    };
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before focuses were stored by name.
  static EventFocus? parse({String? name, String? legacyLabel}) {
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

/// Represents a suggested follow-up action for an event focus.
class EventFocusAction {
  final String id;
  final String label;
  final String hint;

  const EventFocusAction(this.id, this.label, this.hint);
}

/// Random Event word tables (d10 each).
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum RandomTable {
  modifier,
  idea,
  event,
  person,
  object;

  String label(Translations t) {
    final l = t.randomEvent.tables;
    return switch (this) {
      modifier => l.modifier,
      idea => l.idea,
      event => l.event,
      person => l.person,
      object => l.object,
    };
  }

  List<String> words(Translations t) {
    final r = t.randomEvent;
    return switch (this) {
      modifier => r.modifiers,
      idea => r.ideas,
      event => r.events,
      person => r.people,
      object => r.objects,
    };
  }

  static RandomTable? parse({String? name, String? legacyLabel}) {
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

/// Category of the second word in a Modifier + Idea pair.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum IdeaCategory {
  idea, // 1-3 on d10
  event, // 4-6 on d10
  person, // 7-8 on d10
  object; // 9-0 on d10

  /// Category for a d10 roll.
  static IdeaCategory fromRoll(int roll) {
    if (roll <= 3) return idea;
    if (roll <= 6) return event;
    if (roll <= 8) return person;
    return object;
  }

  /// The table the word is rolled on.
  RandomTable get table => switch (this) {
        idea => RandomTable.idea,
        event => RandomTable.event,
        person => RandomTable.person,
        object => RandomTable.object,
      };

  String label(Translations t) => table.label(t);

  List<String> words(Translations t) => table.words(t);

  /// What this category represents.
  String description(Translations t) {
    final d = t.randomEvent.categoryDescriptions;
    return switch (this) {
      idea => d.idea,
      event => d.event,
      person => d.person,
      object => d.object,
    };
  }

  /// d10 range and probability.
  String get range => switch (this) {
        idea => '1-3 (30%)',
        event => '4-6 (30%)',
        person => '7-8 (20%)',
        object => '9-0 (20%)',
      };

  static IdeaCategory? parse({String? name, String? legacyLabel}) {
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
