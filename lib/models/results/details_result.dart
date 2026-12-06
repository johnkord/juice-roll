import '../../data/detail_guidance_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';

/// Skew type for rolls
enum SkewType {
  none,
  advantage,
  disadvantage,
}

/// Type of detail being rolled.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DetailType {
  color,
  property,
  detail,
  history;

  String label(Translations t) => switch (this) {
        color => t.details.types.color,
        property => t.details.types.property,
        detail => t.details.types.detail,
        history => t.details.types.history,
      };

  /// Table rolled for this type, d10 rows 1-10.
  List<String> table(Translations t) => switch (this) {
        color => [for (final c in t.details.colors) c.full],
        property => t.details.properties,
        detail => [for (final m in DetailModifier.values) m.label(t)],
        history => t.details.histories,
      };
}

SkewType _parseSkew(Object? name) => SkewType.values.firstWhere(
      (e) => e.name == name,
      orElse: () => SkewType.none,
    );

/// Result of a detail roll.
class DetailResult extends RollResult {
  final DetailType detailType;
  final int roll;
  final int? secondRoll;

  /// Row (1-10) of [detailType]'s table. Null only for sessions saved
  /// before rows were stored, when the saved text is not in the table.
  final int? row;

  /// Text from old sessions whose row could not be recovered. Shown as-is.
  final String? legacyText;
  final String? emoji;
  final SkewType skew;
  final bool requiresFollowUp;

  /// Pass [row] for new rolls. [result] is English text from code and
  /// sessions that predate rows; its row is looked up in the English table.
  factory DetailResult({
    required DetailType detailType,
    required int roll,
    int? secondRoll,
    int? row,
    String? result,
    String? emoji,
    SkewType skew = SkewType.none,
    bool requiresFollowUp = false,
    DateTime? timestamp,
  }) {
    final resolvedRow =
        row ?? legacyRow(detailType.table(AppLocale.en.translations), result);
    return DetailResult._(
      detailType: detailType,
      roll: roll,
      secondRoll: secondRoll,
      row: resolvedRow,
      legacyText: resolvedRow == null ? result : null,
      emoji: emoji,
      skew: skew,
      requiresFollowUp: requiresFollowUp,
      timestamp: timestamp,
    );
  }

  DetailResult._({
    required this.detailType,
    required this.roll,
    this.secondRoll,
    required this.row,
    required this.legacyText,
    this.emoji,
    required this.skew,
    required this.requiresFollowUp,
    DateTime? timestamp,
  }) : super(
          type: RollType.details,
          description: detailType.label(AppLocale.en.translations),
          diceResults: secondRoll != null ? [roll, secondRoll] : [roll],
          total: roll,
          interpretation: _summary(
              AppLocale.en.translations, detailType, row, legacyText, emoji),
          timestamp: timestamp,
          metadata: {
            'detailType': detailType.name,
            if (row != null) 'row': row,
            // English text is kept for older app versions reading this data.
            'result': _text(AppLocale.en.translations, detailType, row, legacyText),
            'roll': roll,
            if (secondRoll != null) 'secondRoll': secondRoll,
            if (emoji != null) 'emoji': emoji,
            if (skew != SkewType.none) 'skew': skew.name,
            'requiresFollowUp': requiresFollowUp,
          },
        );

  static String _text(
    Translations t,
    DetailType type,
    int? row,
    String? legacyText,
  ) {
    if (row == null) return legacyText ?? '';
    return switch (type) {
      DetailType.color => t.details.colors[row - 1].full,
      DetailType.property => t.details.properties[row - 1],
      DetailType.detail => DetailModifier.fromRow(row).label(t),
      DetailType.history => t.details.histories[row - 1],
    };
  }

  static String _summary(
    Translations t,
    DetailType type,
    int? row,
    String? legacyText,
    String? emoji,
  ) {
    final text = _text(t, type, row, legacyText);
    return emoji != null ? t.details.results.withEmoji(emoji: emoji, text: text) : text;
  }

  @override
  String get className => 'DetailResult';

  @override
  String title(Translations t) => detailType.label(t);

  @override
  String summary(Translations t) => _summary(t, detailType, row, legacyText, emoji);

  /// The rolled value, e.g. "Crimson Red" or "Past Scene".
  String text(Translations t) => _text(t, detailType, row, legacyText);

