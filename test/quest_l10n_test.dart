import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/quest.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1({
  required String description,
  required List<int> dice,
  required String interpretation,
  required Map<String, dynamic> metadata,
}) =>
    {
      'className': 'QuestResult',
      'type': 'quest',
      'description': description,
      'diceResults': dice,
      'total': dice.fold(0, (a, b) => a + b),
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

void main() {
  group('Sessions saved before localization', () {
    test('quest with expansions keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        description: 'Hidden',
        dice: [6, 7, 6, 9, 5, 4, 10],
        interpretation:
            'Infiltrate the Hidden Soldier (Person) On Top Of the Desert (Environment)',
        metadata: {
          'objective': 'Infiltrate',
          'objectiveRoll': 6,
          'description': 'Hidden',
          'descriptionRoll': 7,
          'focus': 'Person',
          'focusRoll': 6,
          'focusExpanded': 'Soldier',
          'focusSubRoll': 9,
          'preposition': 'On Top Of',
          'prepositionRoll': 5,
          'location': 'Environment',
          'locationRoll': 4,
          'locationExpanded': 'Desert',
          'locationSubRoll': 10,
        },
      )) as QuestResult;

      expect(result.title(en), 'Quest');
      expect(result.summary(en),
          'Infiltrate the Hidden Soldier (Person) On Top Of the Desert (Environment)');
      expect(result.focus, QuestFocus.person);
      expect(result.location, QuestLocation.environment);
      expect(result.focusExpanded(en), 'Soldier');
      expect(result.locationExpanded(en), 'Desert');
    });

    test('quest saved without rolls is read by its labels', () {
      final result = RollResultFactory.fromJson(_v1(
        description: 'Colorful',
        dice: [8, 3, 9, 4, 6, 9, 8, 7],
        interpretation:
            'Negotiate the Midas Gold (Colorful) Forest (Environment) Outside Of the WolfFall (Settlement)',
        metadata: {
          'objective': 'Negotiate',
          'description': 'Colorful',
          'descriptionExpanded': 'Midas Gold',
          'descriptionSubRoll': 9,
          'focus': 'Environment',
          'focusExpanded': 'Forest',
          'focusSubRoll': 6,
          'preposition': 'Outside Of',
          'location': 'Settlement',
          'locationExpanded': 'WolfFall',
          'locationSubRoll': 7,
        },
      )) as QuestResult;

      expect(result.objectiveRoll, 8);
      expect(result.descriptionRoll, 3);
      expect(result.focus, QuestFocus.environment);
      expect(result.prepositionRoll, 9);
      expect(result.location, QuestLocation.settlement);
      expect(result.summary(en),
          'Negotiate the Midas Gold (Colorful) Forest (Environment) Outside Of the WolfFall (Settlement)');
    });
  });

  group('Saved results', () {
    test('quest survives a save', () {
      for (var seed = 0; seed < 50; seed++) {
        final quest = Quest(RollEngine(SeededRandom(seed))).generate();
        final restored =
            RollResultFactory.fromJson(quest.toJson()) as QuestResult;

        expect(restored.summary(en), quest.summary(en));
        expect(restored.diceResults, quest.diceResults);
      }
    });

    test('dungeon and settlement names are stored as results', () {
      var found = 0;
      for (var seed = 0; seed < 500; seed++) {
        final quest = Quest(RollEngine(SeededRandom(seed))).generate();
        if (quest.focusName == null && quest.locationName == null) continue;
        found++;
        final restored =
            RollResultFactory.fromJson(quest.toJson()) as QuestResult;

        expect(restored.focusName?.summary(en), quest.focusName?.summary(en));
        expect(restored.locationName?.summary(en),
            quest.locationName?.summary(en));
        expect(restored.summary(en), quest.summary(en));
      }
      expect(found, greaterThan(0));
    });

    test('older app versions still find English text in metadata', () {
      final quest = Quest(RollEngine(SeededRandom(0))).generate();
      final json = quest.toJson();
      final meta = json['metadata'] as Map<String, dynamic>;

      expect(json['description'], 'Quest');
      expect(json['interpretation'],
          'Infiltrate the Hidden Soldier (Person) On Top Of the Desert (Environment)');
      expect(meta['objective'], 'Infiltrate');
      expect(meta['description'], 'Hidden');
      expect(meta['focus'], 'Person');
      expect(meta['focusExpanded'], 'Soldier');
      expect(meta['preposition'], 'On Top Of');
      expect(meta['location'], 'Environment');
      expect(meta['locationExpanded'], 'Desert');
    });
  });

  group('Table order', () {
    // Enums map d10 rolls to rows by position. Reordering one shifts rows.
    test('focus rows are frozen', () {
      expect(QuestFocus.values.map((e) => e.name), [
        'enemy',
        'monster',
        'event',
        'environment',
        'community',
        'person',
        'information',
        'location',
        'object',
        'ally',
      ]);
    });

    test('location rows are frozen', () {
      expect(QuestLocation.values.map((e) => e.name), [
        'community',
        'dungeonFeature',
        'dungeon',
        'environment',
        'event',
        'naturalHazard',
        'outpost',
        'settlement',
        'transportation',
        'wildernessFeature',
      ]);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final q = locale.translations.quest;
      final tables = {
        'objectives': (q.objectives, en.quest.objectives),
        'descriptions': (q.descriptions, en.quest.descriptions),
        'prepositions': (q.prepositions, en.quest.prepositions),
      };

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per die face', () {
          expect(table.length, english.length);
        });
      }

      test('${locale.languageTag}: every focus and location has a label', () {
        for (final focus in QuestFocus.values) {
          expect(focus.label(locale.translations), isNotEmpty);
        }
        for (final location in QuestLocation.values) {
          expect(location.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
