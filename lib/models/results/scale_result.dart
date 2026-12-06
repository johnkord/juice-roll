import '../roll_result.dart';
import '../../core/fate_dice_formatter.dart';
import '../../i18n/strings.g.dart';
import 'json_utils.dart';

/// Result of a Scale roll.
/// Converts 2dF + 1d6 to percentage modifiers for quantity/value adjustments.
class ScaleResult extends RollResult {
  final List<int> fateDice;
  final int fateSum;
  final int intensity;
  @override
  // ignore: overridden_fields
  final int total;
  final String modifier;
  final double multiplier;

  ScaleResult({
    required this.fateDice,
    required this.fateSum,
    required this.intensity,
    required this.total,
    required this.modifier,
    required this.multiplier,
    DateTime? timestamp,
  }) : super(
          type: RollType.scale,
          description: AppLocale.en.translations.scale.results.title,
          diceResults: [...fateDice, intensity],
          total: total,
          interpretation: modifier,
          timestamp: timestamp,
          metadata: {
            'fateDice': fateDice,
            'fateSum': fateSum,
            'intensity': intensity,
            'modifier': modifier,
            'multiplier': multiplier,
          },
        );

  @override
  String get className => 'ScaleResult';

  @override
  String title(Translations t) => t.scale.results.title;

  // The modifier is a percentage like "+10%", the same in every language.
  @override
  String summary(Translations t) => modifier;

  factory ScaleResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final fateDice =
        (meta['fateDice'] as List?)?.cast<int>() ?? diceResults.take(2).toList();
    return ScaleResult(
      fateDice: fateDice,
      fateSum: meta['fateSum'] as int? ?? fateDice.fold(0, (a, b) => a + b),
      intensity: meta['intensity'] as int? ?? diceResults.last,
      total: json['total'] as int,
      modifier: meta['modifier'] as String,
      multiplier: (meta['multiplier'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Get symbolic representation of the Fate dice.
  String get fateSymbols => FateDiceFormatter.diceToSymbols(fateDice);

  /// Whether this is an increase.
  bool get isIncrease => multiplier > 1.0;

  /// Whether this is a decrease.
  bool get isDecrease => multiplier < 1.0;

  /// Whether this is no change.
  bool get isNoChange => multiplier == 1.0;

  /// Get the math breakdown showing how the dice combine.
  /// Example: "(+1) + (+1) + 3 = 5 → +10%"
  String get mathBreakdown {
    final d1 = fateDice[0];
    final d2 = fateDice[1];
    final d1Str = d1 > 0 ? '+$d1' : '$d1';
    final d2Str = d2 > 0 ? '+$d2' : '$d2';
    return '($d1Str) + ($d2Str) + $intensity = $total';
  }

  /// Get contextual guidance for what the result means.
  String guidance(Translations t) {
    final g = t.scale.guidance;
    if (isNoChange) return g.noChange;
    return isIncrease ? g.increase : g.decrease;
  }

  /// Get example use cases for the Scale result.
  List<String> examples(Translations t) {
    final e = t.scale.examples;
    if (isNoChange) return e.noChange;
    // Modifiers are fixed notation from Scale.scaleModifiers, never translated.
    return switch (modifier) {
      '+10%' => e.plus10,
      '+25%' => e.plus25,
      '+50%' => e.plus50,
      '+100%' => e.plus100,
      '-10%' => e.minus10,
      '-25%' => e.minus25,
      '-50%' => e.minus50,
      '-100%' => e.minus100,
      _ => const [],
    };
  }

  @override
  String toString() => 'Scale: [$fateSymbols] + $intensity = $modifier';
}

/// Result of applying scale to a value.
class ScaledValueResult extends RollResult {
  final ScaleResult scaleResult;
  final num baseValue;
  final num scaledValue;

  ScaledValueResult({
    required this.scaleResult,
    required this.baseValue,
    required this.scaledValue,
    super.timestamp,
  }) : super(
          type: RollType.scale,
          description: AppLocale.en.translations.scale.results.scaledValueTitle,
          diceResults: scaleResult.diceResults,
          total: scaleResult.total,
          interpretation: _summary(
              AppLocale.en.translations, scaleResult, baseValue, scaledValue),
          metadata: {
            'baseValue': baseValue,
            'scaledValue': scaledValue,
            'modifier': scaleResult.modifier,
            'multiplier': scaleResult.multiplier,
            'scaleResult': scaleResult.toJson(),
          },
        );

  @override
  String get className => 'ScaledValueResult';

  @override
  String title(Translations t) => t.scale.results.scaledValueTitle;

  @override
  String summary(Translations t) =>
      _summary(t, scaleResult, baseValue, scaledValue);

  static String _summary(
    Translations t,
    ScaleResult scaleResult,
    num baseValue,
    num scaledValue,
  ) =>
      t.scale.results.scaledValue(
        base: baseValue,
        scaled: scaledValue,
        modifier: scaleResult.modifier,
      );

  /// Serialization - keep in sync with fromJson below.
  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'metadata': {
          'baseValue': baseValue,
          'scaledValue': scaledValue,
          'modifier': scaleResult.modifier,
          'multiplier': scaleResult.multiplier,
          'scaleResult': scaleResult.toJson(),
        },
      };

  /// Deserialization - keep in sync with toJson above.
  factory ScaledValueResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);
    final scaleResultJson = safeMap(meta['scaleResult']);

    // Reconstruct ScaleResult from metadata
    ScaleResult scaleResult;
    if (scaleResultJson != null) {
      scaleResult = ScaleResult.fromJson(scaleResultJson);
    } else {
      // Fallback for older data without embedded scaleResult
      final diceResults = (json['diceResults'] as List).cast<int>();
      scaleResult = ScaleResult(
        fateDice: diceResults.take(2).toList(),
        fateSum: diceResults.take(2).fold(0, (a, b) => a + b),
        intensity: diceResults.last,
        total: json['total'] as int,
        modifier: meta['modifier'] as String,
        multiplier: (meta['multiplier'] as num).toDouble(),
        timestamp: timestamp,
      );
    }

    return ScaledValueResult(
      scaleResult: scaleResult,
      baseValue: meta['baseValue'] as num,
      scaledValue: meta['scaledValue'] as num,
      timestamp: timestamp,
    );
  }

  @override
  String toString() =>
      'Scale: $baseValue ${scaleResult.modifier} = $scaledValue';
}