  /// First word of a color, e.g. "Crimson" for "Crimson Red".
  /// Falls back to [text] for other types.
  String shortText(Translations t) {
    final r = row;
    if (detailType == DetailType.color && r != null) {
      return t.details.colors[r - 1].short;
    }
    return text(t);
  }

  factory DetailResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return DetailResult(
      detailType: DetailType.values.firstWhere(
        (e) => e.name == (meta['detailType'] as String),
        orElse: () => DetailType.detail,
      ),
      roll: meta['roll'] as int? ?? diceResults.first,
      secondRoll: meta['secondRoll'] as int?,
      row: meta['row'] as int?,
      result: meta['result'] as String?,
      emoji: meta['emoji'] as String?,
      skew: _parseSkew(meta['skew']),
      requiresFollowUp: meta['requiresFollowUp'] as bool? ?? false,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  // =========================================================================
  // GUIDANCE PROPERTIES (for Detail type results)
  // =========================================================================

  /// Detail modifier of a [DetailType.detail] roll, or null.
  DetailModifier? get modifier {
    final r = row;
    if (detailType != DetailType.detail || r == null) return null;
    return DetailModifier.fromRow(r);
  }

  /// Get guidance for this detail result (only for DetailType.detail).
  DetailModifierGuidance? guidance(Translations t) => modifier?.guidance(t);

  /// Whether this detail result has guidance available.
  bool get hasGuidance => modifier != null;

  /// Whether this is a positive/favorable result.
  bool get isPositive => modifier?.isPositive ?? false;

  /// Whether this result requires rolling on another list (Thread/NPC list).
  bool get requiresListRoll {
    final category = modifier?.category;
    return category == DetailModifierCategory.thread ||
        category == DetailModifierCategory.npc;
  }

  /// Whether this result is about emotions.
  bool get isEmotionResult =>
      modifier?.category == DetailModifierCategory.emotion;

  /// Whether this result affects the PC directly.
  bool get affectsPC => modifier?.category == DetailModifierCategory.pc;

  /// Whether this result affects a thread.
  bool get affectsThread =>
      modifier?.category == DetailModifierCategory.thread;

  /// Whether this result affects an NPC.
  bool get affectsNPC => modifier?.category == DetailModifierCategory.npc;

  @override
  String toString() =>
      '${detailType.label(AppLocale.en.translations)}: ${emoji != null ? '$emoji ' : ''}${text(AppLocale.en.translations)}';
}

/// Result of a property roll with intensity.
class PropertyResult extends RollResult {
  final int propertyRoll;
  final int intensityRoll;

  /// Row (1-10) of the property table. Null only for sessions saved before
  /// rows were stored, when the saved text is not in the table.
  final int? row;

  /// Property text from old sessions whose row could not be recovered.
  final String? legacyProperty;

  /// Pass [row] for new rolls. [property] is English text from code and
  /// sessions that predate rows; its row is looked up in the English table.
  factory PropertyResult({
    required int propertyRoll,
    int? row,
    String? property,
    required int intensityRoll,
    DateTime? timestamp,
  }) {
    final resolvedRow =
        row ?? legacyRow(AppLocale.en.translations.details.properties, property);
    return PropertyResult._(
      propertyRoll: propertyRoll,
      row: resolvedRow,
      legacyProperty: resolvedRow == null ? property : null,
      intensityRoll: intensityRoll,
      timestamp: timestamp,
    );
  }

