import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/details.dart' show SkewType;
import 'package:juice_roll/presets/extended_npc_conversation.dart';
import 'package:juice_roll/ui/theme/juice_theme.dart';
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
      'type': 'npcAction',
      'description': description,
      'diceResults': dice,
      'total': total,
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

void main() {
  group('Sessions saved before localization', () {
    test('information keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'InformationResult',
        description: 'NPC Information (2d100)',
        dice: [5, 100],
        total: 105,
        interpretation:
            'A connection between an antagonist and a foundational truth of the world',
        metadata: {
          'typeRoll': 5,
          'topicRoll': 100,
          'informationType': 'A connection between an antagonist and',
          'topic': 'a foundational truth of the world',
        },
      )) as InformationResult;

      expect(result.title(en), 'NPC Information (2d100)');
      expect(result.summary(en),
          'A connection between an antagonist and a foundational truth of the world');
      expect(result.informationType(en), 'A connection between an antagonist and');
      expect(result.topic(en), 'a foundational truth of the world');
    });

    test('companion response keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'CompanionResponseResult',
        description: 'Companion Response (1d100@+ In Favor)',
        dice: [12, 95],
        total: 95,
        interpretation: "Let's do it, no objections here.",
        metadata: {
          'roll': 95,
          'response': "Let's do it, no objections here.",
          'skew': 'advantage',
          'favor': 'Strongly In Favor',
        },
      )) as CompanionResponseResult;

      expect(result.title(en), 'Companion Response (1d100@+ In Favor)');
      expect(result.summary(en), "Let's do it, no objections here.");
      expect(result.favor, CompanionFavor.inFavor);
      expect(result.allRolls, [12, 95]);
    });

    test('dialog topic keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DialogTopicResult',
        description: 'Dialog Topic (1d100)',
        dice: [54],
        total: 54,
        interpretation: 'Reported sightings of the First Born',
        metadata: {'roll': 54, 'topic': 'Reported sightings of the First Born'},
      )) as DialogTopicResult;

      expect(result.title(en), 'Dialog Topic (1d100)');
      expect(result.summary(en), 'Reported sightings of the First Born');
    });
  });

  group('Saved results', () {
    test('older app versions still find English text in metadata', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(7)));
      final info = npc.rollInformation().toJson();
      final response =
          npc.rollCompanionResponse(skew: SkewType.disadvantage).toJson();

      expect((info['metadata'] as Map)['informationType'], isNotEmpty);
      expect((info['metadata'] as Map)['topic'], isNotEmpty);
      expect(response['description'], 'Companion Response (1d100@- Opposed)');
      expect((response['metadata'] as Map)['response'], response['interpretation']);
    });

    test('round trip keeps the rolls', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(3)));
      final original = npc.rollInformation();
      final restored = RollResultFactory.fromJson(original.toJson())
          as InformationResult;

      expect(restored.typeRoll, original.typeRoll);
      expect(restored.topicRoll, original.topicRoll);
      expect(restored.summary(en), original.summary(en));
    });
  });

  group('Rolls map to table rows', () {
    test('information rows cover three faces, 100 has its own row', () {
      final types = ExtendedNpcConversation.informationTypes(en);
      expect(types[0], 'A connection between a PC and');
      expect(types[2], 'A connection between a PC and');
      expect(types[3], 'A connection between an antagonist and');
      expect(types[98], 'The loss of authority involving');
      expect(types[99],
          'The truth is the exact opposite of what the PCs thought about');

      final topics = ExtendedNpcConversation.informationTopics(en);
      expect(topics[3], 'a benefactor for the PCs');
      expect(topics[98], 'the road or passage to the next location');
      expect(topics[99], 'a foundational truth of the world');
    });

    test('companion responses and dialog topics cover two faces', () {
      final responses = ExtendedNpcConversation.companionResponses(en);
      expect(responses[0], "You must be joking if you think I'll do that.");
      expect(responses[1], "You must be joking if you think I'll do that.");
      expect(responses[2], 'I refuse to go along with that plan.');
      expect(responses[99], "I'm ready, let's go for it.");

      final topics = ExtendedNpcConversation.dialogTopics(en);
      expect(topics[1], 'A PC secret that has been made known');
      expect(topics[2], 'A personal injury');
      expect(topics[99], 'Why the leadership needs to change');
    });

    test('favor follows the roll: only 89-100 clearly agree', () {
      expect(CompanionFavor.fromRoll(20), CompanionFavor.opposed);
      expect(CompanionFavor.fromRoll(21), CompanionFavor.mixed);
      expect(CompanionFavor.fromRoll(88), CompanionFavor.mixed);
      expect(CompanionFavor.fromRoll(89), CompanionFavor.inFavor);
      expect(CompanionFavor.fromRoll(100), CompanionFavor.inFavor);
    });

    testWidgets('companion card is colored and labeled by its roll',
        (tester) async {
      ResultDisplayRegistry.clear();
      registerAllDisplayBuilders();
      final cases = {
        1: ('Opposed', JuiceTheme.danger),
        // "I'm willing to give it a shot, but we need a backup plan."
        31: ('Mixed / Unclear', JuiceTheme.parchmentDark),
        // "Sure, I'm on board with that."
        89: ('In Favor', JuiceTheme.success),
      };

      for (final MapEntry(key: roll, value: (label, color)) in cases.entries) {
        final result = CompanionResponseResult(
            roll: roll, skew: SkewType.none, allRolls: [roll]);
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
              body: ResultDisplayRegistry.build(result, ThemeData(), en)!),
        ));
        final text = tester.widget<Text>(find.text(label));
        expect(text.style?.color, color, reason: 'roll $roll');
      }
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final c = locale.translations.conversation;
      final tables = {
        'informationTypes': (c.informationTypes, en.conversation.informationTypes),
        'informationTopics': (c.informationTopics, en.conversation.informationTopics),
        'companionResponses': (c.companionResponses, en.conversation.companionResponses),
        'dialogTopics': (c.dialogTopics, en.conversation.dialogTopics),
      };

      test('${locale.languageTag}: tables have the English row counts', () {
        expect(c.informationTypes.length, 34);
        expect(c.informationTopics.length, 34);
        expect(c.companionResponses.length, 50);
        expect(c.dialogTopics.length, 50);
      });

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per English row', () {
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

      test('${locale.languageTag}: every favor level has a label', () {
        for (final favor in CompanionFavor.values) {
          expect(favor.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
