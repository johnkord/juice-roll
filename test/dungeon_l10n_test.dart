import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/dungeon_generator.dart';
import 'package:juice_roll/ui/widgets/result_displays/result_displays.dart';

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
      'type': 'dungeon',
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
    test('dungeon name keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonNameResult',
        description: 'Dungeon Name',
        dice: [8, 7, 5],
        total: 20,
        interpretation: 'Ruins of the Shattered Lies',
        metadata: {
          'dungeonType': 'Ruins',
          'description': 'Shattered',
          'subject': 'Lies',
        },
      )) as DungeonNameResult;

      expect(result.title(en), 'Dungeon Name');
      expect(result.summary(en), 'Ruins of the Shattered Lies');
      expect(result.displayName(en), 'Ruins of the Shattered Lies');
    });

    test('skewed detail roll finds its row by text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonDetailResult',
        description: 'Passage (d6@+)',
        dice: [2, 4],
        total: 4,
        interpretation: 'Long',
        metadata: {'detailType': 'Passage', 'result': 'Long'},
      )) as DungeonDetailResult;

      expect(result.kind, DungeonDetailKind.passage);
      expect(result.roll, 4);
      expect(result.title(en), 'Passage (d6@+)');
      expect(result.summary(en), 'Long');
    });

    test('detail roll without dice in its title keeps it', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonDetailResult',
        description: 'Dungeon Feature',
        dice: [3],
        total: 3,
        interpretation: 'Mushrooms',
        metadata: {'detailType': 'Feature', 'result': 'Mushrooms'},
      )) as DungeonDetailResult;

      expect(result.kind, DungeonDetailKind.feature);
      expect(result.title(en), 'Dungeon Feature');
      expect(result.summary(en), 'Mushrooms');
    });

    test('area keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonAreaResult',
        description: 'Dungeon Area (Entering (1d10@-))',
        dice: [3, 3],
        total: 3,
        interpretation: 'Large Chamber: 3 Doors (DOUBLES! Switch to Exploring)',
        metadata: {
          'phase': 'entering',
          'areaType': 'Large Chamber: 3 Doors',
          'isDoubles': true,
          'phaseChange': true,
        },
      )) as DungeonAreaResult;

      expect(result.areaType, DungeonAreaType.largeChamber3Doors);
      expect(result.title(en), 'Dungeon Area (Entering (1d10@-))');
      expect(result.summary(en),
          'Large Chamber: 3 Doors (DOUBLES! Switch to Exploring)');
    });

    test('full area keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FullDungeonAreaResult',
        description: 'Dungeon Area',
        dice: [6, 9, 3],
        total: 12,
        interpretation: 'Connection to Previous Area (Flooded)',
        metadata: {
          'areaPhase': 'exploring',
          'areaRoll1': 6,
          'areaRoll2': 9,
          'areaChosenRoll': 9,
          'areaType': 'Connection to Previous Area',
          'areaIsDoubles': false,
          'areaPhaseChange': false,
          'conditionDetailType': 'Condition',
          'conditionRoll': 3,
          'conditionResult': 'Flooded',
          'conditionDiceResults': [3],
        },
      )) as FullDungeonAreaResult;

      expect(result.title(en), 'Dungeon Area');
      expect(result.summary(en), 'Connection to Previous Area (Flooded)');
      expect(result.condition.title(en), 'Dungeon Condition');
    });

    test('monster keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonMonsterResult',
        description: 'Dungeon Monster',
        dice: [1, 7],
        total: 8,
        interpretation: 'Agile creature with Magic',
        metadata: {'descriptor': 'Agile', 'ability': 'Magic'},
      ));

      expect(result.title(en), 'Dungeon Monster');
      expect(result.summary(en), 'Agile creature with Magic');
    });

    test('trap keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonTrapResult',
        description: 'Dungeon Trap',
        dice: [10, 6],
        total: 16,
        interpretation: 'Trigger trap with Fire',
        metadata: {'action': 'Trigger', 'subject': 'Fire'},
      ));

      expect(result.title(en), 'Dungeon Trap');
      expect(result.summary(en), 'Trigger trap with Fire');
    });

    test('trap encounter keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonEncounterResult',
        description: 'Dungeon Encounter',
        dice: [7, 1, 6],
        total: 7,
        interpretation: 'Trap: Ambush trap with Fire',
        metadata: {
          'encounterType': 'Trap',
          'encounterDetailType': 'Encounter',
          'encounterRoll': 7,
          'encounterDiceResults': [7],
          'trapActionRoll': 1,
          'trapAction': 'Ambush',
          'trapSubjectRoll': 6,
          'trapSubject': 'Fire',
        },
      )) as DungeonEncounterResult;

      expect(result.encounterRoll.encounterType, DungeonEncounterType.trap);
      expect(result.title(en), 'Dungeon Encounter');
      expect(result.summary(en), 'Trap: Ambush trap with Fire');
    });

    test('natural hazard encounter keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DungeonEncounterResult',
        description: 'Dungeon Encounter',
        dice: [2, 4],
        total: 2,
        interpretation: 'Natural Hazard: Fog',
        metadata: {
          'encounterType': 'Natural Hazard',
          'encounterDetailType': 'Encounter',
          'encounterRoll': 2,
          'encounterDiceResults': [2],
          'hazardDetailType': 'Natural Hazard',
          'hazardRoll': 4,
          'hazardResult': 'Fog',
          'hazardDiceResults': [4],
        },
      )) as DungeonEncounterResult;

      expect(result.naturalHazard?.kind, DungeonDetailKind.naturalHazard);
      expect(result.summary(en), 'Natural Hazard: Fog');
    });

    test('two-pass area keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'TwoPassAreaResult',
        description: 'Two-Pass Map (1d10@+ until 1st doubles)',
        dice: [1, 10, 10, 9],
        total: 10,
        interpretation: 'Passage (Pristine) via 3-Way Intersection',
        metadata: {
          'roll1': 1,
          'roll2': 10,
          'chosenRoll': 10,
          'areaType': 'Passage',
          'isDoubles': false,
          'hadFirstDoubles': false,
          'isSecondDoubles': false,
          'stopMapGeneration': false,
          'conditionDetailType': 'Condition',
          'conditionRoll': 10,
          'conditionResult': 'Pristine',
          'conditionDiceResults': [10],
          'passageDetailType': 'Passage',
          'passageRoll': 9,
          'passageResult': '3-Way Intersection',
          'passageDiceResults': [9],
        },
      )) as TwoPassAreaResult;

      expect(result.title(en), 'Two-Pass Map (1d10@+ until 1st doubles)');
      expect(result.summary(en), 'Passage (Pristine) via 3-Way Intersection');
    });

    test('trap procedure keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'TrapProcedureResult',
        description: 'Trap Procedure',
        dice: [5, 9, 4, 2],
        total: 14,
        interpretation: 'Lure trap with Poison\nPerception DC 14 (Easy)\n'
            'Searching (10 min, @+): Pass=AVOID, Fail=LOCATE',
        metadata: {
          'trapActionRoll': 5,
          'trapAction': 'Lure',
          'trapSubjectRoll': 9,
          'trapSubject': 'Poison',
          'isSearching': true,
          'dcRoll': 4,
          'dcRolls': [4, 2],
          'dc': 14,
          'dcSkew': 'advantage',
          'passOutcome': 'AVOID',
          'failOutcome': 'LOCATE',
        },
      )) as TrapProcedureResult;

      expect(result.title(en), 'Trap Procedure');
      expect(
          result.summary(en),
          'Lure trap with Poison\nPerception DC 14 (Easy)\n'
          'Searching (10 min, @+): Pass=AVOID, Fail=LOCATE');
      expect(result.passOutcome, TrapOutcome.avoid);
    });
  });

  group('Saved results', () {
    test('child roll keeps its dice in the title after a save', () {
      for (var seed = 0; seed < 200; seed++) {
        final dungeon = DungeonGenerator(RollEngine(SeededRandom(seed)));
        final result = dungeon.rollFullEncounter(isLingering: true);
        if (result.naturalHazard == null) continue;

        final restored = _roundTrip(result) as DungeonEncounterResult;
        expect(restored.naturalHazard!.title(en), 'Natural Hazard (d6)');
        expect(restored.summary(en), result.summary(en));
        return;
      }
      fail('Should find a Natural Hazard encounter within 200 seeds');
    });

    test('skewed detail roll keeps its row and title after a save', () {
      final result = DungeonGenerator(RollEngine(SeededRandom(7)))
          .generateCondition(useD6: true, skew: AdvantageType.disadvantage);

      final restored = _roundTrip(result) as DungeonDetailResult;

      expect(restored.roll, result.roll);
      expect(restored.title(en), 'Condition (d6@-)');
      expect(restored.diceResults, result.diceResults);
    });

    test('area and full area keep their passage after a save', () {
      final passage = DungeonDetailResult(
        kind: DungeonDetailKind.passage,
        roll: 5,
        dieSize: 6,
        skew: AdvantageType.advantage,
        diceResultsList: [2, 5],
      );
      final area = DungeonAreaResult(
        phase: DungeonPhase.exploring,
        roll1: 4,
        roll2: 9,
        chosenRoll: 4,
        isDoubles: false,
        phaseChange: false,
        passage: passage,
      );
      final full = FullDungeonAreaResult(
        area: area,
        condition: DungeonDetailResult(
            kind: DungeonDetailKind.condition, roll: 3, dieSize: 10),
      );

      for (final restored in [
        (_roundTrip(area) as DungeonAreaResult).passage,
        (_roundTrip(full) as FullDungeonAreaResult).area.passage,
      ]) {
        expect(restored, isNotNull);
        expect(restored!.kind, DungeonDetailKind.passage);
        expect(restored.roll, 5);
        expect(restored.title(en), 'Passage (d6@+)');
        expect(restored.diceResults, [2, 5]);
      }
    });

    testWidgets('detail card names the die it rolled', (tester) async {
      ResultDisplayRegistry.clear();
      registerAllDisplayBuilders();
      final cases = {
        'd6: 4': DungeonDetailResult(
            kind: DungeonDetailKind.passage, roll: 4, dieSize: 6),
        'd10: 3': DungeonDetailResult(kind: DungeonDetailKind.feature, roll: 3),
      };

      for (final MapEntry(key: label, value: result) in cases.entries) {
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
              body: ResultDisplayRegistry.build(result, ThemeData(), en)!),
        ));
        expect(find.text(label), findsOneWidget);
      }
    });

    test('older app versions still find English text in metadata', () {
      final result = TwoPassAreaResult(
        roll1: 5,
        roll2: 5,
        chosenRoll: 5,
        isDoubles: true,
        hadFirstDoubles: true,
        isSecondDoubles: true,
        stopMapGeneration: true,
        condition: DungeonDetailResult(
            kind: DungeonDetailKind.condition, roll: 6, dieSize: 10),
      );
      final json = result.toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], 'Two-Pass Map (2nd DOUBLES - STOP!)');
      expect(
          json['interpretation'],
          'Small Chamber: 1 Door (Expected) [2nd DOUBLES - All unrevealed '
          'paths become Small Chamber: 1 Door]');
      expect(meta['areaType'], 'Small Chamber: 1 Door');
      expect(meta['conditionDetailType'], 'Condition');
      expect(meta['conditionResult'], 'Expected');
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('advantage type names are frozen', () {
      expect(AdvantageType.values.map((e) => e.name),
          ['none', 'advantage', 'disadvantage']);
    });

    test('phase names are frozen', () {
      expect(DungeonPhase.values.map((e) => e.name), ['entering', 'exploring']);
    });

    test('detail kind names are frozen', () {
      expect(DungeonDetailKind.values.map((e) => e.name), [
        'passage',
        'condition',
        'encounter',
        'feature',
        'naturalHazard',
      ]);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;
      final d = t.dungeon;
      final tables = {
        'passages': (d.passages, en.dungeon.passages),
        'conditions': (d.conditions, en.dungeon.conditions),
        'names.types': (d.names.types, en.dungeon.names.types),
        'names.descriptions':
            (d.names.descriptions, en.dungeon.names.descriptions),
        'names.subjects': (d.names.subjects, en.dungeon.names.subjects),
        'monster.descriptors':
            (d.monster.descriptors, en.dungeon.monster.descriptors),
        'monster.abilities': (d.monster.abilities, en.dungeon.monster.abilities),
        'trap.actions': (d.trap.actions, en.dungeon.trap.actions),
        'trap.subjects': (d.trap.subjects, en.dungeon.trap.subjects),
        'features': (d.features, en.dungeon.features),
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

      test('${locale.languageTag}: every enum value has a label', () {
        final labels = [
          for (final v in DungeonAreaType.values) v.label(t),
          for (final v in DungeonEncounterType.values) v.label(t),
          for (final v in DungeonDetailKind.values) v.label(t),
          for (final v in TrapOutcome.values) v.label(t),
          for (final v in TrapOutcome.values) v.description(t),
          for (final v in DungeonPhase.values) v.label(t),
        ];
        expect(labels, everyElement(isNotEmpty));
      });
    }
  });
}