  PropertyResult._({
    required this.propertyRoll,
    required this.row,
    required this.legacyProperty,
    required this.intensityRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.details,
          description: DetailType.property.label(AppLocale.en.translations),
          diceResults: [propertyRoll, intensityRoll],
          total: propertyRoll + intensityRoll,
          interpretation: _summary(
              AppLocale.en.translations, row, legacyProperty, intensityRoll),
          timestamp: timestamp,
          metadata: {
            if (row != null) 'propertyRow': row,
            // English text is kept for older app versions reading this data.
            'property': _property(AppLocale.en.translations, row, legacyProperty),
            'propertyRoll': propertyRoll,
            'intensity': intensityRoll,
          },
        );

  static String _property(Translations t, int? row, String? legacy) =>
      row != null ? t.details.properties[row - 1] : legacy ?? '';

  static String _intensity(Translations t, int roll) =>
      roll >= 1 && roll <= t.details.intensities.length
          ? t.details.intensities[roll - 1]
          : t.details.unknownIntensity;

  static String _summary(Translations t, int? row, String? legacy, int intensityRoll) =>
      t.details.results.property(
        property: _property(t, row, legacy),
        intensity: _intensity(t, intensityRoll),
      );

  @override
  String get className => 'PropertyResult';

  @override
  String title(Translations t) => DetailType.property.label(t);

  @override
  String summary(Translations t) => _summary(t, row, legacyProperty, intensityRoll);

  String propertyName(Translations t) => _property(t, row, legacyProperty);

  String intensityName(Translations t) => _intensity(t, intensityRoll);

  factory PropertyResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return PropertyResult(
      propertyRoll: meta['propertyRoll'] as int? ?? diceResults[0],
      row: meta['propertyRow'] as int?,
      property: meta['property'] as String?,
      intensityRoll: meta['intensity'] as int? ?? diceResults[1],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Property: ${propertyName(AppLocale.en.translations)} (${intensityName(AppLocale.en.translations)})';
}

/// Result of rolling two properties (the standard way per instructions).
class DualPropertyResult extends RollResult {
  final PropertyResult property1;
  final PropertyResult property2;

  DualPropertyResult({
    required this.property1,
    required this.property2,
    DateTime? timestamp,
  }) : super(
          type: RollType.details,
          description: AppLocale.en.translations.details.results.propertiesTitle,
          diceResults: [
            property1.propertyRoll,
            property1.intensityRoll,
            property2.propertyRoll,
            property2.intensityRoll,
          ],
          total: property1.propertyRoll + property2.propertyRoll,
          interpretation: _summary(AppLocale.en.translations, property1, property2),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'property1': property1.propertyName(AppLocale.en.translations),
            'property1Roll': property1.propertyRoll,
            if (property1.row != null) 'property1Row': property1.row,
            'intensity1': property1.intensityRoll,
            'property2': property2.propertyName(AppLocale.en.translations),
            'property2Roll': property2.propertyRoll,
            if (property2.row != null) 'property2Row': property2.row,
            'intensity2': property2.intensityRoll,
          },
        );

  static String _summary(
          Translations t, PropertyResult first, PropertyResult second) =>
      t.details.results.properties(first: first.summary(t), second: second.summary(t));

  @override
  String get className => 'DualPropertyResult';

  @override
  String title(Translations t) => t.details.results.propertiesTitle;

  @override
  String summary(Translations t) => _summary(t, property1, property2);

  factory DualPropertyResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return DualPropertyResult(
      property1: PropertyResult(
        propertyRoll: meta['property1Roll'] as int? ?? 1,
        row: meta['property1Row'] as int?,
        property: meta['property1'] as String?,
        intensityRoll: meta['intensity1'] as int? ?? 1,
      ),
      property2: PropertyResult(
        propertyRoll: meta['property2Roll'] as int? ?? 1,
        row: meta['property2Row'] as int?,
        property: meta['property2'] as String?,
        intensityRoll: meta['intensity2'] as int? ?? 1,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      'Properties: ${property1.propertyName(AppLocale.en.translations)} (${property1.intensityName(AppLocale.en.translations)}) + ${property2.propertyName(AppLocale.en.translations)} (${property2.intensityName(AppLocale.en.translations)})';
}

/// Result of a detail roll with automatic follow-up for History/Property.
///
/// When the detail result is "History" or "Property", the follow-up roll
/// is automatically performed and included in this result.
class DetailWithFollowUpResult extends RollResult {
  final DetailResult detailResult;
  /// Auto-rolled History result when detail is "History"
  final DetailResult? historyResult;
  /// Auto-rolled Property result when detail is "Property"
  final PropertyResult? propertyResult;

  DetailWithFollowUpResult({
    required this.detailResult,
    this.historyResult,
    this.propertyResult,
    DateTime? timestamp,
  }) : super(
          type: RollType.details,
          description: DetailType.detail.label(AppLocale.en.translations),
          diceResults: [
            detailResult.roll,
            if (detailResult.secondRoll != null) detailResult.secondRoll!,
            if (historyResult != null) historyResult.roll,
            if (historyResult?.secondRoll != null) historyResult!.secondRoll!,
            if (propertyResult != null) ...[propertyResult.propertyRoll, propertyResult.intensityRoll],
          ],
          total: detailResult.roll,
          interpretation: _summary(
              AppLocale.en.translations, detailResult, historyResult, propertyResult),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'detail': detailResult.text(AppLocale.en.translations),
            'detailRoll': detailResult.roll,
            if (detailResult.skew != SkewType.none) 'skew': detailResult.skew.name,
            if (historyResult != null) 'history': historyResult.text(AppLocale.en.translations),
            if (propertyResult != null) 'property': propertyResult.propertyName(AppLocale.en.translations),
            if (propertyResult != null) 'propertyIntensity': propertyResult.intensityRoll,
            'detailResult': detailResult.toJson(),
            if (historyResult != null) 'historyResult': historyResult.toJson(),
            if (propertyResult != null) 'propertyResult': propertyResult.toJson(),
          },
        );

  @override
  String get className => 'DetailWithFollowUpResult';

  @override
  String title(Translations t) => DetailType.detail.label(t);

  @override
  String summary(Translations t) =>
      _summary(t, detailResult, historyResult, propertyResult);

  factory DetailWithFollowUpResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);
    final detailJson = safeMap(meta['detailResult']);
    if (detailJson != null) {
      final historyJson = safeMap(meta['historyResult']);
      final propertyJson = safeMap(meta['propertyResult']);
      return DetailWithFollowUpResult(
        detailResult: DetailResult.fromJson(detailJson),
        historyResult:
            historyJson == null ? null : DetailResult.fromJson(historyJson),
        propertyResult:
            propertyJson == null ? null : PropertyResult.fromJson(propertyJson),
        timestamp: timestamp,
      );
    }

    // Sessions saved before follow-ups were stored as results keep only
    // their text. Rows equal rolls on these tables.
    final en = AppLocale.en.translations.details;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final skew = _parseSkew(meta['skew']);
    final history = meta['history'] as String?;
    final property = meta['property'] as String?;
    return DetailWithFollowUpResult(
      detailResult: DetailResult(
        detailType: DetailType.detail,
        roll: meta['detailRoll'] as int? ?? diceResults.first,
        secondRoll: skew != SkewType.none && diceResults.length > 1
            ? diceResults[1]
            : null,
        result: meta['detail'] as String?,
        skew: skew,
      ),
      historyResult: history == null
          ? null
          : DetailResult(
              detailType: DetailType.history,
              roll: legacyRow(en.histories, history) ?? 0,
              result: history,
            ),
      propertyResult: property == null
          ? null
          : PropertyResult(
              propertyRoll: legacyRow(en.properties, property) ?? 0,
              property: property,
              intensityRoll: meta['propertyIntensity'] as int? ?? 1,
            ),
      timestamp: timestamp,
    );
  }

