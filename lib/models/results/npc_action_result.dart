import '../../data/details_data.dart';
import '../../data/npc_action_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'details_result.dart';
import 'json_utils.dart';
import 'name_result.dart';
import 'next_scene_result.dart';
import 'random_event_result.dart';
import 'settlement_result.dart';

export '../../data/npc_action_data.dart' show NpcMotive, NpcFocusExpansion;

String _personality(Translations t, int row) => t.npcAction.personalities[row - 1];
String _need(Translations t, int row) => t.npcAction.needs[row - 1];

String _dualPersonality(Translations t, int primaryRow, int secondaryRow) =>
    t.npcAction.results.dualPersonality(
      primary: _personality(t, primaryRow),
      secondary: _personality(t, secondaryRow),
    );

/// "Very X" when both traits are the same, "X, yet Y" otherwise.
String _personalityDisplay(Translations t, int primaryRow, int? secondaryRow) {
  if (secondaryRow == null) return _personality(t, primaryRow);
  if (primaryRow == secondaryRow) {
    return t.npcAction.results.samePersonality(personality: _personality(t, primaryRow));
  }
  return _dualPersonality(t, primaryRow, secondaryRow);
}

String _propertyText(Translations t, PropertyResult property) =>
    t.npcAction.results.property(
      intensity: property.intensityName(t),
      property: property.propertyName(t),
    );

String _propertiesText(Translations t, PropertyResult first, PropertyResult second) =>
    t.npcAction.results.properties(
      first: _propertyText(t, first),
      second: _propertyText(t, second),
    );

String _colorText(Translations t, DetailResult color) =>
    '${color.emoji ?? ''} ${color.text(t)}';

String _profileTitle(Translations t, String title, NeedSkew? needSkew) {
  if (needSkew == null || needSkew == NeedSkew.none) return title;
  return t.npcAction.results.titleWithNeedSkew(title: title, skew: needSkew.label(t));
}

/// Row of a d10 NPC table from a stored roll or, in older sessions, from
/// English text.
int _storedRow(Object? roll, List<String> englishTable, Object? text, int fallback) {
  final row = roll is int ? roll : legacyRow(englishTable, text) ?? fallback;
  return row.clamp(1, npcTableRowCount);
}

List<String> _englishMotives() =>
    [for (final motive in NpcMotive.values) motive.label(AppLocale.en.translations)];

/// NPC Disposition determines the die size for Action/Combat tables.
/// Passive NPCs roll d6, Active NPCs roll d10.
enum NpcDisposition {
  passive,  // d6 - gravitates toward helpful actions
  active,   // d10 - full range of actions including combat
}

/// NPC Context determines the skew for Action table.
/// Active context = advantage, Passive context = disadvantage.
enum NpcContext {
  passive,  // Roll with disadvantage
  active,   // Roll with advantage
}

/// NPC Focus determines the die size for Combat table.
/// Passive focus = d6, Active focus = d10.
enum NpcFocus {
  passive,  // d6 - defensive/warning actions
  active,   // d10 - full combat actions
}

/// NPC Objective determines the skew for Combat table.
/// Defensive = disadvantage, Offensive = advantage.
enum NpcObjective {
  defensive,  // Roll with disadvantage
  offensive,  // Roll with advantage
}

/// NPC Need skew for Maslow's hierarchy.
/// Disadvantage = more primitive needs, Advantage = more complex needs.
enum NeedSkew {
  none,          // Straight roll
  primitive,     // Disadvantage - basic needs (sustenance, shelter, etc.)
  complex;       // Advantage - higher needs (status, recognition, fulfillment)

  String label(Translations t) {
    final s = t.npcAction.needSkews;
    return switch (this) {
      none => s.none,
      primitive => s.primitive,
      complex => s.complex,
    };
  }
}

/// NPC column types for action rolls.
enum NpcColumn {
  personality,
  need,
  motive,
  action,
  combat,
}

extension NpcColumnDisplay on NpcColumn {
  String label(Translations t) {
    final c = t.npcAction.columns;
    return switch (this) {
      NpcColumn.personality => c.personality,
      NpcColumn.need => c.need,
      NpcColumn.motive => c.motive,
      NpcColumn.action => c.action,
      NpcColumn.combat => c.combat,
    };
  }

  /// Text of a 1-based [row] of this column's table.
  String rowName(Translations t, int row) {
    final n = t.npcAction;
    return switch (this) {
      NpcColumn.personality => n.personalities[row - 1],
      NpcColumn.need => n.needs[row - 1],
      NpcColumn.motive => NpcMotive.fromRoll(row).label(t),
      NpcColumn.action => n.actions[row - 1],
      NpcColumn.combat => n.combatActions[row - 1],
    };
  }

