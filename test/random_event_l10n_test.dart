import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/random_event.dart';
import 'package:juice_roll/ui/dialogs/random_tables_dialog.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1(
  String className, {
  required String description,
  required List<int> dice,
  String? interpretation,
  required Map<String, dynamic> metadata,
}) =>
    {
      'className': className,
      'type': 'randomEvent',
      'description': description,
      'diceResults': dice,
      'total': dice.fold<int>(0, (a, b) => a + b),
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

RollResult _roundTrip(RollResult result) =>
    RollResultFactory.fromJson(result.toJson());

void main() {
  group('Sessions saved before localization', () {
    test('random event keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'RandomEventResult',
        description: 'Random Event',
        dice: [9, 10, 1],
        interpretation: 'Plot Armor: Strange Ambush',
        metadata: {
          'focus': 'Plot Armor',
          'focusRoll': 9,
          'modifier': 'Strange',
          'modifierRoll': 10,
          'idea': 'Ambush',
          'ideaRoll': 1,
          'ideaCategory': 'Event',
        },
      )) as RandomEventResult;

      expect(result.eventFocus, EventFocus.plotArmor);
      expect(result.category, IdeaCategory.event);
      expect(result.title(en), 'Random Event');
      expect(result.summary(en), 'Plot Armor: Strange Ambush');
    });

    test('a word that matches no row is shown as saved', () {
      final result = RollResultFactory.fromJson(_v1(
        'RandomEventResult',
        description: 'Random Event',
        dice: [1, 1, 1],
        metadata: {
          'focus': 'Advance Time',
          'focusRoll': 1,
          'modifier': 'Change',
          'modifierRoll': 1,
          'idea': 'Dragon',
          'ideaRoll': 1,
          'ideaCategory': 'Idea',
        },
      )) as RandomEventResult;

      expect(result.ideaText(en), 'Dragon');
      expect(result.summary(en), 'Advance Time: Change Dragon');
      expect(_roundTrip(result).summary(en), 'Advance Time: Change Dragon');
    });

    test('idea result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'IdeaResult',
        description: 'Person',
        dice: [9, 6],
        interpretation: 'Stop Noble',
        metadata: {
          'modifier': 'Stop',
          'modifierRoll': 9,
          'idea': 'Noble',
          'ideaRoll': 6,
          'ideaCategory': 'Person',
        },
      )) as IdeaResult;

      expect(result.category, IdeaCategory.person);
      expect(result.title(en), 'Person');
      expect(result.summary(en), 'Stop Noble');
    });

    test('focus result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'RandomEventFocusResult',
        description: 'Random Event Focus',
        dice: [8],
        interpretation: 'NPC Action',
        metadata: {'focus': 'NPC Action', 'focusRoll': 8},
      )) as RandomEventFocusResult;

      expect(result.eventFocus, EventFocus.npcAction);
      expect(result.title(en), 'Random Event Focus');
      expect(result.summary(en), 'NPC Action');
    });

    test('single table result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'SingleTableResult',
        description: 'Object',
        dice: [10],
        interpretation: 'Skull',
        metadata: {'tableName': 'Object', 'result': 'Skull', 'roll': 10},
      )) as SingleTableResult;

      expect(result.table, RandomTable.object);
      expect(result.title(en), 'Object');
      expect(result.summary(en), 'Skull');
    });

    test('Fate Check events restore from English text', () {
      // Fate Check saves the event without its idea category.
      final result = RandomEventResult.fromEnglish(
        focus: 'Remote Event',
        focusRoll: 10,
        modifier: 'Mundane',
        modifierRoll: 6,
        idea: 'Priest',
        ideaRoll: 7,
      );

      expect(result.eventFocus, EventFocus.remoteEvent);
      expect(result.category, IdeaCategory.person);
      expect(result.eventFocus.label(en), 'Remote Event');
      expect(result.modifierText(en), 'Mundane');
      expect(result.ideaText(en), 'Priest');
    });
  });

  group('Saved results', () {
    test('a random event survives a save', () {
      final result = RandomEvent(RollEngine(SeededRandom(7))).generate();
      final restored = _roundTrip(result) as RandomEventResult;

      expect(restored.eventFocus, result.eventFocus);
      expect(restored.category, result.category);
      expect(restored.summary(en), result.summary(en));
    });

    test('older app versions still find English text in metadata', () {
      final result = RandomEventResult.rolled(
        focusRoll: 9,
        eventFocus: EventFocus.plotArmor,
        modifierRoll: 10,
        modifierWord: const TableWord(10),
        ideaRoll: 1,
        category: IdeaCategory.event,
        ideaWord: const TableWord(1),
      );
      final json = result.toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], 'Random Event');
      expect(json['interpretation'], 'Plot Armor: Strange Ambush');
      expect(meta['focus'], 'Plot Armor');
      expect(meta['modifier'], 'Strange');
      expect(meta['idea'], 'Ambush');
      expect(meta['ideaCategory'], 'Event');
    });

    test('single table result keeps English for older app versions', () {
      final result = RandomEvent(RollEngine(SeededRandom(1))).rollObject();
      final meta = result.toJson()['metadata'] as Map;

      expect(meta['tableName'], 'Object');
      expect(en.randomEvent.objects, contains(meta['result']));
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('event focus names are frozen', () {
      expect(EventFocus.values.map((e) => e.name), [
        'advanceTime',
        'closeThread',
        'convergeThread',
        'divergeThread',
        'immersion',
        'keyedEvent',
        'newCharacter',
        'npcAction',
        'plotArmor',
        'remoteEvent',
      ]);
    });

    test('idea category names are frozen', () {
      expect(IdeaCategory.values.map((e) => e.name),
          ['idea', 'event', 'person', 'object']);
    });

    test('table names are frozen', () {
      expect(RandomTable.values.map((e) => e.name),
          ['modifier', 'idea', 'event', 'person', 'object']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;
      final r = t.randomEvent;
      final tables = {
        'modifiers': (r.modifiers, en.randomEvent.modifiers),
        'ideas': (r.ideas, en.randomEvent.ideas),
        'events': (r.events, en.randomEvent.events),
        'people': (r.people, en.randomEvent.people),
        'objects': (r.objects, en.randomEvent.objects),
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

      test('${locale.languageTag}: every focus has its texts', () {
        for (final focus in EventFocus.values) {
          expect(focus.label(t), isNotEmpty);
          expect(focus.description(t), isNotEmpty);
          expect(focus.prompt(t), isNotEmpty);
          expect(focus.extendedGuidance(t), isNotEmpty);
        }
      });

      test('${locale.languageTag}: every category has a description', () {
        for (final category in IdeaCategory.values) {
          expect(category.description(t), isNotEmpty);
        }
      });
    }
  });

  testWidgets('Random Tables dialog shows its English text', (tester) async {
    tester.view.physicalSize = const Size(1600, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(withTranslations(MaterialApp(
      home: Scaffold(
        body: RandomTablesDialog(randomEvent: RandomEvent(), onRoll: (_) {}),
      ),
    )));

    expect(find.text('Random Tables'), findsOneWidget);
    expect(find.text('Stop Food, Strange Resource, Increase Attention'),
        findsOneWidget);
    expect(
        find.text(
            'Change, Continue, Decrease, Extra, Increase, Stop, Strange...'),
        findsOneWidget);
    expect(find.text('1-3: Idea, 4-6: Event\n7-8: Person, 9-0: Object'),
        findsOneWidget);
    expect(find.text('+ Person'), findsOneWidget);

    await tester.ensureVisible(find.text('Event Focus Reference'));
    await tester.tap(find.text('Event Focus Reference'));
    await tester.pump();
    expect(find.text('Plot Armor'), findsOneWidget);
  });
}