  static String _summary(
    Translations t,
    DetailResult detail,
    DetailResult? history,
    PropertyResult? property,
  ) {
    final followUp = _followUpText(t, history, property);
    if (followUp == null) return detail.text(t);
    return t.details.results.followUp(detail: detail.text(t), followUp: followUp);
  }

  static String? _followUpText(
    Translations t,
    DetailResult? history,
    PropertyResult? property,
  ) {
    if (history != null) return history.text(t);
    if (property != null) return property.summary(t);
    return null;
  }

  /// Whether this result has an auto-rolled follow-up.
  bool get hasFollowUp => historyResult != null || propertyResult != null;

  /// Get the follow-up text for display.
  String? followUpText(Translations t) =>
      _followUpText(t, historyResult, propertyResult);

  @override
  String toString() {
    if (historyResult != null) {
      return 'Detail: ${detailResult.text(AppLocale.en.translations)} → ${historyResult!.text(AppLocale.en.translations)}';
    }
    if (propertyResult != null) {
      return 'Detail: ${detailResult.text(AppLocale.en.translations)} → ${propertyResult!.propertyName(AppLocale.en.translations)} (${propertyResult!.intensityName(AppLocale.en.translations)})';
    }
    return 'Detail: ${detailResult.text(AppLocale.en.translations)}';
  }
}