  List<String> rows(Translations t) =>
      [for (var row = 1; row <= npcTableRowCount; row++) rowName(t, row)];
}

/// What an NPC motive of History or Focus rolled next.
///
/// A Focus entry in italics rolls once more ([expansion]): a word from
/// another generator's table, or a settlement name for Location.
class NpcMotiveFollowUp {
  final DetailResult? history;
  final FocusResult? focus;
  final NpcFocusExpansion? expansion;

  /// Die value of the expansion roll.
  final int? expansionRoll;

  /// Word rolled on the [expansion] table, e.g. "Noble" for Person.
  final TableWord? expansionWord;

  /// Settlement name rolled for a Location focus.
  final SettlementNameResult? locationName;

  /// Text from sessions saved before follow-ups were stored as results or
  /// rows. Shown as-is.
  final String? legacyHistory;
  final String? legacyFocus;
  final String? legacyExpanded;

  const NpcMotiveFollowUp({
    this.history,
    this.focus,
    this.expansion,
    this.expansionRoll,
    this.expansionWord,
    this.locationName,
    this.legacyHistory,
    this.legacyFocus,
    this.legacyExpanded,
  });

  bool get hasHistory => history != null || legacyHistory != null;
  bool get hasFocus => focus != null || legacyFocus != null;
  bool get isEmpty => !hasHistory && !hasFocus;

  List<int> get dice => [
        ...?history?.diceResults,
        ...?focus?.diceResults,
        if (expansionRoll case final roll?) roll,
      ];

  /// Expansion text, e.g. "Noble"; null without an expansion.
  String? expandedText(Translations t) {
    final table = expansion?.table(t);
    final word = expansionWord;
    if (table != null && word != null) return word.text(table);
    return locationName?.settlementName(t) ?? legacyExpanded;
  }

  /// "Backstory", "Person" or "Person → Noble"; null without a follow-up.
  String? text(Translations t) {
    final historyText = history?.text(t) ?? legacyHistory;
    if (historyText != null) return historyText;
    final focusText = focus?.focusText(t) ?? legacyFocus;
    if (focusText == null) return null;
    final expandedText = this.expandedText(t);
    if (expandedText == null) return focusText;
    return t.npcAction.results.followUp(from: focusText, to: expandedText);
  }

  /// The motive with its follow-up, e.g. "Focus → Person → Noble".
  String motiveText(Translations t, NpcMotive motive) {
    final followUp = text(t);
    if (followUp == null) return motive.label(t);
    return t.npcAction.results.followUp(from: motive.label(t), to: followUp);
  }

  Map<String, dynamic> toMetadata() {
    final en = AppLocale.en.translations;
    return {
      if (history != null) 'historyJson': history!.toJson(),
      if (focus != null) 'focusJson': focus!.toJson(),
      if (expansionWord?.row case final row?) 'focusExpansionRow': row,
      if (locationName != null) 'focusLocationNameJson': locationName!.toJson(),
      // English text is kept for older app versions reading this data.
      if (history?.text(en) ?? legacyHistory case final text?) 'history': text,
      if (focus?.focusText(en) ?? legacyFocus case final text?) 'focus': text,
      if (expansion != null) 'focusExpansionId': expansion!.name,
      if (expansionRoll != null) 'focusExpansionRoll': expansionRoll,
      if (expandedText(en) case final text?) 'focusExpanded': text,
    };
  }

  factory NpcMotiveFollowUp.fromMetadata(Map<String, dynamic> meta) {
    final historyJson = safeMap(meta['historyJson']);
    final focusJson = safeMap(meta['focusJson']);
    final locationJson = safeMap(meta['focusLocationNameJson']);
    final history = historyJson == null ? null : DetailResult.fromJson(historyJson);
    final focus = focusJson == null ? null : FocusResult.fromJson(focusJson);
    final sceneFocus = focus?.sceneFocus;
    final expansion =
        NpcFocusExpansion.parse(meta['focusExpansionId'] as String?) ??
            (sceneFocus == null ? null : NpcFocusExpansion.fromFocus(sceneFocus));
    final expansionRoll = meta['focusExpansionRoll'] as int?;
    final englishTable = expansion?.table(AppLocale.en.translations);
    final hasWord = meta['focusExpansionRow'] != null ||
        meta['focusExpanded'] != null ||
        expansionRoll != null;
    // Older sessions saved the English word, which wins over the roll.
    final expansionWord = englishTable == null || !hasWord
        ? null
        : TableWord.read(meta,
            rowKey: 'focusExpansionRow',
            textKey: 'focusExpanded',
            english: englishTable,
            roll: expansionRoll);
    final locationName = locationJson == null
        ? null
        : SettlementNameResult.fromJson(locationJson);
    return NpcMotiveFollowUp(
      history: history,
      focus: focus,
      expansion: expansion,
      expansionRoll: expansionRoll,
      expansionWord: expansionWord,
      locationName: locationName,
      legacyHistory: history == null ? meta['history'] as String? : null,
      legacyFocus: focus == null ? meta['focus'] as String? : null,
      legacyExpanded: expansionWord == null && locationName == null
          ? meta['focusExpanded'] as String?
          : null,
    );
  }
}

