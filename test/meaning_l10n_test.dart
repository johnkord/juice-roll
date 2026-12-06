import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/discover_meaning.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1({
  required List<int> dice,
  required Map<String, dynamic> metadata,
}) =>
    {
      'className': 'DiscoverMeaningResult',
      'type': 'discoverMeaning',
      'description': 'Discover Meaning',
      'diceResults': dice,
      'total': dice[0] + dice[1],
      'interpretation': '${metadata['adjective']} ${metadata['noun']}',
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

RollResult _roundTrip(RollResult result) =>
    RollResultFactory.fromJson(result.toJson());

void main() {
  group('Sessions saved before localization', () {
    test('meaning keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        dice: [1, 9],
        metadata: {
          'adjective': 'Ancient',
          'adjectiveRoll': 1,
          'noun': 'Shadow',
          'nounRoll': 9,
        },
      )) as DiscoverMeaningResult;

      expect(result.adjectiveWord.row, 1);
      expect(result.nounWord.row, 9);
      expect(result.title(en), 'Discover Meaning');
      expect(result.summary(en), 'Ancient Shadow');
    });

    test('a word that matches no row is shown as saved', () {
      final result = RollResultFactory.fromJson(_v1(
        dice: [1, 2],
        metadata: {
          'adjective': 'Gloomy',
          'adjectiveRoll': 1,
          'noun': 'Complexity',
          'nounRoll': 2,
        },
      )) as DiscoverMeaningResult;

      expect(result.adjectiveText(en), 'Gloomy');
      expect(_roundTrip(result).summary(en), 'Gloomy Complexity');
    });
  });

  group('Saved results', () {
    test('meaning survives a save', () {
      final result = DiscoverMeaning(RollEngine(SeededRandom(5))).generate();
      final restored = _roundTrip(result) as DiscoverMeaningResult;

      expect(restored.adjectiveWord.row, result.adjectiveWord.row);
      expect(restored.nounWord.row, result.nounWord.row);
    });

    test('older app versions still find English text in metadata', () {
      final result = RollResultFactory.fromJson(_v1(
        dice: [20, 20],
        metadata: {'adjectiveRoll': 20, 'nounRoll': 20},
      ));
      final json = result.toJson();
      final meta = json['metadata'] as Map;

      expect(json['interpretation'], 'Specialized Threshold');
      expect(meta['adjective'], 'Specialized');
      expect(meta['noun'], 'Threshold');
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final m = locale.translations.meaning;
      final tables = {
        'adjectives': (m.adjectives, en.meaning.adjectives),
        'nouns': (m.nouns, en.meaning.nouns),
      };

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per die face', () {
          expect(table.length, english.length);
        });

        test('${locale.languageTag}: $name keeps equal rows equal', () {
          for (var i = 0; i < english.length; i++) {
            for (var j = i + 1; j < english.length; j++) {
              if (english[i] == english[j]) {
                expect(table[i], table[j], reason: 'rows ${i + 1}, ${j + 1}');
              }
            }
          }
        });
      }
    }
  });
}
