import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/challenge.dart';
import 'package:juice_roll/presets/dungeon_generator.dart';
import 'package:juice_roll/presets/wilderness.dart';
import 'package:juice_roll/ui/dialogs/wilderness_dialog.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1(
  String className, {
  required String type,
  required String description,
  required List<int> dice,
  required int total,
  String? interpretation,
  required Map<String, dynamic> metadata,
}) =>
    {
      'className': className,
      'type': type,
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
    test('area result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'WildernessAreaResult',
        type: 'weather',
        description: 'Wilderness Transition',
        dice: [1, 0, 0],
        total: 6,
        interpretation: 'Tropical Forest',
        metadata: {
          'environment': 'Forest',
          'envRoll': 6,
          'envFateDice': [1, 0],
          'typeName': 'Tropical',
          'typeRoll': 6,
          'typeFateDie': 0,
          'typeModifier': 3,
          'isTransition': true,
          'isManualSet': false,
          'previousEnvironment': 'Grassland',
          'newState': {'environmentRow': 6, 'typeRow': 6, 'isLost': false},
        },
      )) as WildernessAreaResult;

      expect(result.title(en), 'Wilderness Transition');
      expect(result.summary(en), 'Tropical Forest');
      expect(result.previousEnvironmentName(en), 'Grassland');
      expect(result.newState?.environmentRow, 6);
    });

    test('encounter with a text follow-up keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'WildernessEncounterResult',
        type: 'encounter',
        description: 'Wilderness Encounter',
        dice: [2],
        total: 2,
        interpretation: 'Monster',
        metadata: {
          'roll': 2,
          'encounter': 'Monster',
          'requiresFollowUp': true,
          'dieSize': 10,
          'skewUsed': 'straight',
          'wasLost': false,
          'becameLost': false,
          'becameFound': false,
          'isItalic': true,
          'followUpRoll': 4,
          'followUpResult': '3 Goblins',
          'followUpData': {'hasBoss': true, 'bossMonster': 'Ogre'},
        },
      )) as WildernessEncounterResult;

      expect(result.encounter, WildernessEncounter.monster);
      expect(result.title(en), 'Wilderness Encounter');
      expect(result.summary(en), 'Monster');
      expect(result.followUpText(en), '3 Goblins');
      expect(result.bossName(en), 'Ogre');
    });

    test('encounter "Settlement/Camp" is read by its label', () {
      final result = RollResultFactory.fromJson(_v1(
        'WildernessEncounterResult',
        type: 'encounter',
        description: 'Wilderness Encounter',
        dice: [8],
        total: 8,
        interpretation: 'Settlement/Camp',
        metadata: {'roll': 8, 'encounter': 'Settlement/Camp'},
      )) as WildernessEncounterResult;

      expect(result.encounter, WildernessEncounter.settlementCamp);
    });

    test('weather result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'WildernessWeatherResult',
        type: 'weather',
        description: 'Weather',
        dice: [3],
        total: 4,
        interpretation: 'Thunder Storm',
        metadata: {
          'baseRoll': 3,
          'environmentSkew': '-',
          'typeModifier': 1,
          'weatherRow': 4,
          'weather': 'Thunder Storm',
          'environment': 'Cavern',
          'typeName': 'Dark',
        },
      )) as WildernessWeatherResult;

      expect(result.title(en), 'Weather');
      expect(result.weatherName(en), 'Thunder Storm');
      expect(result.environmentRow, 3);
      expect(result.typeRow, 7);
    });

    test('detail result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'WildernessDetailResult',
        type: 'weather',
        description: 'Natural Hazard',
        dice: [4],
        total: 4,
        interpretation: 'Fog',
        metadata: {'detailType': 'Natural Hazard', 'roll': 4, 'result': 'Fog'},
      )) as WildernessDetailResult;

      expect(result.kind, WildernessDetailKind.naturalHazard);
      expect(result.title(en), 'Natural Hazard');
      expect(result.resultName(en), 'Fog');
    });

    test('monster level result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'MonsterLevelResult',
        type: 'encounter',
        description: 'Monster Level',
        dice: [5],
        total: 8,
        interpretation: 'Level 8 (+3@-)',
        metadata: {
          'baseRoll': 5,
          'modifier': 3,
          'advantageType': '-',
          'monsterLevel': 8,
        },
      )) as MonsterLevelResult;

      expect(result.title(en), 'Monster Level');
      expect(result.summary(en), 'Level 8 (+3@-)');
    });
  });

  group('Saved results', () {
    test('embedded follow-up survives a save', () {
      final wilderness = Wilderness();
      final hazard = wilderness.rollNaturalHazard();
      final encounter = WildernessEncounterResult(
        roll: 1,
        encounter: WildernessEncounter.naturalHazard,
        dieSize: 10,
        skewUsed: 'straight',
      ).withFollowUp(followUpRoll: hazard.roll, followUp: hazard);

      final restored = _roundTrip(encounter) as WildernessEncounterResult;

      expect(restored.encounter, WildernessEncounter.naturalHazard);
      expect(restored.followUp, isA<WildernessDetailResult>());
      expect(restored.followUpText(en), hazard.resultName(en));
    });

    test('older app versions still find English text in metadata', () {
      final result = Wilderness().initializeAt(6, typeRow: 6);
      final json = result.toJson();

      expect(json['description'], 'Set Wilderness Position');
      expect(json['interpretation'], 'Tropical Forest');
      expect((json['metadata'] as Map)['environment'], 'Forest');
    });
  });

  group('Dialog', () {
    testWidgets('monster level hint shows the formula the roll uses',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 4000);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(withTranslations(MaterialApp(
        home: Scaffold(
          body: WildernessDialog(
            wilderness: Wilderness(),
            // Mountains: +0@0. The dialog used to show 1d6+1@-.
            wildernessState: const WildernessState(
                environmentRow: 2, typeRow: 2, isLost: false),
            onRoll: (_) {},
            onStateChange: (_) {},
            dungeonGenerator: DungeonGenerator(),
            challenge: Challenge(),
          ),
        ),
      )));

      expect(find.text('Based on Mountains (1d6+0@0)', skipOffstage: false),
          findsOneWidget);
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('encounter names are frozen', () {
      expect(WildernessEncounter.values.map((e) => e.name), [
        'naturalHazard',
        'monster',
        'weather',
        'challenge',
        'dungeon',
        'riverRoad',
        'feature',
        'settlementCamp',
        'advancePlot',
        'destinationLost',
      ]);
    });

    test('detail kind names are frozen', () {
      expect(WildernessDetailKind.values.map((e) => e.name),
          ['naturalHazard', 'feature']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final w = locale.translations.wilderness;
      final tables = {
        'environments': (w.environments, en.wilderness.environments),
        'types': (w.types, en.wilderness.types),
        'weather': (w.weather, en.wilderness.weather),
        'naturalHazards': (w.naturalHazards, en.wilderness.naturalHazards),
        'features': (w.features, en.wilderness.features),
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

      test('${locale.languageTag}: every encounter has a label', () {
        for (final encounter in WildernessEncounter.values) {
          expect(encounter.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
