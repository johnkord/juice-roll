import '../../data/immersion_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';
import 'details_result.dart' show SkewType;

export '../../data/immersion_data.dart' show Sense;

// Immersion tables are d10 tables read by die face: row N is face N.
String _detail(Translations t, Sense sense, int roll) => sense.details(t)[roll - 1];
String _where(Translations t, int roll) => t.immersion.where[roll - 1];
String _negative(Translations t, int roll) => t.immersion.negativeEmotions[roll - 1];
String _positive(Translations t, int roll) => t.immersion.positiveEmotions[roll - 1];
String _cause(Translations t, int roll) => t.immersion.causes[roll - 1];

SkewType _parseSkew(Object? name) => SkewType.values.firstWhere(
      (e) => e.name == name,
      orElse: () => SkewType.none,
    );

/// Result of a sensory detail roll.
class SensoryDetailResult extends RollResult {
  final int senseRoll;
  final Sense sense;
  final int detailRoll;
  final int whereRoll;
  final SkewType skew;

  SensoryDetailResult({
    required this.senseRoll,
    required this.sense,
    required this.detailRoll,
    required this.whereRoll,
    required this.skew,
    DateTime? timestamp,
  }) : super(
          type: RollType.immersion,
          description: AppLocale.en.translations.immersion.results.sensoryTitle,
          diceResults: [senseRoll, detailRoll, whereRoll],
          total: senseRoll + detailRoll + whereRoll,
          interpretation: _sentence(AppLocale.en.translations, sense, detailRoll, whereRoll),
          timestamp: timestamp,
          metadata: _metadata(sense, senseRoll, detailRoll, whereRoll, skew),
        );

  static String _sentence(Translations t, Sense sense, int detailRoll, int whereRoll) =>
      t.immersion.results.sensory(
        sense: sense.label(t),
        detail: _detail(t, sense, detailRoll),
        where: _where(t, whereRoll),
      );

  static Map<String, dynamic> _metadata(
    Sense sense,
    int senseRoll,
    int detailRoll,
    int whereRoll,
    SkewType skew,
  ) {
    final en = AppLocale.en.translations;
    return {
      'senseId': sense.name,
      // English text is kept for older app versions reading this data.
      'sense': sense.label(en),
      'senseRoll': senseRoll,
      'detail': _detail(en, sense, detailRoll),
      'detailRoll': detailRoll,
      'where': _where(en, whereRoll),
      'whereRoll': whereRoll,
      'skew': skew.name,
    };
  }

  @override
  String get className => 'SensoryDetailResult';

  @override
  String title(Translations t) => t.immersion.results.sensoryTitle;

  @override
  String summary(Translations t) => _sentence(t, sense, detailRoll, whereRoll);

  String senseLabel(Translations t) => sense.label(t);
  String detail(Translations t) => _detail(t, sense, detailRoll);
  String where(Translations t) => _where(t, whereRoll);

