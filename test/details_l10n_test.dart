import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/data/detail_guidance_data.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/details.dart';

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
      'type': 'details',
      'description': description,
      'diceResults': dice,
      'total': total,
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

RollResult _roundTrip(RollResult result) =>
    RollResultFactory.fromJson(result.toJson());

void main() {
  group('Sessions saved before localization', () {
    test('color result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DetailResult',
        description: 'Color',
        dice: [6],
        total: 6,
        interpretation: '🟥 Crimson Red',
        metadata: {
          'detailType': 'color',
          'result': 'Crimson Red',
          'roll': 6,
          'emoji': '🟥',
          'requiresFollowUp': false,
        },
      )) as DetailResult;

      expect(result.row, 6);
      expect(result.title(en), 'Color');
      expect(result.summary(en), '🟥 Crimson Red');
      expect(result.text(en), 'Crimson Red');
      expect(result.shortText(en), 'Crimson');
    });

    test('detail result recovers its modifier', () {
      final result = RollResultFactory.fromJson(_v1(
        'DetailResult',
        description: 'Detail',
        dice: [8, 3],
        total: 8,
        interpretation: 'Favors Thread',
        metadata: {
          'detailType': 'detail',
          'result': 'Favors Thread',
          'roll': 8,
          'secondRoll': 3,
          'skew': 'advantage',
          'requiresFollowUp': false,
        },
      )) as DetailResult;

      expect(result.modifier, DetailModifier.favorsThread);
      expect(result.skew, SkewType.advantage);
      expect(result.summary(en), 'Favors Thread');
      expect(result.guidance(en)?.followUpRoll, 'Roll on your Thread list');
    });

    test('text outside the table is kept as-is', () {
      final result = RollResultFactory.fromJson(_v1(
        'DetailResult',
        description: 'Color',
        dice: [0],
        total: 0,
        interpretation: 'Unknown',
        metadata: {'detailType': 'color', 'result': 'Unknown', 'roll': 0},
      )) as DetailResult;

      expect(result.row, isNull);
      expect(result.summary(en), 'Unknown');
      expect(result.shortText(en), 'Unknown');
    });

    test('property result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'PropertyResult',
        description: 'Property',
        dice: [3, 5],
        total: 8,
        interpretation: 'Familiarity (Major)',
        metadata: {'property': 'Familiarity', 'propertyRoll': 3, 'intensity': 5},
      )) as PropertyResult;

      expect(result.row, 3);
      expect(result.title(en), 'Property');
      expect(result.summary(en), 'Familiarity (Major)');
    });

    test('dual property result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DualPropertyResult',
        description: 'Properties',
        dice: [1, 6, 10, 1],
        total: 11,
        interpretation: 'Age (Maximum) + Weight (Minimal)',
        metadata: {
          'property1': 'Age',
          'property1Roll': 1,
          'intensity1': 6,
          'property2': 'Weight',
          'property2Roll': 10,
          'intensity2': 1,
        },
      )) as DualPropertyResult;

      expect(result.title(en), 'Properties');
      expect(result.summary(en), 'Age (Maximum) + Weight (Minimal)');
    });

    test('detail with a history follow-up keeps the follow-up', () {
      final result = RollResultFactory.fromJson(_v1(
        'DetailWithFollowUpResult',
        description: 'Detail',
        dice: [5, 4],
        total: 5,
        interpretation: 'History → Past Scene',
        metadata: {'detail': 'History', 'detailRoll': 5, 'history': 'Past Scene'},
      )) as DetailWithFollowUpResult;

      expect(result.detailResult.modifier, DetailModifier.history);
      expect(result.title(en), 'Detail');
      expect(result.summary(en), 'History → Past Scene');
      expect(result.followUpText(en), 'Past Scene');
      expect(result.diceResults, [5, 4]);
    });

    test('detail with a property follow-up keeps the follow-up', () {
      final result = RollResultFactory.fromJson(_v1(
        'DetailWithFollowUpResult',
        description: 'Detail',
        dice: [6, 2, 3],
        total: 6,
        interpretation: 'Property → Durability (Mundane)',
        metadata: {
          'detail': 'Property',
          'detailRoll': 6,
          'property': 'Durability',
          'propertyIntensity': 3,
        },
      )) as DetailWithFollowUpResult;

      expect(result.summary(en), 'Property → Durability (Mundane)');
      expect(result.diceResults, [6, 2, 3]);
    });

    test('skewed detail keeps its second roll', () {
      final result = RollResultFactory.fromJson(_v1(
        'DetailWithFollowUpResult',
        description: 'Detail',
        dice: [9, 2],
        total: 9,
        interpretation: 'Favors PC',
        metadata: {'detail': 'Favors PC', 'detailRoll': 9, 'skew': 'advantage'},
      )) as DetailWithFollowUpResult;

      expect(result.detailResult.secondRoll, 2);
      expect(result.diceResults, [9, 2]);
      expect(result.summary(en), 'Favors PC');
    });
  });

  group('Generators that are not localized yet', () {
    test('build results from English text', () {
      final color = DetailResult(
        detailType: DetailType.color,
        roll: 0,
        result: 'Cobalt Blue',
      );
      final property = PropertyResult(
        propertyRoll: 0,
        property: 'Unknown',
        intensityRoll: 1,
      );

      expect(color.row, 5);
      expect(color.result, 'Cobalt Blue');
      expect(property.property, 'Unknown');
      expect(property.intensityDescription, 'Minimal');
    });

    test('read the English tables', () {
      expect(Details.colors.first, 'Shade Black');
      expect(Details.properties.last, 'Weight');
      expect(Details.detailModifiers[4], 'History');
      expect(Details.histories.last, 'Current Action');
      expect(Details.colorEmoji.length, Details.colors.length);
    });
  });

  group('Saved results', () {
    test('follow-up rolls survive a save', () {
      for (var seed = 0; seed < 200; seed++) {
        final original =
            Details(RollEngine(SeededRandom(seed))).rollDetailWithFollowUp();
        final restored = _roundTrip(original) as DetailWithFollowUpResult;

        expect(restored.summary(en), original.summary(en));
        expect(restored.diceResults, original.diceResults);
        expect(restored.hasFollowUp, original.hasFollowUp);
      }
    });

    test('older app versions still find English text in metadata', () {
      final result = DetailResult(
        detailType: DetailType.color,
        roll: 6,
        row: 6,
        emoji: '🟥',
      );
      final json = result.toJson();

      expect(json['description'], 'Color');
      expect(json['interpretation'], '🟥 Crimson Red');
      expect((json['metadata'] as Map)['result'], 'Crimson Red');
    });

    test('property keeps English text for older app versions', () {
      final json = PropertyResult(propertyRoll: 7, row: 7, intensityRoll: 4)
          .toJson();

      expect(json['interpretation'], 'Size (Moderate)');
      expect((json['metadata'] as Map)['property'], 'Size');
    });
  });

  group('Guidance', () {
    test('keeps the English text', () {
      final emotion = DetailModifier.negativeEmotion.guidance(en);
      expect(emotion.prompt, 'What negative emotion does this evoke?');
      expect(emotion.followUpRoll, isNull);
      expect(emotion.skewNote,
          'Use the Immersion table\'s "and it causes" column for emotion ideas.');

      final npc = DetailModifier.disfavorsNpc.guidance(en);
      expect(npc.followUpRoll, 'Roll on your Character list');
      expect(npc.skewNote, isNull);

      final history = DetailModifier.history.guidance(en);
      expect(history.followUpRoll, 'Roll History (d10)');
      expect(history.skewNote,
          'Advantage → More recent. Disadvantage → Further in the past.');

      expect(DetailModifier.property.guidance(en).followUpRoll,
          'Roll Property (d10 + d6)');
      expect(DetailModifier.favorsPc.guidance(en).followUpRoll, isNull);
    });

    test('only History and Property need a follow-up roll', () {
      expect(
        DetailModifier.values.where((m) => m.requiresFollowUp),
        [DetailModifier.history, DetailModifier.property],
      );
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('detail type names are frozen', () {
      expect(DetailType.values.map((e) => e.name),
          ['color', 'property', 'detail', 'history']);
    });

    test('detail modifier names are frozen', () {
      expect(DetailModifier.values.map((e) => e.name), [
        'negativeEmotion',
        'disfavorsPc',
        'disfavorsThread',
        'disfavorsNpc',
        'history',
        'property',
        'favorsNpc',
        'favorsThread',
        'favorsPc',
        'positiveEmotion',
      ]);
    });

    test('skew names are frozen', () {
      expect(SkewType.values.map((e) => e.name),
          ['none', 'advantage', 'disadvantage']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final d = locale.translations.details;
      final tables = {
        'colors.full': ([for (final c in d.colors) c.full],
            [for (final c in en.details.colors) c.full]),
        'colors.short': ([for (final c in d.colors) c.short],
            [for (final c in en.details.colors) c.short]),
        'properties': (d.properties, en.details.properties),
        'intensities': (d.intensities, en.details.intensities),
        'histories': (d.histories, en.details.histories),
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

      test('${locale.languageTag}: every modifier has text', () {
        for (final modifier in DetailModifier.values) {
          final guidance = modifier.guidance(locale.translations);
          expect(modifier.label(locale.translations), isNotEmpty);
          expect(guidance.prompt, isNotEmpty);
          expect(guidance.examples, isNotEmpty);
        }
      });
    }
  });
}
