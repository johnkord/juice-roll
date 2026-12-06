import '../../data/quest_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';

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
  final int? descriptionSubRoll;

  /// Text rolled on another generator's table for an italic entry. See
  /// [_subText].
  final String? descriptionSubText;
  final int focusRoll;
  final int? focusSubRoll;
  final String? focusSubText;
  final int prepositionRoll;
  final int locationRoll;
  final int? locationSubRoll;
  final String? locationSubText;

  QuestResult({
    required this.objectiveRoll,
    required this.descriptionRoll,
    this.descriptionSubRoll,
    this.descriptionSubText,
    required this.focusRoll,
    this.focusSubRoll,
    this.focusSubText,
    required this.prepositionRoll,
    required this.locationRoll,
    this.locationSubRoll,
    this.locationSubText,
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
      descriptionSubText);

  /// Word rolled for an italic focus entry, or null.
  String? focusExpanded(Translations t) =>
      _subText(t, focus.expansion, focusSubRoll, focusSubText);

  /// Word rolled for an italic location entry, or null.
  String? locationExpanded(Translations t) =>
      _subText(t, location.expansion, locationSubRoll, locationSubText);

  /// Wilderness tables are localized, so they render from the sub-roll.
  /// Other generators' tables are not yet: their text is stored as rolled.
  static String? _subText(
    Translations t,
    QuestExpansion? expansion,
    int? subRoll,
    String? storedText,
  ) {
    if (expansion == null || subRoll == null) return storedText;
    return switch (expansion) {
      QuestExpansion.environment => t.wilderness.environments[subRoll - 1],
      QuestExpansion.naturalHazard => t.wilderness.naturalHazards[subRoll - 1],
      QuestExpansion.wildernessFeature => t.wilderness.features[subRoll - 1],
      _ => storedText,
    };
  }

  factory QuestResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations;
    final focusLabels = [for (final f in QuestFocus.values) f.label(en)];
    final locationLabels = [for (final l in QuestLocation.values) l.label(en)];
    return QuestResult(
      objectiveRoll: meta['objectiveRoll'] as int? ??
          legacyRow(en.quest.objectives, meta['objective']) ??
          1,
      descriptionRoll: meta['descriptionRoll'] as int? ??
          legacyRow(en.quest.descriptions, meta['description']) ??
          1,
      descriptionSubRoll: meta['descriptionSubRoll'] as int?,
      descriptionSubText: meta['descriptionExpanded'] as String?,
      focusRoll: meta['focusRoll'] as int? ??
          legacyRow(focusLabels, meta['focus']) ??
          1,
      focusSubRoll: meta['focusSubRoll'] as int?,
      focusSubText: meta['focusExpanded'] as String?,
      prepositionRoll: meta['prepositionRoll'] as int? ??
          legacyRow(en.quest.prepositions, meta['preposition']) ??
          1,
      locationRoll: meta['locationRoll'] as int? ??
          legacyRow(locationLabels, meta['location']) ??
          1,
      locationSubRoll: meta['locationSubRoll'] as int?,
      locationSubText: meta['locationExpanded'] as String?,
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
