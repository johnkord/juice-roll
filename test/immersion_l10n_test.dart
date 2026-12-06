import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/details.dart' show SkewType;
import 'package:juice_roll/presets/immersion.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1(
  String className, {
  required String description,
  required List<int> dice,
  required int total,
  String? interpretation,
  required Map<String, dynamic> metadata,
}) =>
    {
      'className': className,
      'type': 'immersion',
      'description': description,
      'diceResults': dice,
      'total': total,
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

const _sensoryMeta = {
  'sense': 'Hear',
  'senseRoll': 4,
  'detail': 'Dripping',
  'detailRoll': 1,
  'where': 'Behind',
  'whereRoll': 2,
  'skew': 'advantage',
};

const _emotionalMeta = {
  'negativeEmotion': 'Fear',
  'positiveEmotion': 'Courage',
  'selectedEmotion': 'Fear',
  'isPositive': false,
  'emotionRoll': 3,
  'cause': 'it is getting closer',
  'causeRoll': 2,
  'skew': 'none',
};

void main() {
  group('Sessions saved before localization', () {
    test('sensory detail keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'SensoryDetailResult',
        description: 'Sensory Detail',
        dice: [4, 1, 2],
        total: 7,
        interpretation: 'You Hear something Dripping Behind',
        metadata: _sensoryMeta,
      )) as SensoryDetailResult;

      expect(result.sense, Sense.hear);
      expect(result.skew, SkewType.advantage);
      expect(result.title(en), 'Sensory Detail');
      expect(result.summary(en), 'You Hear something Dripping Behind');
    });

    test('emotional atmosphere keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'EmotionalAtmosphereResult',
        description: 'Emotional Atmosphere',
        dice: [3, 2],
        total: 5,
        interpretation: 'It causes Fear because it is getting closer',
        metadata: _emotionalMeta,
      )) as EmotionalAtmosphereResult;

      expect(result.title(en), 'Emotional Atmosphere');
      expect(result.summary(en), 'It causes Fear because it is getting closer');
      expect(result.positiveEmotion(en), 'Courage');
    });

    test('full immersion keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FullImmersionResult',
        description: 'Full Immersion',
        dice: [4, 1, 2, 3, 2],
        total: 12,
        interpretation:
            'You hear something dripping behind, and it causes fear because it is getting closer',
        metadata: {'sensory': _sensoryMeta, 'emotional': _emotionalMeta},
      )) as FullImmersionResult;

      expect(result.title(en), 'Full Immersion');
      expect(result.summary(en),
          'You hear something dripping behind, and it causes fear because it is getting closer');
    });
  });

  group('Saved results', () {
    test('full immersion survives a save', () {
      final original =
          Immersion(RollEngine(SeededRandom(7))).generateFullImmersion();
      final restored = RollResultFactory.fromJson(original.toJson())
          as FullImmersionResult;

      expect(restored.sensory.sense, original.sensory.sense);
      expect(restored.summary(en), original.summary(en));
      expect(restored.description, original.description);
    });

    test('older app versions still find English text in metadata', () {
      final result = SensoryDetailResult(
        senseRoll: 10,
        sense: Sense.feel,
        detailRoll: 10,
        whereRoll: 10,
        skew: SkewType.none,
      );
      final json = result.toJson();
      final meta = json['metadata'] as Map;

      expect(json['interpretation'], 'You Feel something Warm Under');
      expect(meta['sense'], 'Feel');
      expect(meta['detail'], 'Warm');
      expect(meta['where'], 'Under');
    });
  });

  test('sense comes from the first die', () {
    expect([for (var roll = 1; roll <= 10; roll++) Sense.fromRoll(roll).name], [
      'see', 'see', 'see', 'hear', 'hear', 'hear', 'smell', 'smell', 'feel', 'feel',
    ]);
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('sense names are frozen', () {
      expect(Sense.values.map((e) => e.name), ['see', 'hear', 'smell', 'feel']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final i = locale.translations.immersion;
      final tables = {
        'details.see': (i.details.see, en.immersion.details.see),
        'details.hear': (i.details.hear, en.immersion.details.hear),
        'details.smell': (i.details.smell, en.immersion.details.smell),
        'details.feel': (i.details.feel, en.immersion.details.feel),
        'where': (i.where, en.immersion.where),
        'negativeEmotions': (i.negativeEmotions, en.immersion.negativeEmotions),
        'positiveEmotions': (i.positiveEmotions, en.immersion.positiveEmotions),
        'causes': (i.causes, en.immersion.causes),
      };

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per die face', () {
          expect(table.length, english.length);
        });

        test('${locale.languageTag}: $name keeps equal rows equal', () {
          for (var a = 0; a < english.length; a++) {
            for (var b = a + 1; b < english.length; b++) {
              if (english[a] == english[b]) {
                expect(table[a], table[b], reason: 'rows ${a + 1}, ${b + 1}');
              }
            }
          }
        });
      }

      test('${locale.languageTag}: every sense has a label', () {
        for (final sense in Sense.values) {
          expect(sense.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
