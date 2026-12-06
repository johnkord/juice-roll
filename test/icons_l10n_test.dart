import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/abstract_icons.dart';
import 'test_utils.dart';

final en = AppLocale.en.translations;

void main() {
  test('session saved before localization keeps its text', () {
    final result = RollResultFactory.fromJson({
      'className': 'AbstractIconResult',
      'type': 'abstractIcons',
      'description': 'Abstract Icons',
      'diceResults': [10, 4],
      'total': 14,
      'interpretation': '(0, 4)',
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': {
        'rowLabel': 0,
        'colLabel': 4,
        'd10Roll': 10,
        'd6Roll': 4,
        'imagePath': 'assets/images/abstract_icons/0_4.png',
      },
      'imagePath': 'assets/images/abstract_icons/0_4.png',
    }) as AbstractIconResult;

    expect(result.title(en), 'Abstract Icons');
    expect(result.summary(en), '(0, 4)');
    expect(result.imagePath, 'assets/images/abstract_icons/0_4.png');
  });

  test('new results still carry the English title', () {
    final json = AbstractIcons(RollEngine(SeededRandom(1))).generate().toJson();

    expect(json['description'], 'Abstract Icons');
  });

  for (final locale in AppLocale.values) {
    test('${locale.languageTag}: result title is translated', () {
      expect(locale.translations.icons.results.title, isNotEmpty);
    });
  }
}
