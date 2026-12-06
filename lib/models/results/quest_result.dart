import '../../data/quest_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'dungeon_result.dart';
import 'json_utils.dart';
import 'settlement_result.dart';

export '../../data/quest_data.dart'
    show QuestExpansion, QuestFocus, QuestLocation;

/// Result of a Quest generation.
/// Generates full quest descriptions with objective, description, focus,
/// preposition, and location components. Some components can be expanded
/// with sub-table references.
///
/// Each roll is also the table row (1-10).
class QuestResult extends RollResult {
  final int objectiveRoll;
  final int descriptionRoll;

  /// Row of the table an italic entry rolls on. See [_subText].
  final int? descriptionSubRoll;
  final int focusRoll;
  final int? focusSubRoll;

  /// Settlement name rolled for a Location focus.
  final SettlementNameResult? focusName;
  final int prepositionRoll;
  final int locationRoll;
  final int? locationSubRoll;

  /// Dungeon or settlement name rolled for a Dungeon or Settlement location.
  final RollResult? locationName;

  /// Expansion text from sessions saved before it could be rebuilt from
  /// rows. Shown as-is.
  final String? legacyDescriptionText;
  final String? legacyFocusText;
  final String? legacyLocationText;

  QuestResult({
    required this.objectiveRoll,
    required this.descriptionRoll,
    this.descriptionSubRoll,
    required this.focusRoll,
    this.focusSubRoll,
    this.focusName,
    required this.prepositionRoll,
    required this.locationRoll,
    this.locationSubRoll,
    this.locationName,
    this.legacyDescriptionText,
    this.legacyFocusText,
    this.legacyLocationText,
    DateTime? timestamp,
  }) : super(
          type: RollType.quest,
          description: AppLocale.en.translations.quest.results.title,
          diceResults: [
            objectiveRoll,
            descriptionRoll,
            if (descriptionSubRoll != null) descriptionSubRoll,
            focusRoll,
            if (focusSubRoll != null) focusSubRoll,
            prepositionRoll,
            locationRoll,
            if (locationSubRoll != null) locationSubRoll,
          ],
          total: objectiveRoll +
              descriptionRoll +
              (descriptionSubRoll ?? 0) +
              focusRoll +
              (focusSubRoll ?? 0) +
              prepositionRoll +
              locationRoll +
              (locationSubRoll ?? 0),
          // Built from the rows, see the interpretation and metadata getters.
          interpretation: null,
          timestamp: timestamp,
          metadata: null,
        );

  @override
  String get className => 'QuestResult';

  @override
  String? get interpretation => questSentence(AppLocale.en.translations);

  @override
  Map<String, dynamic> get metadata {
    final en = AppLocale.en.translations;
    return {
      'objectiveRoll': objectiveRoll,
      'descriptionRoll': descriptionRoll,
      if (descriptionSubRoll != null) 'descriptionSubRoll': descriptionSubRoll,
      'focusRoll': focusRoll,
      if (focusSubRoll != null) 'focusSubRoll': focusSubRoll,
      'prepositionRoll': prepositionRoll,
      'locationRoll': locationRoll,
      if (locationSubRoll != null) 'locationSubRoll': locationSubRoll,
      if (focusName case final name?) 'focusName': name.toJson(),
      if (locationName case final name?) 'locationName': name.toJson(),
      // English text is kept for older app versions reading this data.
      'objective': objective(en),
      'description': descriptionEntry(en),
      if (descriptionExpanded(en) case final text?) 'descriptionExpanded': text,
      'focus': focus.label(en),
      if (focusExpanded(en) case final text?) 'focusExpanded': text,
      'preposition': preposition(en),
      'location': location.label(en),
      if (locationExpanded(en) case final text?) 'locationExpanded': text,
    };
  }

  @override
  String title(Translations t) => t.quest.results.title;

  @override
  String summary(Translations t) => questSentence(t);

  QuestFocus get focus => QuestFocus.fromRoll(focusRoll);
  QuestLocation get location => QuestLocation.fromRoll(locationRoll);

  String objective(Translations t) => t.quest.objectives[objectiveRoll - 1];
  String descriptionEntry(Translations t) =>
      t.quest.descriptions[descriptionRoll - 1];
  String preposition(Translations t) =>
      t.quest.prepositions[prepositionRoll - 1];

  /// Word rolled for an italic description entry, or null.
  String? descriptionExpanded(Translations t) => _subText(
      t,
      questDescriptionExpansion(descriptionRoll),
      descriptionSubRoll,
      null,
      legacyDescriptionText);

  /// Word rolled for an italic focus entry, or null.
  String? focusExpanded(Translations t) =>
      _subText(t, focus.expansion, focusSubRoll, focusName, legacyFocusText);