  factory SensoryDetailResult.fromJson(Map<String, dynamic> json) {
    final diceResults = (json['diceResults'] as List).cast<int>();
    return SensoryDetailResult.fromMetadata(
      json['metadata'] as Map<String, dynamic>,
      dice: diceResults,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Reads the metadata of this result, alone or nested in
  /// [FullImmersionResult].
  ///
  /// Rolls are always saved, and rows equal rolls, so old sessions need no
  /// text lookup except for the sense.
  factory SensoryDetailResult.fromMetadata(
    Map<String, dynamic> meta, {
    List<int> dice = const [],
    DateTime? timestamp,
  }) {
    final senseRoll = meta['senseRoll'] as int? ?? dice[0];
    return SensoryDetailResult(
      senseRoll: senseRoll,
      sense: Sense.parse(
            name: meta['senseId'] as String?,
            legacyLabel: meta['sense'] as String?,
          ) ??
          Sense.fromRoll(senseRoll),
      detailRoll: meta['detailRoll'] as int? ?? dice[1],
      whereRoll: meta['whereRoll'] as int? ?? dice[2],
      skew: _parseSkew(meta['skew']),
      timestamp: timestamp,
    );
  }

  @override
  String toString() =>
      'Sensory: ${_sentence(AppLocale.en.translations, sense, detailRoll, whereRoll)}';
}

/// Result of an emotional atmosphere roll.
class EmotionalAtmosphereResult extends RollResult {
  final int emotionRoll;
  final bool isPositive;
  final int causeRoll;
  final SkewType skew;

  EmotionalAtmosphereResult({
    required this.emotionRoll,
    required this.isPositive,
    required this.causeRoll,
    required this.skew,
    DateTime? timestamp,
  }) : super(
          type: RollType.immersion,
          description: AppLocale.en.translations.immersion.results.emotionalTitle,
          diceResults: [emotionRoll, causeRoll],
          total: emotionRoll + causeRoll,
          interpretation: AppLocale.en.translations.immersion.results.emotional(
            emotion: _selected(AppLocale.en.translations, emotionRoll, isPositive),
            cause: _cause(AppLocale.en.translations, causeRoll),
          ),
          timestamp: timestamp,
          metadata: _metadata(emotionRoll, isPositive, causeRoll, skew),
        );

  static String _selected(Translations t, int emotionRoll, bool isPositive) =>
      isPositive ? _positive(t, emotionRoll) : _negative(t, emotionRoll);

  static Map<String, dynamic> _metadata(
    int emotionRoll,
    bool isPositive,
    int causeRoll,
    SkewType skew,
  ) {
    final en = AppLocale.en.translations;
    return {
      // English text is kept for older app versions reading this data.
      'negativeEmotion': _negative(en, emotionRoll),
      'positiveEmotion': _positive(en, emotionRoll),
      'selectedEmotion': _selected(en, emotionRoll, isPositive),
      'isPositive': isPositive,
      'emotionRoll': emotionRoll,
      'cause': _cause(en, causeRoll),
      'causeRoll': causeRoll,
      'skew': skew.name,
    };
  }

  @override
  String get className => 'EmotionalAtmosphereResult';

  @override
  String title(Translations t) => t.immersion.results.emotionalTitle;

  @override
  String summary(Translations t) =>
      t.immersion.results.emotional(emotion: selectedEmotion(t), cause: cause(t));

  String negativeEmotion(Translations t) => _negative(t, emotionRoll);
  String positiveEmotion(Translations t) => _positive(t, emotionRoll);
  String selectedEmotion(Translations t) => _selected(t, emotionRoll, isPositive);
  String cause(Translations t) => _cause(t, causeRoll);

  factory EmotionalAtmosphereResult.fromJson(Map<String, dynamic> json) {
    final diceResults = (json['diceResults'] as List).cast<int>();
    return EmotionalAtmosphereResult.fromMetadata(
      json['metadata'] as Map<String, dynamic>,
      dice: diceResults,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Reads the metadata of this result, alone or nested in
  /// [FullImmersionResult].
  ///
  /// Rolls and polarity are always saved, and rows equal rolls, so old
  /// sessions need no text lookup.
  factory EmotionalAtmosphereResult.fromMetadata(
    Map<String, dynamic> meta, {
    List<int> dice = const [],
    DateTime? timestamp,
  }) {
    return EmotionalAtmosphereResult(
      emotionRoll: meta['emotionRoll'] as int? ?? dice[0],
      isPositive: meta['isPositive'] as bool,
      causeRoll: meta['causeRoll'] as int? ?? dice[1],
      skew: _parseSkew(meta['skew']),
      timestamp: timestamp,
    );
  }

  @override
  String toString() =>
      'Atmosphere: ${_selected(AppLocale.en.translations, emotionRoll, isPositive)} '
      '(${isPositive ? '+' : '-'}), because ${_cause(AppLocale.en.translations, causeRoll)}';
}

/// Result of full immersion generation.
class FullImmersionResult extends RollResult {
  final SensoryDetailResult sensory;
  final EmotionalAtmosphereResult emotional;

  FullImmersionResult({
    required this.sensory,
    required this.emotional,
    DateTime? timestamp,
  }) : super(
          type: RollType.immersion,
          description: AppLocale.en.translations.immersion.results.fullTitle,
          diceResults: [...sensory.diceResults, ...emotional.diceResults],
          total: sensory.total + emotional.total,
          interpretation: _sentence(AppLocale.en.translations, sensory, emotional),
          timestamp: timestamp,
          metadata: {
            'sensory': sensory.metadata,
            'emotional': emotional.metadata,
          },
        );

  static String _sentence(
    Translations t,
    SensoryDetailResult sensory,
    EmotionalAtmosphereResult emotional,
  ) =>
      t.immersion.results.full(
        sense: sensory.senseLabel(t).toLowerCase(),
        detail: sensory.detail(t).toLowerCase(),
        where: sensory.where(t).toLowerCase(),
        emotion: emotional.selectedEmotion(t).toLowerCase(),
        cause: emotional.cause(t),
      );

  @override
  String get className => 'FullImmersionResult';

  @override
  String title(Translations t) => t.immersion.results.fullTitle;

  @override
  String summary(Translations t) => _sentence(t, sensory, emotional);

  factory FullImmersionResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;

    // Safely cast nested Maps (JSON may return Map<dynamic, dynamic>)
    final sensoryMeta = requireMap(meta['sensory'], 'sensory');
    final emotionalMeta = requireMap(meta['emotional'], 'emotional');

    return FullImmersionResult(
      sensory: SensoryDetailResult.fromMetadata(sensoryMeta),
      emotional: EmotionalAtmosphereResult.fromMetadata(emotionalMeta),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      'Immersion: ${_sentence(AppLocale.en.translations, sensory, emotional)}';
}