/// Result of a single NPC column roll.
class NpcActionResult extends RollResult {
  final NpcColumn column;

  /// Die value, which is also the 1-based row of the column's table.
  final int roll;
  final int? dieSize;
  final List<int>? allRolls;
  final NpcDisposition? disposition;
  final NpcContext? context;
  final NpcFocus? focus;
  final NpcObjective? objective;
  final NeedSkew? needSkew;

  NpcActionResult({
    required this.column,
    required this.roll,
    this.dieSize,
    this.allRolls,
    this.disposition,
    this.context,
    this.focus,
    this.objective,
    this.needSkew,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: _titleFor(AppLocale.en.translations, column, dieSize, disposition, context, focus, objective, needSkew),
          diceResults: allRolls ?? [roll],
          total: roll,
          interpretation: column.rowName(AppLocale.en.translations, roll),
          timestamp: timestamp,
          metadata: {
            'column': column.name,
            // English text is kept for older app versions reading this data.
            'result': column.rowName(AppLocale.en.translations, roll),
            'roll': roll,
            if (dieSize != null) 'dieSize': dieSize,
            if (disposition != null) 'disposition': disposition.name,
            if (context != null) 'context': context.name,
            if (focus != null) 'focus': focus.name,
            if (objective != null) 'objective': objective.name,
            if (needSkew != null) 'needSkew': needSkew.name,
            if (allRolls != null) 'allRolls': allRolls,
          },
        );

  @override
  String get className => 'NpcActionResult';

  @override
  String title(Translations t) =>
      _titleFor(t, column, dieSize, disposition, context, focus, objective, needSkew);

  @override
  String summary(Translations t) => resultName(t);

  String resultName(Translations t) => column.rowName(t, roll);

  factory NpcActionResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final column = NpcColumn.values.firstWhere(
      (e) => e.name == (meta['column'] as String),
      orElse: () => NpcColumn.action,
    );
    return NpcActionResult(
      column: column,
      roll: _storedRow(meta['roll'], column.rows(AppLocale.en.translations),
          meta['result'], diceResults.first),
      dieSize: meta['dieSize'] as int?,
      allRolls: (meta['allRolls'] as List?)?.cast<int>() ?? diceResults,
      disposition: meta['disposition'] != null
          ? NpcDisposition.values.firstWhere((e) => e.name == meta['disposition'])
          : null,
      context: meta['context'] != null
          ? NpcContext.values.firstWhere((e) => e.name == meta['context'])
          : null,
      focus: meta['focus'] != null
          ? NpcFocus.values.firstWhere((e) => e.name == meta['focus'])
          : null,
      objective: meta['objective'] != null
          ? NpcObjective.values.firstWhere((e) => e.name == meta['objective'])
          : null,
      needSkew: meta['needSkew'] != null
          ? NeedSkew.values.firstWhere((e) => e.name == meta['needSkew'])
          : null,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String _titleFor(
    Translations t,
    NpcColumn column,
    int? dieSize,
    NpcDisposition? disposition,
    NpcContext? context,
    NpcFocus? focus,
    NpcObjective? objective,
    NeedSkew? needSkew,
  ) {
    final r = t.npcAction.results;
    final base = r.columnTitle(column: column.label(t));
    final parts = <String>[
      if (dieSize != null) 'd$dieSize',
      if (disposition != null)
        disposition == NpcDisposition.passive ? r.passive : r.active,
      if (context != null) context == NpcContext.active ? '@+' : '@-',
      if (focus != null) focus == NpcFocus.passive ? r.passive : r.active,
      if (objective != null) objective == NpcObjective.offensive ? '@+' : '@-',
      if (needSkew != null && needSkew != NeedSkew.none) needSkew.label(t),
    ];

    if (parts.isEmpty) return base;
    return r.titleWithOptions(title: base, options: parts.join(' '));
  }

  @override
  String toString() => 'NPC ${column.name}: row $roll';
}

/// Result of a motive roll with automatic follow-up.
/// If motive is "History", includes the History table result.
/// If motive is "Focus", includes the Focus table result, and if that Focus
/// is italic (Monster/Event/Environment/Person/Location/Object), includes
/// the expanded value from the appropriate sub-table.
class MotiveWithFollowUpResult extends RollResult {
  /// Die value, which is also the motive row.
  final int roll;
  final NpcMotiveFollowUp followUp;

  MotiveWithFollowUpResult({
    required this.roll,
    this.followUp = const NpcMotiveFollowUp(),
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: AppLocale.en.translations.npcAction.results.motiveTitle,
          diceResults: [roll, ...followUp.dice],
          total: roll,
          interpretation: followUp.motiveText(AppLocale.en.translations, NpcMotive.fromRoll(roll)),
          timestamp: timestamp,
          metadata: {
            'column': 'motive',
            'roll': roll,
            // English text is kept for older app versions reading this data.
            'motive': NpcMotive.fromRoll(roll).label(AppLocale.en.translations),
            ...followUp.toMetadata(),
          },
        );

  @override
  String get className => 'MotiveWithFollowUpResult';

  NpcMotive get motive => NpcMotive.fromRoll(roll);

  @override
  String title(Translations t) => t.npcAction.results.motiveTitle;

  @override
  String summary(Translations t) => followUp.motiveText(t, motive);

  factory MotiveWithFollowUpResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return MotiveWithFollowUpResult(
      roll: _storedRow(meta['roll'], _englishMotives(), meta['motive'],
          (json['diceResults'] as List).first as int),
      followUp: NpcMotiveFollowUp.fromMetadata(meta),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  DetailResult? get historyResult => followUp.history;
  FocusResult? get focusResult => followUp.focus;
  int? get focusExpansionRoll => followUp.expansionRoll;

  /// Whether this result has a follow-up roll.
  bool get hasFollowUp => !followUp.isEmpty;

  /// The follow-up text (either history or focus result, with expansion if available).
  String? followUpText(Translations t) => followUp.text(t);

  @override
  String toString() => 'NPC Motive: ${motive.name}';
}

/// Result of generating a simple NPC profile.
/// Per instructions (page 128): Simple NPC includes just:
/// - 1 Personality trait
/// - Need
/// - Motive (with automatic expansion for History/Focus)
class SimpleNpcProfileResult extends RollResult {
  /// Die values, which are also the rows of their tables.
  final int personalityRoll;
  final int needRoll;
  final int motiveRoll;
  final NeedSkew? needSkew;
  final List<int>? needAllRolls;
  final NpcMotiveFollowUp followUp;

  /// [personality], [need] and [motive] are English text from sessions saved
  /// before rows were stored. When they match a table row, the row wins
  /// over the roll.
  factory SimpleNpcProfileResult({
    required int personalityRoll,
    String? personality,
    required int needRoll,
    String? need,
    required int motiveRoll,
    String? motive,
    NeedSkew? needSkew,
    List<int>? needAllRolls,
    NpcMotiveFollowUp followUp = const NpcMotiveFollowUp(),
    DateTime? timestamp,
  }) {
    final en = AppLocale.en.translations.npcAction;
    return SimpleNpcProfileResult._(
      personalityRoll: _storedRow(
          null, en.personalities, personality, personalityRoll),
      needRoll: _storedRow(null, en.needs, need, needRoll),
      motiveRoll: _storedRow(null, _englishMotives(), motive, motiveRoll),
      needSkew: needSkew,
      needAllRolls: needAllRolls,
      followUp: followUp,
      timestamp: timestamp,
    );
  }

  SimpleNpcProfileResult._({
    required this.personalityRoll,
    required this.needRoll,
    required this.motiveRoll,
    this.needSkew,
    this.needAllRolls,
    required this.followUp,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: _profileTitle(AppLocale.en.translations,
              AppLocale.en.translations.npcAction.results.simpleProfileTitle, needSkew),
          diceResults: [personalityRoll, needRoll, motiveRoll, ...followUp.dice],
          total: personalityRoll + needRoll + motiveRoll,
          interpretation: _summaryFor(AppLocale.en.translations, personalityRoll, needRoll, motiveRoll, followUp),
          timestamp: timestamp,
          metadata: {
            'personalityRoll': personalityRoll,
            'needRoll': needRoll,
            'motiveRoll': motiveRoll,
            // English text is kept for older app versions reading this data.
            'personality': _personality(AppLocale.en.translations, personalityRoll),
            'need': _need(AppLocale.en.translations, needRoll),
            'motive': NpcMotive.fromRoll(motiveRoll).label(AppLocale.en.translations),
            if (needSkew != null) 'needSkew': needSkew.name,
            if (needAllRolls != null) 'needAllRolls': needAllRolls,
            ...followUp.toMetadata(),
          },
        );

  static String _summaryFor(
    Translations t,
    int personalityRoll,
    int needRoll,
    int motiveRoll,
    NpcMotiveFollowUp followUp,
  ) =>
      t.npcAction.results.profile(
        personality: _personality(t, personalityRoll),
        need: _need(t, needRoll),
        motive: followUp.motiveText(t, NpcMotive.fromRoll(motiveRoll)),
      );

  @override
  String get className => 'SimpleNpcProfileResult';

  @override
  String title(Translations t) =>
      _profileTitle(t, t.npcAction.results.simpleProfileTitle, needSkew);

  @override
  String summary(Translations t) =>
      _summaryFor(t, personalityRoll, needRoll, motiveRoll, followUp);

  factory SimpleNpcProfileResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final en = AppLocale.en.translations.npcAction;
    return SimpleNpcProfileResult._(
      personalityRoll: _storedRow(meta['personalityRoll'], en.personalities,
          meta['personality'], diceResults[0]),
      needRoll: _storedRow(meta['needRoll'], en.needs, meta['need'], diceResults[1]),
      motiveRoll: _storedRow(
          meta['motiveRoll'], _englishMotives(), meta['motive'], diceResults[2]),
      needSkew: meta['needSkew'] != null
          ? NeedSkew.values.firstWhere((e) => e.name == meta['needSkew'])
          : null,
      needAllRolls: (meta['needAllRolls'] as List?)?.cast<int>(),
      followUp: NpcMotiveFollowUp.fromMetadata(meta),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  NpcMotive get motiveKind => NpcMotive.fromRoll(motiveRoll);

  String personalityName(Translations t) => _personality(t, personalityRoll);
  String needName(Translations t) => _need(t, needRoll);
  String motiveName(Translations t) => motiveKind.label(t);

  DetailResult? get historyResult => followUp.history;
  FocusResult? get focusResult => followUp.focus;
  int? get focusExpansionRoll => followUp.expansionRoll;

  /// Get the full motive display text (with expansion if available).
  String motiveDisplay(Translations t) => followUp.motiveText(t, motiveKind);

  @override
  String toString() =>
      'NPC Simple Profile: rows $personalityRoll/$needRoll/$motiveRoll';
}

/// Result of generating a full NPC profile.
/// Per instructions (page 128-129): Full NPC profile includes:
/// - 2 Personality traits (primary + secondary)
/// - Need (with optional skew)
/// - Motive (with automatic expansion for History/Focus)
/// - Color (1d10)
/// - Two Properties (1d10+1d6 each)
class NpcProfileResult extends RollResult {
  /// Die values, which are also the rows of their tables.
  final int primaryPersonalityRoll;
  final int secondaryPersonalityRoll;
  final int needRoll;
  final int motiveRoll;
  final NeedSkew? needSkew;
  final List<int>? needAllRolls;
  final NpcMotiveFollowUp followUp;
  /// Color (1d10)
  final DetailResult color;
  /// First property (1d10+1d6)
  final PropertyResult property1;
  /// Second property (1d10+1d6)
  final PropertyResult property2;

  NpcProfileResult({
    required this.primaryPersonalityRoll,
    required this.secondaryPersonalityRoll,
    required this.needRoll,
    required this.motiveRoll,
    this.needSkew,
    this.needAllRolls,
    this.followUp = const NpcMotiveFollowUp(),
    required this.color,
    required this.property1,
    required this.property2,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: _profileTitle(AppLocale.en.translations,
              AppLocale.en.translations.npcAction.results.fullProfileTitle, needSkew),
          diceResults: [
            primaryPersonalityRoll, secondaryPersonalityRoll, needRoll, motiveRoll,
            ...followUp.dice,
            color.roll,
            property1.propertyRoll, property1.intensityRoll,
            property2.propertyRoll, property2.intensityRoll,
          ],
          total: primaryPersonalityRoll + secondaryPersonalityRoll + needRoll + motiveRoll,
          interpretation: _summaryFor(
            AppLocale.en.translations, primaryPersonalityRoll, secondaryPersonalityRoll,
            needRoll, motiveRoll, followUp, color, property1, property2,
          ),
          timestamp: timestamp,
          metadata: {
            'primaryPersonalityRoll': primaryPersonalityRoll,
            'secondaryPersonalityRoll': secondaryPersonalityRoll,
            'needRoll': needRoll,
            'motiveRoll': motiveRoll,
            if (needSkew != null) 'needSkew': needSkew.name,
            if (needAllRolls != null) 'needAllRolls': needAllRolls,
            ...followUp.toMetadata(),
            'colorJson': color.toJson(),
            'property1Json': property1.toJson(),
            'property2Json': property2.toJson(),
            // English text is kept for older app versions reading this data.
            'primaryPersonality': _personality(AppLocale.en.translations, primaryPersonalityRoll),
            'secondaryPersonality': _personality(AppLocale.en.translations, secondaryPersonalityRoll),
            'need': _need(AppLocale.en.translations, needRoll),
            'motive': NpcMotive.fromRoll(motiveRoll).label(AppLocale.en.translations),
            'color': color.text(AppLocale.en.translations),
            'property1': _propertyText(AppLocale.en.translations, property1),
            'property2': _propertyText(AppLocale.en.translations, property2),
          },
        );

  static String _summaryFor(
    Translations t,
    int primaryRoll,
    int secondaryRoll,
    int needRoll,
    int motiveRoll,
    NpcMotiveFollowUp followUp,
    DetailResult color,
    PropertyResult prop1,
    PropertyResult prop2,
  ) {
    final profile = t.npcAction.results.profile(
      personality: _dualPersonality(t, primaryRoll, secondaryRoll),
      need: _need(t, needRoll),
      motive: followUp.motiveText(t, NpcMotive.fromRoll(motiveRoll)),
    );
    return '$profile\n${_colorText(t, color)}\n${_propertiesText(t, prop1, prop2)}';
  }

  @override
  String get className => 'NpcProfileResult';

  @override
  String title(Translations t) =>
      _profileTitle(t, t.npcAction.results.fullProfileTitle, needSkew);

  @override
  String summary(Translations t) => _summaryFor(
        t, primaryPersonalityRoll, secondaryPersonalityRoll, needRoll, motiveRoll,
        followUp, color, property1, property2,
      );

  factory NpcProfileResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final en = AppLocale.en.translations.npcAction;
    final colorJson = safeMap(meta['colorJson']);
    final prop1Json = safeMap(meta['property1Json']);
    final prop2Json = safeMap(meta['property2Json']);

    return NpcProfileResult(
      // The oldest sessions stored a single personality.
      primaryPersonalityRoll: _storedRow(
          meta['primaryPersonalityRoll'] ?? meta['personalityRoll'],
          en.personalities,
          meta['primaryPersonality'] ?? meta['personality'],
          diceResults[0]),
      secondaryPersonalityRoll: _storedRow(meta['secondaryPersonalityRoll'],
          en.personalities, meta['secondaryPersonality'], diceResults[1]),
      needRoll: _storedRow(meta['needRoll'], en.needs, meta['need'], diceResults[2]),
      motiveRoll: _storedRow(
          meta['motiveRoll'], _englishMotives(), meta['motive'], diceResults[3]),
      needSkew: meta['needSkew'] != null
          ? NeedSkew.values.firstWhere((e) => e.name == meta['needSkew'])
          : null,
      needAllRolls: (meta['needAllRolls'] as List?)?.cast<int>(),
      followUp: NpcMotiveFollowUp.fromMetadata(meta),
      color: colorJson != null
          ? DetailResult.fromJson(colorJson)
          : _legacyColor(diceResults, meta['color'] as String?),
      property1: prop1Json != null
          ? PropertyResult.fromJson(prop1Json)
          : _legacyProperty(diceResults, 1),
      property2: prop2Json != null
          ? PropertyResult.fromJson(prop2Json)
          : _legacyProperty(diceResults, 3),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  // Sessions saved before color and properties were stored as results end
  // diceResults with the color roll, then property and intensity rolls for
  // each property. Rolls equal table rows.
  static List<int>? _legacyTail(List<int> diceResults) {
    if (diceResults.length < 9) return null;
    final tail = diceResults.sublist(diceResults.length - 5);
    final valid = tail[0] >= 1 && tail[0] <= 10 &&
        tail[1] >= 1 && tail[1] <= 10 && tail[2] >= 1 && tail[2] <= 6 &&
        tail[3] >= 1 && tail[3] <= 10 && tail[4] >= 1 && tail[4] <= 6;
    return valid ? tail : null;
  }

  static DetailResult _legacyColor(List<int> diceResults, String? text) {
    final tail = _legacyTail(diceResults);
    if (tail == null) {
      return DetailResult(
          detailType: DetailType.color, roll: 0, result: text ?? 'Unknown');
    }
    return DetailResult(
      detailType: DetailType.color,
      roll: tail[0],
      row: tail[0],
      emoji: colorEmoji[tail[0] - 1],
    );
  }

  static PropertyResult _legacyProperty(List<int> diceResults, int offset) {
    final tail = _legacyTail(diceResults);
    if (tail == null) {
      return PropertyResult(propertyRoll: 0, intensityRoll: 1, property: 'Unknown');
    }
    return PropertyResult(
      propertyRoll: tail[offset],
      row: tail[offset],
      intensityRoll: tail[offset + 1],
    );
  }

  NpcMotive get motive => NpcMotive.fromRoll(motiveRoll);

  String primaryPersonalityName(Translations t) => _personality(t, primaryPersonalityRoll);
  String secondaryPersonalityName(Translations t) => _personality(t, secondaryPersonalityRoll);
  String needName(Translations t) => _need(t, needRoll);

  DetailResult? get historyResult => followUp.history;
  FocusResult? get focusResult => followUp.focus;
  int? get focusExpansionRoll => followUp.expansionRoll;

  /// "Very X" when both personalities are the same, "X, yet Y" otherwise.
  String personalityDisplay(Translations t) =>
      _personalityDisplay(t, primaryPersonalityRoll, secondaryPersonalityRoll);

  /// Get the full motive display text (with expansion if available).
  String motiveDisplay(Translations t) => followUp.motiveText(t, motive);

  /// Get properties display text.
  String propertiesDisplay(Translations t) => _propertiesText(t, property1, property2);

  @override
  String toString() =>
      'NPC Full Profile: rows $primaryPersonalityRoll+$secondaryPersonalityRoll/$needRoll/$motiveRoll';
}

/// Result of rolling dual personality traits.
/// Per instructions: "You can optionally give them a secondary personality trait."
/// Example: "Confident, yet Reserved"
class DualPersonalityResult extends RollResult {
  /// Die values, which are also personality rows.
  final int primaryRoll;
  final int secondaryRoll;

  DualPersonalityResult({
    required this.primaryRoll,
    required this.secondaryRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: AppLocale.en.translations.npcAction.results.dualPersonalityTitle,
          diceResults: [primaryRoll, secondaryRoll],
          total: primaryRoll + secondaryRoll,
          interpretation: _dualPersonality(AppLocale.en.translations, primaryRoll, secondaryRoll),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'primary': _personality(AppLocale.en.translations, primaryRoll),
            'secondary': _personality(AppLocale.en.translations, secondaryRoll),
          },
        );

  @override
  String get className => 'DualPersonalityResult';

  @override
  String title(Translations t) => t.npcAction.results.dualPersonalityTitle;

  @override
  String summary(Translations t) => _dualPersonality(t, primaryRoll, secondaryRoll);

  String primaryName(Translations t) => _personality(t, primaryRoll);
  String secondaryName(Translations t) => _personality(t, secondaryRoll);

  factory DualPersonalityResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final en = AppLocale.en.translations.npcAction;
    return DualPersonalityResult(
      primaryRoll: _storedRow(diceResults[0], en.personalities, meta['primary'], 1),
      secondaryRoll: _storedRow(diceResults[1], en.personalities, meta['secondary'], 1),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Personality: rows $primaryRoll, $secondaryRoll';
}

/// Result of generating a complex NPC.
/// Per instructions (page 128-129): Complex NPCs include:
/// - Name (optional)
/// - 2 Personality traits (primary + optional secondary)
/// - Need (with advantage for people, disadvantage for monsters)
/// - Motive (with automatic expansion for History/Focus)
/// - Color (1d10)
/// - Two Properties (1d10+1d6 each)
class ComplexNpcResult extends RollResult {
  final NameResult? name;

  /// Die values, which are also the rows of their tables.
  final int primaryPersonalityRoll;
  final int? secondaryPersonalityRoll;
  final int needRoll;
  final NeedSkew needSkew;
  final List<int> needAllRolls;
  final int motiveRoll;
  final NpcMotiveFollowUp followUp;
  final DetailResult color;
  final PropertyResult property1;
  final PropertyResult property2;

  ComplexNpcResult({
    this.name,
    required this.primaryPersonalityRoll,
    this.secondaryPersonalityRoll,
    required this.needRoll,
    required this.needSkew,
    required this.needAllRolls,
    required this.motiveRoll,
    this.followUp = const NpcMotiveFollowUp(),
    required this.color,
    required this.property1,
    required this.property2,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: AppLocale.en.translations.npcAction.results.complexTitle,
          diceResults: [
            if (name != null) ...name.diceResults,
            primaryPersonalityRoll,
            if (secondaryPersonalityRoll != null) secondaryPersonalityRoll,
            ...needAllRolls,
            motiveRoll,
            ...followUp.dice,
            color.roll,
            property1.propertyRoll, property1.intensityRoll,
            property2.propertyRoll, property2.intensityRoll,
          ],
          total: primaryPersonalityRoll + needRoll + motiveRoll,
          interpretation: _summaryFor(
            AppLocale.en.translations, name, primaryPersonalityRoll, secondaryPersonalityRoll,
            needRoll, motiveRoll, followUp, color, property1, property2,
          ),
          timestamp: timestamp,
          metadata: {
            if (name != null) 'nameJson': name.toJson(),
            'primaryPersonalityRoll': primaryPersonalityRoll,
            if (secondaryPersonalityRoll != null) 'secondaryPersonalityRoll': secondaryPersonalityRoll,
            'needRoll': needRoll,
            'needSkew': needSkew.name,
            'needAllRolls': needAllRolls,
            'motiveRoll': motiveRoll,
            ...followUp.toMetadata(),
            'colorJson': color.toJson(),
            'property1Json': property1.toJson(),
            'property2Json': property2.toJson(),
            // English text is kept for older app versions reading this data.
            'primaryPersonality': _personality(AppLocale.en.translations, primaryPersonalityRoll),
            if (secondaryPersonalityRoll != null)
              'secondaryPersonality': _personality(AppLocale.en.translations, secondaryPersonalityRoll),
            'need': _need(AppLocale.en.translations, needRoll),
            'motive': NpcMotive.fromRoll(motiveRoll).label(AppLocale.en.translations),
          },
        );

  static String _summaryFor(
    Translations t,
    NameResult? name,
    int primaryRoll,
    int? secondaryRoll,
    int needRoll,
    int motiveRoll,
    NpcMotiveFollowUp followUp,
    DetailResult color,
    PropertyResult prop1,
    PropertyResult prop2,
  ) {
    final r = t.npcAction.results;
    var profile = r.profile(
      personality: secondaryRoll != null
          ? _dualPersonality(t, primaryRoll, secondaryRoll)
          : _personality(t, primaryRoll),
      need: _need(t, needRoll),
      motive: followUp.motiveText(t, NpcMotive.fromRoll(motiveRoll)),
    );
    if (name != null) profile = r.namedProfile(name: name.nameText(t), profile: profile);
    return '$profile\n${_colorText(t, color)}\n${_propertiesText(t, prop1, prop2)}';
  }

  @override
  String get className => 'ComplexNpcResult';

  @override
  String title(Translations t) => t.npcAction.results.complexTitle;

  @override
  String summary(Translations t) => _summaryFor(
        t, name, primaryPersonalityRoll, secondaryPersonalityRoll, needRoll,
        motiveRoll, followUp, color, property1, property2,
      );

  NpcMotive get motive => NpcMotive.fromRoll(motiveRoll);

  String primaryPersonalityName(Translations t) => _personality(t, primaryPersonalityRoll);

  String? secondaryPersonalityName(Translations t) {
    final row = secondaryPersonalityRoll;
    return row == null ? null : _personality(t, row);
  }

  String needName(Translations t) => _need(t, needRoll);

  DetailResult? get historyResult => followUp.history;
  FocusResult? get focusResult => followUp.focus;
  int? get focusExpansionRoll => followUp.expansionRoll;

  /// "Very X" when both personalities are the same, "X, yet Y" otherwise.
  String personalityDisplay(Translations t) =>
      _personalityDisplay(t, primaryPersonalityRoll, secondaryPersonalityRoll);

  /// Get the full motive display text (with expansion if available).
  String motiveDisplay(Translations t) => followUp.motiveText(t, motive);

  /// Get properties display text.
  String propertiesDisplay(Translations t) => _propertiesText(t, property1, property2);

  factory ComplexNpcResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations.npcAction;

    // Safely cast nested Maps (JSON may return Map<dynamic, dynamic>)
    final nameJson = safeMap(meta['nameJson']);
    final colorJson = requireMap(meta['colorJson'], 'colorJson');
    final prop1Json = requireMap(meta['property1Json'], 'property1Json');
    final prop2Json = requireMap(meta['property2Json'], 'property2Json');
    final secondaryRoll = meta['secondaryPersonalityRoll'] as int? ??
        legacyRow(en.personalities, meta['secondaryPersonality']);

    return ComplexNpcResult(
      name: nameJson != null ? NameResult.fromJson(nameJson) : null,
      primaryPersonalityRoll: _storedRow(meta['primaryPersonalityRoll'],
          en.personalities, meta['primaryPersonality'], 1),
      secondaryPersonalityRoll:
          secondaryRoll?.clamp(1, npcTableRowCount),
      needRoll: _storedRow(meta['needRoll'], en.needs, meta['need'], 1),
      needSkew: NeedSkew.values.byName(meta['needSkew'] as String),
      needAllRolls: safeIntListOrEmpty(meta['needAllRolls']),
      motiveRoll: _storedRow(meta['motiveRoll'], _englishMotives(), meta['motive'], 1),
      followUp: NpcMotiveFollowUp.fromMetadata(meta),
      color: DetailResult.fromJson(colorJson),
      property1: PropertyResult.fromJson(prop1Json),
      property2: PropertyResult.fromJson(prop2Json),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    if (name != null) {
      buffer.writeln('Name: ${name!.name}');
    }
    buffer.writeln('Personality rows: $primaryPersonalityRoll, $secondaryPersonalityRoll');
    buffer.writeln('Need row: $needRoll (${needSkew.name})');
    buffer.writeln('Motive: ${motive.name}');
    return buffer.toString().trim();
  }
}
