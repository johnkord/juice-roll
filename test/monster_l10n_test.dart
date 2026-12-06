import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/monster_encounter.dart';
import 'package:juice_roll/presets/wilderness.dart';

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
      'type': 'encounter',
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

FullMonsterEncounterResult _fullEncounter({bool hasBoss = true}) =>
    FullMonsterEncounterResult(
      diceResults: [3, 4, 4],
      row: 3,
      difficulty: hasBoss ? MonsterDifficulty.boss : MonsterDifficulty.hard,
      hasBoss: hasBoss,
      monsters: [
        MonsterCount(row: 3, column: 1, count: 2, skewSymbol: '-'),
        MonsterCount(row: 3, column: 2, count: 0, skewSymbol: '+'),
        MonsterCount(row: 3, column: 3, count: 3, skewSymbol: '+'),
      ],
      environmentRow: 6,
      environmentFormula: '+2@0',
      wasDoubles: hasBoss,
    );

void main() {
  group('English text', () {
    test('full encounter', () {
      final result = _fullEncounter();

      expect(result.description, 'Monster Encounter');
      expect(result.interpretation,
          '1× Hobgoblin Captain (Boss), 2× Worg (2× CR), 3× Bugbear (½ CR)');
      expect(result.summary(en), result.interpretation);
      expect(result.encounterSummary,
          '1 Hobgoblin Captain (Boss)\n2 Worg (2× CR)\n3 Bugbear (½ CR)');
      expect(result.bossName(en), 'Hobgoblin Captain');
    });

    test('full encounter without monsters', () {
      final result = FullMonsterEncounterResult(
        diceResults: [1, 2, 3],
        row: 0,
        difficulty: MonsterDifficulty.easy,
        hasBoss: false,
        monsters: [MonsterCount(row: 0, column: 1, count: 0, skewSymbol: '-')],
        environmentRow: 1,
        environmentFormula: '+0@-',
        wasDoubles: false,
      );

      expect(result.interpretation, 'No monsters');
      expect(result.encounterSummary, 'No monsters appeared');
      expect(result.bossName(en), isNull);
    });

    test('single encounter', () {
      final result = MonsterEncounter.rollEncounter(
          forcedRow: 2, forcedDifficulty: MonsterDifficulty.easy);

      expect(result.title(en), 'Monster Encounter');
      expect(result.monsterName(en), 'Giant Spider (2× CR)');
      expect(result.summary(en), 'Giant Spider (2× CR) 💀');
    });

    test('doubles mark follows the deadly mark', () {
      final result = MonsterEncounterResult(
        diceResults: [3, 3],
        row: 2,
        difficulty: MonsterDifficulty.boss,
        isDeadly: true,
        wasDoubles: true,
      );

      expect(result.interpretation, 'Drider 💀 (Doubles!)');
    });

    test('tracks', () {
      final result = MonsterTracksResult(diceResults: [3], row: 0, modifier: 2);

      expect(result.title(en), 'Monster Tracks');
      expect(result.summary(en), 'Wolf (½ CR) (modifier: 2)');
    });

    test('difficulty labels', () {
      expect(MonsterDifficulty.values.map((d) => d.label(en)),
          ['Easy (1-4)', 'Medium (5-8)', 'Hard (9-0)', 'Boss (Doubles)']);
    });
  });

  group('Sessions saved before localization', () {
    test('full encounter keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FullMonsterEncounterResult',
        description: 'Monster Encounter',
        dice: [3, 4, 4],
        total: 4,
        interpretation: '1× Hobgoblin Captain (Boss), 2× Worg (2× CR)',
        metadata: {
          'row': 3,
          'difficulty': 'boss',
          'hasBoss': true,
          'bossMonster': 'Hobgoblin Captain',
          'monsters': [
            {
              'name': 'Worg (2× CR)',
              'count': 2,
              'code': '- Worg',
              'skewSymbol': '-',
            },
            // Saved before codes were stored.
            {'name': 'Bugbear (½ CR)', 'count': 1, 'skewSymbol': '+'},
            {'name': 'Mystery Beast', 'count': 4},
          ],
          'environmentRow': 6,
          'environmentFormula': '+2@0',
          'wasDoubles': true,
        },
      )) as FullMonsterEncounterResult;

      expect(result.monsters.map((m) => m.column), [1, 3, null]);
      expect(result.monsters.map((m) => m.name(en)),
          ['Worg (2× CR)', 'Bugbear (½ CR)', 'Mystery Beast']);
      expect(result.bossName(en), 'Hobgoblin Captain');
      expect(result.summaryText(en),
          '1 Hobgoblin Captain (Boss)\n2 Worg (2× CR)\n1 Bugbear (½ CR)\n4 Mystery Beast');
    });

    test('single encounter keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'MonsterEncounterResult',
        description: 'Monster Encounter',
        dice: [3, 2],
        total: 3,
        interpretation: 'Giant Spider (2× CR) 💀',
        metadata: {
          'row': 2,
          'difficulty': 'easy',
          'monster': 'Giant Spider (2× CR)',
          'isDeadly': true,
          'difficultyRoll': 2,
          'wasDoubles': false,
        },
      )) as MonsterEncounterResult;

      expect(result.title(en), 'Monster Encounter');
      expect(result.summary(en), 'Giant Spider (2× CR) 💀');
    });

    test('tracks keep their text', () {
      final result = RollResultFactory.fromJson(_v1(
        'MonsterTracksResult',
        description: 'Monster Tracks',
        dice: [3, 4, 6],
        total: 2,
        interpretation: 'Goblin (½ CR) (modifier: 2)',
        metadata: {'row': 3, 'tracks': 'Goblin (½ CR)', 'modifier': 2},
      )) as MonsterTracksResult;

      expect(result.title(en), 'Monster Tracks');
      expect(result.tracksName(en), 'Goblin (½ CR)');
      expect(result.summary(en), 'Goblin (½ CR) (modifier: 2)');
    });
  });

  group('Saved results', () {
    test('older app versions still find English text in metadata', () {
      final meta = _fullEncounter().toJson()['metadata'] as Map;
      final monsters = (meta['monsters'] as List).cast<Map>();

      expect(meta['bossMonster'], 'Hobgoblin Captain');
      expect(monsters.first['name'], 'Worg (2× CR)');
      expect(monsters.first['code'], '- Worg');

      final single = MonsterEncounter.getMonster(2, MonsterDifficulty.easy);
      expect((single.toJson()['metadata'] as Map)['monster'],
          'Giant Spider (2× CR)');

      final tracks = MonsterTracksResult(diceResults: [1], row: 0, modifier: 0);
      expect((tracks.toJson()['metadata'] as Map)['tracks'], 'Wolf (½ CR)');
    });

    test('full encounter survives a save', () {
      final original = _fullEncounter();
      final restored = _roundTrip(original) as FullMonsterEncounterResult;

      expect(restored.monsters.map((m) => m.column), [1, 2, 3]);
      expect(restored.summary(en), original.summary(en));
      expect(restored.summaryText(en), original.summaryText(en));
    });

    test('as a wilderness follow-up', () {
      final encounter = WildernessEncounterResult(
        roll: 2,
        encounter: WildernessEncounter.monster,
      ).withFollowUp(followUpRoll: 4, followUp: _fullEncounter());

      final restored = _roundTrip(encounter) as WildernessEncounterResult;

      expect(restored.followUp, isA<FullMonsterEncounterResult>());
      expect(restored.bossName(en), 'Hobgoblin Captain');
      expect(restored.followUpText(en), _fullEncounter().encounterSummary);
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('difficulty names are frozen', () {
      expect(MonsterDifficulty.values.map((e) => e.name),
          ['easy', 'medium', 'hard', 'boss']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final monsters = locale.translations.monster.monsters;
      final english = en.monster.monsters;

      test('${locale.languageTag}: monster table has 12 rows of 5', () {
        expect(monsters.length, english.length);
        for (final row in monsters) {
          expect(row.length, 5);
        }
      });

      test('${locale.languageTag}: monster table keeps equal names equal', () {
        final flatEnglish = english.expand((row) => row).toList();
        final flat = monsters.expand((row) => row).toList();
        for (var i = 0; i < flatEnglish.length; i++) {
          for (var j = i + 1; j < flatEnglish.length; j++) {
            if (flatEnglish[i] == flatEnglish[j]) {
              expect(flat[i], flat[j], reason: 'cells $i, $j');
            }
          }
        }
      });

      test('${locale.languageTag}: every difficulty has a label', () {
        for (final difficulty in MonsterDifficulty.values) {
          expect(difficulty.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
