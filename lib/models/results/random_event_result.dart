import '../../data/random_event_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';

export '../../data/random_event_data.dart'
    show EventFocus, EventFocusAction, IdeaCategory, RandomTable;

/// A word rolled on a table.
///
/// Sessions saved before localization store the English word. When it
/// matches no row of the table, the text is kept and shown as-is.
class TableWord {
  /// 1-based table row, or null when only [legacyText] is known.
  final int? row;
  final String? legacyText;

  const TableWord(int this.row) : legacyText = null;
  const TableWord._legacy(String this.legacyText) : row = null;

  /// The word in [table], which must be the table this word was rolled on.
  String text(List<String> table) => legacyText ?? table[row! - 1];

  /// Finds [text] in the [english] table; falls back to [roll] when there
  /// is no text.
  factory TableWord.fromEnglish(List<String> english, Object? text,
      {int? roll}) {
    final row = legacyRow(english, text);
    if (row != null) return TableWord(row);
    if (text is String) return TableWord._legacy(text);
    if (roll != null && roll >= 1 && roll <= english.length) {
      return TableWord(roll);
    }
    return const TableWord._legacy('');
  }

  /// Reads a word saved as a row under [rowKey]. Older sessions saved the
  /// English word under [textKey].
  factory TableWord.read(
    Map<String, dynamic> meta, {
    required String rowKey,
    required String textKey,
    required List<String> english,
    int? roll,
  }) {
    final row = meta[rowKey];
    if (row is int && row >= 1 && row <= english.length) return TableWord(row);
    return TableWord.fromEnglish(english, meta[textKey], roll: roll);
  }
}

String _phrase(Translations t, String modifier, String idea) =>
    t.randomEvent.phrase(modifier: modifier, idea: idea);

/// Result of a Random Event generation.
class RandomEventResult extends RollResult {
  final int focusRoll;
  final EventFocus eventFocus;
  final int modifierRoll;
  final TableWord modifierWord;
  final int ideaRoll;
  final IdeaCategory category;
  final TableWord ideaWord;

  /// Builds a result from English table text.
  ///
  /// Fate Check saves its random event as English text and restores it
  /// through this constructor. English until Fate Check is localized.
  factory RandomEventResult({
    required int focusRoll,
    required String focus,
    required int modifierRoll,
    required String modifier,
    required int ideaRoll,
    required String idea,
    String? ideaCategory,
    DateTime? timestamp,
  }) {
    final en = AppLocale.en.translations;
    // Fate Check doesn't save the category: find the table holding the word.
    final category = IdeaCategory.parse(legacyLabel: ideaCategory) ??
        IdeaCategory.values.firstWhere(
          (c) => c.words(en).contains(idea),
          orElse: () => IdeaCategory.idea,
        );
    return RandomEventResult.rolled(
      focusRoll: focusRoll,
      eventFocus: EventFocus.parse(legacyLabel: focus) ??
          EventFocus.fromRoll(focusRoll.clamp(1, randomEventRowCount)),
      modifierRoll: modifierRoll,
      modifierWord: TableWord.fromEnglish(en.randomEvent.modifiers, modifier,
          roll: modifierRoll),
      ideaRoll: ideaRoll,
      category: category,
      ideaWord:
          TableWord.fromEnglish(category.words(en), idea, roll: ideaRoll),
      timestamp: timestamp,
    );
  }

  RandomEventResult.rolled({
    required this.focusRoll,
    required this.eventFocus,
    required this.modifierRoll,
    required this.modifierWord,
    required this.ideaRoll,
    this.category = IdeaCategory.idea,
    required this.ideaWord,
    DateTime? timestamp,
  }) : super(
          type: RollType.randomEvent,
          description: AppLocale.en.translations.randomEvent.results.eventTitle,
          diceResults: [focusRoll, modifierRoll, ideaRoll],
          total: focusRoll + modifierRoll + ideaRoll,
          interpretation: _event(AppLocale.en.translations, eventFocus,
              modifierWord, category, ideaWord),
          timestamp: timestamp,
          metadata: {
            'focusId': eventFocus.name,
            'focusRoll': focusRoll,
            if (modifierWord.row != null) 'modifierRow': modifierWord.row,
            'modifierRoll': modifierRoll,
            'categoryId': category.name,
            if (ideaWord.row != null) 'ideaRow': ideaWord.row,
            'ideaRoll': ideaRoll,
            // English text is kept for older app versions reading this data.
            'focus': eventFocus.label(AppLocale.en.translations),
            'modifier': modifierWord
                .text(AppLocale.en.translations.randomEvent.modifiers),
            'idea': ideaWord.text(category.words(AppLocale.en.translations)),
            'ideaCategory': category.label(AppLocale.en.translations),
          },
        );

