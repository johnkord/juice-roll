import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/pay_the_price.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1({
  required bool isMajorTwist,
  required int roll,
  required String result,
  bool withRoll = true,
}) =>
    {
      'className': 'PayThePriceResult',
      'type': 'payThePrice',
      'description': isMajorTwist ? 'Major Plot Twist' : 'Pay the Price',
      'diceResults': [roll],
      'total': roll,
      'interpretation': result,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': {
        'isMajorTwist': isMajorTwist,
        'result': result,
        if (withRoll) 'roll': roll,
      },
      'imagePath': null,
    };

void main() {
  group('Sessions saved before localization', () {
    test('consequence keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        isMajorTwist: false,
        roll: 10,
        result: 'Trusted Person Betrays You',
      )) as PayThePriceResult;

      expect(result.title(en), 'Pay the Price');
      expect(result.summary(en), 'Trusted Person Betrays You');
    });

    test('major twist keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        isMajorTwist: true,
        roll: 6,
        result: 'It was all a Diversion',
      )) as PayThePriceResult;

      expect(result.title(en), 'Major Plot Twist');
      expect(result.outcome(en), 'It was all a Diversion');
    });

    test('result without a stored roll is read by its text', () {
      final result = RollResultFactory.fromJson(_v1(
        isMajorTwist: false,
        roll: 1,
        result: 'Surprise Complication',
        withRoll: false,
      )) as PayThePriceResult;

      expect(result.roll, 9);
    });
  });

  group('Saved results', () {
    test('older app versions still find English text in metadata', () {
      final json = PayThePriceResult(isMajorTwist: true, roll: 3).toJson();

      expect(json['description'], 'Major Plot Twist');
      expect(json['interpretation'], 'Dark Secret Revealed');
      expect((json['metadata'] as Map)['result'], 'Dark Secret Revealed');
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final p = locale.translations.payThePrice;
      final tables = {
        'consequences': (p.consequences, en.payThePrice.consequences),
        'majorTwists': (p.majorTwists, en.payThePrice.majorTwists),
        'dialog.outcomeChips':
            (p.dialog.outcomeChips, en.payThePrice.consequences),
        'dialog.twistChips': (p.dialog.twistChips, en.payThePrice.majorTwists),
      };

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per die face', () {
          expect(table.length, english.length);
        });
      }
    }
  });
}