  /// Word rolled for an italic location entry, or null.
  String? locationExpanded(Translations t) => _subText(
      t, location.expansion, locationSubRoll, locationName, legacyLocationText);

  /// Table words render from the sub-roll, names from the embedded name
  /// result. Old sessions without them show [legacyText].
  static String? _subText(
    Translations t,
    QuestExpansion? expansion,
    int? subRoll,
    RollResult? name,
    String? legacyText,
  ) {
    if (expansion == null || subRoll == null) return legacyText;
    final row = subRoll - 1;
    return switch (expansion) {
      QuestExpansion.color => t.details.colors[row].full,
      QuestExpansion.monsterDescriptor => t.dungeon.monster.descriptors[row],
      QuestExpansion.event => t.randomEvent.events[row],
      QuestExpansion.person => t.randomEvent.people[row],
      QuestExpansion.object => t.randomEvent.objects[row],
      QuestExpansion.dungeonFeature => t.dungeon.features[row],
      QuestExpansion.environment => t.wilderness.environments[row],
      QuestExpansion.naturalHazard => t.wilderness.naturalHazards[row],
      QuestExpansion.wildernessFeature => t.wilderness.features[row],
      QuestExpansion.dungeonName ||
      QuestExpansion.settlementName =>
        name?.summary(t) ?? legacyText,
    };
  }

  static RollResult? _readName(QuestExpansion? expansion, Object? json) {
    final map = safeMap(json);
    if (map == null) return null;
    return switch (expansion) {
      QuestExpansion.dungeonName => DungeonNameResult.fromJson(map),
      QuestExpansion.settlementName => SettlementNameResult.fromJson(map),
      _ => null,
    };
  }

  factory QuestResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations;
    final focusLabels = [for (final f in QuestFocus.values) f.label(en)];
    final locationLabels = [for (final l in QuestLocation.values) l.label(en)];
    final focusRoll = meta['focusRoll'] as int? ??
        legacyRow(focusLabels, meta['focus']) ??
        1;
    final locationRoll = meta['locationRoll'] as int? ??
        legacyRow(locationLabels, meta['location']) ??
        1;
    return QuestResult(
      objectiveRoll: meta['objectiveRoll'] as int? ??
          legacyRow(en.quest.objectives, meta['objective']) ??
          1,
      descriptionRoll: meta['descriptionRoll'] as int? ??
          legacyRow(en.quest.descriptions, meta['description']) ??
          1,
      descriptionSubRoll: meta['descriptionSubRoll'] as int?,
      focusRoll: focusRoll,
      focusSubRoll: meta['focusSubRoll'] as int?,
      focusName: _readName(
              QuestFocus.fromRoll(focusRoll).expansion, meta['focusName'])
          as SettlementNameResult?,
      prepositionRoll: meta['prepositionRoll'] as int? ??
          legacyRow(en.quest.prepositions, meta['preposition']) ??
          1,
      locationRoll: locationRoll,
      locationSubRoll: meta['locationSubRoll'] as int?,
      locationName: _readName(
          QuestLocation.fromRoll(locationRoll).expansion, meta['locationName']),
      legacyDescriptionText: meta['descriptionExpanded'] as String?,
      legacyFocusText: meta['focusExpanded'] as String?,
      legacyLocationText: meta['locationExpanded'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  String _withExpansion(Translations t, String entry, String? expanded) =>
      expanded == null ? entry : t.quest.expanded(value: expanded, entry: entry);

  /// Get the display text for the description (with expansion if available).
  String descriptionDisplay(Translations t) =>
      _withExpansion(t, descriptionEntry(t), descriptionExpanded(t));

  /// Get the display text for the focus (with expansion if available).
  String focusDisplay(Translations t) =>
      _withExpansion(t, focus.label(t), focusExpanded(t));

  /// Get the display text for the location (with expansion if available).
  String locationDisplay(Translations t) =>
      _withExpansion(t, location.label(t), locationExpanded(t));

  /// Get the full quest sentence.
  String questSentence(Translations t) => t.quest.sentence(
        objective: objective(t),
        description: descriptionDisplay(t),
        focus: focusDisplay(t),
        preposition: preposition(t),
        location: locationDisplay(t),
      );

  /// Check if the description was expanded from a sub-table.
  bool get hasDescriptionExpansion => descriptionSubRoll != null;

  /// Check if the focus was expanded from a sub-table.
  bool get hasFocusExpansion => focusSubRoll != null;

  /// Check if the location was expanded from a sub-table.
  bool get hasLocationExpansion => locationSubRoll != null;

  @override
  String toString() => 'Quest: ${questSentence(AppLocale.en.translations)}';
}