  static String _event(Translations t, EventFocus focus, TableWord modifier,
      IdeaCategory category, TableWord idea) {
    return t.randomEvent.results.event(
      focus: focus.label(t),
      phrase: _phrase(
          t, modifier.text(t.randomEvent.modifiers), idea.text(category.words(t))),
    );
  }

  @override
  String get className => 'RandomEventResult';

  @override
  String title(Translations t) => t.randomEvent.results.eventTitle;

  @override
  String summary(Translations t) =>
      _event(t, eventFocus, modifierWord, category, ideaWord);

  String modifierText(Translations t) =>
      modifierWord.text(t.randomEvent.modifiers);

  String ideaText(Translations t) => ideaWord.text(category.words(t));

  /// Modifier + Idea pair, e.g. "Strange Resource".
  String phrase(Translations t) => _phrase(t, modifierText(t), ideaText(t));

  // English until Fate Check is localized: it shows and saves these.
  String get focus => eventFocus.label(AppLocale.en.translations);
  String get modifier => modifierText(AppLocale.en.translations);
  String get idea => ideaText(AppLocale.en.translations);

  factory RandomEventResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations;
    final focusRoll =
        meta['focusRoll'] as int? ?? (json['diceResults'] as List).first as int;
    final modifierRoll = meta['modifierRoll'] as int? ?? 0;
    final ideaRoll = meta['ideaRoll'] as int? ?? 0;
    final category = IdeaCategory.parse(
          name: meta['categoryId'] as String?,
          legacyLabel: meta['ideaCategory'] as String?,
        ) ??
        IdeaCategory.idea;
    return RandomEventResult.rolled(
      focusRoll: focusRoll,
      eventFocus: EventFocus.parse(
            name: meta['focusId'] as String?,
            legacyLabel: meta['focus'] as String?,
          ) ??
          EventFocus.fromRoll(focusRoll.clamp(1, randomEventRowCount)),
      modifierRoll: modifierRoll,
      modifierWord: TableWord.read(meta,
          rowKey: 'modifierRow',
          textKey: 'modifier',
          english: en.randomEvent.modifiers,
          roll: modifierRoll),
      ideaRoll: ideaRoll,
      category: category,
      ideaWord: TableWord.read(meta,
          rowKey: 'ideaRow',
          textKey: 'idea',
          english: category.words(en),
          roll: ideaRoll),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Random Event: ${eventFocus.name} - '
      'modifier ${modifierWord.row}, ${category.name} ${ideaWord.row}';
}

/// Result of an Idea generation (modifier + idea).
class IdeaResult extends RollResult {
  final int modifierRoll;
  final TableWord modifierWord;
  final int ideaRoll;
  final IdeaCategory category;
  final TableWord ideaWord;

