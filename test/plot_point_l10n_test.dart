import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/interrupt_plot_point.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

void main() {
  group('Sessions saved before localization', () {
    test('plot point keeps its text', () {
      final result = RollResultFactory.fromJson({
        'className': 'InterruptPlotPointResult',
        'type': 'interruptPlotPoint',
        'description': 'Interrupt / Plot Point',
        'diceResults': [5, 9],
        'total': 14,
        'interpretation': 'Mystery: Secret',
        'timestamp': '2025-01-01T12:00:00.000',
        'metadata': {
          'category': 'Mystery',
          'event': 'Secret',
          'categoryRoll': 5,
          'eventRoll': 9,
        },
        'imagePath': null,
      }) as InterruptPlotPointResult;

      expect(result.categoryKind, InterruptCategory.mystery);
      expect(result.title(en), 'Interrupt / Plot Point');
      expect(result.summary(en), 'Mystery: Secret');
      expect(result.categoryLabel(en), 'Mystery');
      expect(result.eventLabel(en), 'Secret');
    });
  });

  group('Saved results', () {
    test('plot point survives a save', () {
      final original = InterruptPlotPoint(RollEngine(SeededRandom(3))).generate();
      final json = original.toJson();
      final restored =
          RollResultFactory.fromJson(json) as InterruptPlotPointResult;

      expect(restored.summary(en), original.summary(en));
      expect((json['metadata'] as Map)['category'], original.categoryLabel(en));
      expect((json['metadata'] as Map)['event'], original.eventLabel(en));
    });
  });

  group('Table order', () {
    test('first d10 picks the column in pairs', () {
      expect(List.generate(10, (i) => InterruptCategory.fromRoll(i + 1)), [
        InterruptCategory.action,
        InterruptCategory.action,
        InterruptCategory.tension,
        InterruptCategory.tension,
        InterruptCategory.mystery,
        InterruptCategory.mystery,
        InterruptCategory.social,
        InterruptCategory.social,
        InterruptCategory.personal,
        InterruptCategory.personal,
      ]);
    });

    test('category names are frozen', () {
      expect(InterruptCategory.values.map((e) => e.name),
          ['action', 'tension', 'mystery', 'social', 'personal']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      for (final category in InterruptCategory.values) {
        test('${locale.languageTag}: ${category.name} has one row per die face',
            () {
          expect(category.events(locale.translations).length,
              category.events(en).length);
        });
      }

      test('${locale.languageTag}: every category has a label', () {
        for (final category in InterruptCategory.values) {
          expect(category.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
