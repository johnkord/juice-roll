import '../../data/pay_the_price_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';

/// Result of a Pay the Price roll.
/// Generates consequences using Ironsworn-style outcomes.
class PayThePriceResult extends RollResult {
  final bool isMajorTwist;

  /// Also the table row (1-10).
  final int roll;

  PayThePriceResult({
    required this.isMajorTwist,
    required this.roll,
    DateTime? timestamp,
  }) : super(
          type: RollType.payThePrice,
          description: _titleFor(AppLocale.en.translations, isMajorTwist),
          diceResults: [roll],
          total: roll,
          interpretation: payThePriceTable(AppLocale.en.translations,
              isMajorTwist: isMajorTwist)[roll - 1],
          timestamp: timestamp,
          metadata: {
            'isMajorTwist': isMajorTwist,
            // English text is kept for older app versions reading this data.
            'result': payThePriceTable(AppLocale.en.translations,
                isMajorTwist: isMajorTwist)[roll - 1],
            'roll': roll,
          },
        );

  static String _titleFor(Translations t, bool isMajorTwist) => isMajorTwist
      ? t.payThePrice.results.majorTwistTitle
      : t.payThePrice.results.consequenceTitle;

  @override
  String get className => 'PayThePriceResult';

  @override
  String title(Translations t) => _titleFor(t, isMajorTwist);

  @override
  String summary(Translations t) => outcome(t);

  /// The consequence or twist rolled.
  String outcome(Translations t) =>
      payThePriceTable(t, isMajorTwist: isMajorTwist)[roll - 1];

  factory PayThePriceResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final isMajorTwist = meta['isMajorTwist'] as bool? ?? false;
    return PayThePriceResult(
      isMajorTwist: isMajorTwist,
      roll: meta['roll'] as int? ??
          legacyRow(
              payThePriceTable(AppLocale.en.translations,
                  isMajorTwist: isMajorTwist),
              meta['result']) ??
          (json['diceResults'] as List).first as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      isMajorTwist ? 'Major Plot Twist: row $roll' : 'Pay the Price: row $roll';
}