  IdeaResult({
    required this.modifierRoll,
    required this.modifierWord,
    required this.ideaRoll,
    required this.category,
    required this.ideaWord,
    DateTime? timestamp,
  }) : super(
          type: RollType.randomEvent,
          description: category.label(AppLocale.en.translations),
          diceResults: [modifierRoll, ideaRoll],
          total: modifierRoll + ideaRoll,
          interpretation: _phrase(
            AppLocale.en.translations,
            modifierWord.text(AppLocale.en.translations.randomEvent.modifiers),
            ideaWord.text(category.words(AppLocale.en.translations)),
          ),
          timestamp: timestamp,
          metadata: {
            if (modifierWord.row != null) 'modifierRow': modifierWord.row,
            'modifierRoll': modifierRoll,
            'categoryId': category.name,
            if (ideaWord.row != null) 'ideaRow': ideaWord.row,
            'ideaRoll': ideaRoll,
            // English text is kept for older app versions reading this data.
            'modifier': modifierWord
                .text(AppLocale.en.translations.randomEvent.modifiers),
            'idea': ideaWord.text(category.words(AppLocale.en.translations)),
            'ideaCategory': category.label(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'IdeaResult';

  @override
  String title(Translations t) => category.label(t);

  @override
  String summary(Translations t) => phrase(t);

  String modifierText(Translations t) =>
      modifierWord.text(t.randomEvent.modifiers);

  String ideaText(Translations t) => ideaWord.text(category.words(t));

  /// Modifier + Idea pair, e.g. "Strange Resource".
  String phrase(Translations t) => _phrase(t, modifierText(t), ideaText(t));

  factory IdeaResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations;
    final modifierRoll = meta['modifierRoll'] as int? ?? 0;
    final ideaRoll = meta['ideaRoll'] as int? ?? 0;
    final category = IdeaCategory.parse(
          name: meta['categoryId'] as String?,
          legacyLabel: meta['ideaCategory'] as String?,
        ) ??
        IdeaCategory.idea;
    return IdeaResult(
      modifierRoll: modifierRoll,
      modifierWord: TableWord.read(meta,
          rowKey: 'modifierRow',
          textKey: 'modifier',
          english: en.randomEvent.modifiers,
          roll: modifierRoll),
      ideaRoll: ideaRoll,
      category: category,
      ideaWord: TableWord.read(meta,
          rowKey: 'ideaRow',
          textKey: 'idea',
          english: category.words(en),
          roll: ideaRoll),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      '${category.name}: modifier ${modifierWord.row}, idea ${ideaWord.row}';
}

/// Result of a Random Event Focus generation (for Fate Check triggers).
class RandomEventFocusResult extends RollResult {
  final int focusRoll;
  final EventFocus eventFocus;

  RandomEventFocusResult({
    required this.focusRoll,
    required this.eventFocus,
    DateTime? timestamp,
  }) : super(
          type: RollType.randomEvent,
          description: AppLocale.en.translations.randomEvent.results.focusTitle,
          diceResults: [focusRoll],
          total: focusRoll,
          interpretation: eventFocus.label(AppLocale.en.translations),
          timestamp: timestamp,
          metadata: {
            'focusId': eventFocus.name,
            'focusRoll': focusRoll,
            // English text is kept for older app versions reading this data.
            'focus': eventFocus.label(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'RandomEventFocusResult';

  @override
  String title(Translations t) => t.randomEvent.results.focusTitle;

  @override
  String summary(Translations t) => eventFocus.label(t);

  factory RandomEventFocusResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final focusRoll =
        meta['focusRoll'] as int? ?? (json['diceResults'] as List).first as int;
    return RandomEventFocusResult(
      focusRoll: focusRoll,
      eventFocus: EventFocus.parse(
            name: meta['focusId'] as String?,
            legacyLabel: meta['focus'] as String?,
          ) ??
          EventFocus.fromRoll(focusRoll.clamp(1, randomEventRowCount)),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Random Event: ${eventFocus.name}';
}

/// Result of rolling on a single table (Modifier, Idea, Event, Person, or Object).
class SingleTableResult extends RollResult {
  final int roll;
  final RandomTable table;
  final TableWord word;

  SingleTableResult({
    required this.roll,
    required this.table,
    required this.word,
    DateTime? timestamp,
  }) : super(
          type: RollType.randomEvent,
          description: table.label(AppLocale.en.translations),
          diceResults: [roll],
          total: roll,
          interpretation: word.text(table.words(AppLocale.en.translations)),
          timestamp: timestamp,
          metadata: {
            'tableId': table.name,
            if (word.row != null) 'row': word.row,
            'roll': roll,
            // English text is kept for older app versions reading this data.
            'tableName': table.label(AppLocale.en.translations),
            'result': word.text(table.words(AppLocale.en.translations)),
          },
        );

  @override
  String get className => 'SingleTableResult';

  @override
  String title(Translations t) => table.label(t);

  @override
  String summary(Translations t) => resultText(t);

  String resultText(Translations t) => word.text(table.words(t));

  // English until Settlement is localized: it builds establishment names
  // from the rolled object.
  String get result => resultText(AppLocale.en.translations);

  factory SingleTableResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final roll = meta['roll'] as int? ?? (json['diceResults'] as List).first as int;
    final table = RandomTable.parse(
          name: meta['tableId'] as String?,
          legacyLabel: meta['tableName'] as String?,
        ) ??
        RandomTable.modifier;
    return SingleTableResult(
      roll: roll,
      table: table,
      word: TableWord.read(meta,
          rowKey: 'row',
          textKey: 'result',
          english: table.words(AppLocale.en.translations),
          roll: roll),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => '${table.name}: row ${word.row}';
}
