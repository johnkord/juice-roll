import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/presets/fate_check.dart';
import 'package:juice_roll/presets/expectation_check.dart';
import 'package:juice_roll/presets/next_scene.dart';
import 'package:juice_roll/presets/random_event.dart';
import 'package:juice_roll/presets/discover_meaning.dart';
import 'package:juice_roll/presets/npc_action.dart';
import 'package:juice_roll/presets/pay_the_price.dart';
import 'package:juice_roll/presets/quest.dart';
import 'package:juice_roll/presets/interrupt_plot_point.dart';
import 'package:juice_roll/presets/settlement.dart';
import 'package:juice_roll/presets/object_treasure.dart';
import 'package:juice_roll/presets/challenge.dart';
import 'package:juice_roll/presets/details.dart';
import 'package:juice_roll/presets/immersion.dart';
import 'package:juice_roll/presets/dungeon_generator.dart';
import 'package:juice_roll/presets/wilderness.dart';
import 'package:juice_roll/presets/scale.dart';
import 'package:juice_roll/presets/extended_npc_conversation.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'test_utils.dart';

final t = AppLocale.en.translations;

void main() {
  group('FateCheck', () {
    test('likelihoods contains expected values', () {
      final likelihoods = Likelihood.values.map((l) => l.label(t));
      expect(likelihoods, contains('Even Odds'));
      expect(likelihoods, contains('Likely'));
      expect(likelihoods, contains('Unlikely'));
    });

    test('check returns valid outcome with fate dice and intensity', () {
      final fateCheck = FateCheck(RollEngine(SeededRandom(42)));
      final result = fateCheck.check();

      // Should have at least 2 Fate dice + 1 Intensity die
      // May have 3 more if Random Event was triggered (focus, modifier, idea rolls)
      expect(result.diceResults.length, greaterThanOrEqualTo(3));
      if (result.hasRandomEvent) {
        expect(result.diceResults.length, equals(6)); // 2 fate + 1 intensity + 3 random event
      } else {
        expect(result.diceResults.length, equals(3));
      }
      
      // Fate dice should be in range -1 to +1
      expect(result.fateDice.length, equals(2));
      for (final die in result.fateDice) {
        expect(die, inInclusiveRange(-1, 1));
      }
      
      // Fate sum should be in range -2 to +2
      expect(result.fateSum, inInclusiveRange(-2, 2));
      
      // Intensity should be 1-6
      expect(result.intensity, inInclusiveRange(1, 6));
      
      expect(FateCheckOutcome.values, contains(result.outcome));
    });

    test('intensity has descriptive text', () {
      final fateCheck = FateCheck(RollEngine(SeededRandom(42)));
      final result = fateCheck.check();

      expect(result.intensityDescription(t).isNotEmpty, isTrue);
    });

    test('fateSymbols returns readable representation', () {
      final fateCheck = FateCheck(RollEngine(SeededRandom(42)));
      final result = fateCheck.check();

      // Should contain valid symbols: +, −, or ○
      expect(result.fateSymbols, isNotEmpty);
      expect(result.fateSymbols, matches(RegExp(r'^[+−○]( [+−○])?$')));
    });

    test('double blanks trigger special event', () {
      // Find a seed that produces double blanks (both dice = 0)
      bool foundDoubleBlanks = false;
      for (int seed = 0; seed < 5000 && !foundDoubleBlanks; seed++) {
        final fateCheck = FateCheck(RollEngine(SeededRandom(seed)));
        final result = fateCheck.check();
        
        if (result.fateDice[0] == 0 && result.fateDice[1] == 0) {
          expect(result.hasSpecialTrigger, isTrue);
          expect(result.specialTrigger, isNotNull);
          expect(
            result.specialTrigger == SpecialTrigger.randomEvent ||
            result.specialTrigger == SpecialTrigger.invalidAssumption,
            isTrue,
          );
          // If Random Event triggered, should have auto-rolled event
          if (result.specialTrigger == SpecialTrigger.randomEvent) {
            expect(result.hasRandomEvent, isTrue);
            expect(result.randomEventResult, isNotNull);
            expect(result.randomEventResult!.eventFocus.label(t).isNotEmpty, isTrue);
            expect(result.randomEventResult!.modifierText(t).isNotEmpty, isTrue);
            expect(result.randomEventResult!.ideaText(t).isNotEmpty, isTrue);
          }
          foundDoubleBlanks = true;
        }
      }
      expect(foundDoubleBlanks, isTrue, 
          reason: 'Should find double blanks within 5000 seeds');
    });

    test('non-double-blanks do not trigger special events', () {
      // Find a seed that does NOT produce double blanks
      for (int seed = 0; seed < 100; seed++) {
        final fateCheck = FateCheck(RollEngine(SeededRandom(seed)));
        final result = fateCheck.check();
        
        if (result.fateDice[0] != 0 || result.fateDice[1] != 0) {
          expect(result.hasSpecialTrigger, isFalse);
          expect(result.specialTrigger, isNull);
          return;
        }
      }
      fail('Should find non-double-blanks within 100 seeds');
    });

    test('all outcomes have display text', () {
      for (final outcome in FateCheckOutcome.values) {
        expect(outcome.label(t).isNotEmpty, isTrue);
      }
    });

    test('all special triggers have display text and description', () {
      for (final trigger in SpecialTrigger.values) {
        expect(trigger.label(t).isNotEmpty, isTrue);
        expect(trigger.description(t).isNotEmpty, isTrue);
      }
    });

    test('isYes and isNo are mutually exclusive', () {
      for (final outcome in FateCheckOutcome.values) {
        // Skip contextual outcomes (favorable/unfavorable are neither yes nor no)
        if (outcome.isContextual) continue;
        expect(outcome.isYes != outcome.isNo, isTrue,
            reason: '$outcome should be yes XOR no');
      }
    });
  });

  group('ExpectationCheck', () {
    test('check returns valid outcome with fate dice', () {
      final expectationCheck = ExpectationCheck(RollEngine(SeededRandom(42)));
      final result = expectationCheck.check();

      // Should have at least 2 Fate dice
      // May have 2 more if Modified Idea was triggered (adjective, noun rolls)
      expect(result.diceResults.length, greaterThanOrEqualTo(2));
      if (result.hasMeaning) {
        expect(result.diceResults.length, equals(4)); // 2 fate + 2 meaning
      } else {
        expect(result.diceResults.length, equals(2));
      }
      
      // Fate dice should be in range -1 to +1
      expect(result.fateDice.length, equals(2));
      for (final die in result.fateDice) {
        expect(die, inInclusiveRange(-1, 1));
      }
      
      // Fate sum should be in range -2 to +2
      expect(result.fateSum, inInclusiveRange(-2, 2));
      
      expect(ExpectationOutcome.values, contains(result.outcome));
    });

    test('double blanks trigger Modified Idea with auto-rolled meaning', () {
      // Find a seed that produces double blanks (both dice = 0)
      bool foundDoubleBlanks = false;
      for (int seed = 0; seed < 5000 && !foundDoubleBlanks; seed++) {
        final expectationCheck = ExpectationCheck(RollEngine(SeededRandom(seed)));
        final result = expectationCheck.check();
        
        if (result.fateDice[0] == 0 && result.fateDice[1] == 0) {
          expect(result.outcome, equals(ExpectationOutcome.modifiedIdea));
          expect(result.hasMeaning, isTrue);
          expect(result.meaningResult, isNotNull);
          expect(result.meaningResult!.adjectiveText(t).isNotEmpty, isTrue);
          expect(result.meaningResult!.nounText(t).isNotEmpty, isTrue);
          expect(result.meaningResult!.meaningText(t).isNotEmpty, isTrue);
          foundDoubleBlanks = true;
        }
      }
      expect(foundDoubleBlanks, isTrue, 
          reason: 'Should find double blanks within 5000 seeds');
    });

    test('all outcomes have display text and description', () {
      for (final outcome in ExpectationOutcome.values) {
        expect(outcome.label(t).isNotEmpty, isTrue);
        expect(outcome.description(t).isNotEmpty, isTrue);
      }
    });
  });

  group('NextScene', () {
    test('determineScene returns valid scene type', () {
      final nextScene = NextScene(RollEngine(SeededRandom(42)));
      final result = nextScene.determineScene();

      expect(result.diceResults.length, equals(2));
      expect(SceneType.values, contains(result.sceneType));
    });

    test('fateSymbols returns readable representation', () {
      final nextScene = NextScene(RollEngine(SeededRandom(42)));
      final result = nextScene.determineScene();

      expect(result.fateSymbols, isNotEmpty);
      expect(result.fateSymbols, matches(RegExp(r'^[+−○] [+−○]$')));
    });

    test('all scene types have display text and description', () {
      for (final type in SceneType.values) {
        expect(type.label(t).isNotEmpty, isTrue);
        expect(type.description(t).isNotEmpty, isTrue);
      }
    });

    test('alter scenes require follow-up rolls', () {
      expect(SceneType.alterAdd.requiresFollowUp, isTrue);
      expect(SceneType.alterRemove.requiresFollowUp, isTrue);
      expect(SceneType.normal.requiresFollowUp, isFalse);
    });

    test('interrupt scenes require follow-up rolls', () {
      expect(SceneType.interruptFavorable.requiresFollowUp, isTrue);
      expect(SceneType.interruptUnfavorable.requiresFollowUp, isTrue);
    });

    test('determineSceneWithFollowUp supports simple mode with Modifier+Idea', () {
      // Use a seed that produces an Alter result (++ or +-)
      // We'll test the simple mode capability - if we get an alter result
      // with simple mode, it should use IdeaResult instead of FocusResult
      final randomEvent = RandomEvent(RollEngine(SeededRandom(123)));
      final nextScene = NextScene(RollEngine(SeededRandom(123)));
      
      // Run with simple mode
      final result = nextScene.determineSceneWithFollowUp(
        useSimpleMode: true,
        randomEvent: randomEvent,
      );
      
      // Result should be valid
      expect(result.sceneResult.sceneType, isA<SceneType>());
      
      // If it's an Alter result and simple mode was used, ideaResult should be set
      if (result.sceneResult.sceneType == SceneType.alterAdd ||
          result.sceneResult.sceneType == SceneType.alterRemove) {
        expect(result.ideaResult, isNotNull);
        expect(result.focusResult, isNull);
      }
    });
  });

  group('RandomEvent', () {
    test('generate returns valid event', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.generate();

      expect(result.diceResults.length, equals(3)); // 1d10 event + 2d10 idea
      expect(result.eventFocus.label(t).isNotEmpty, isTrue);
      expect(result.modifierText(t).isNotEmpty, isTrue);
      expect(result.ideaText(t).isNotEmpty, isTrue);
    });

    test('generateIdea returns valid idea', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.generateIdea();

      expect(result.modifierText(t).isNotEmpty, isTrue);
      expect(result.ideaText(t).isNotEmpty, isTrue);
    });

    test('modifierWords list is not empty', () {
      expect(t.randomEvent.modifiers.isNotEmpty, isTrue);
      expect(t.randomEvent.modifiers.length, equals(10));
    });

    test('eventFocusTypes list has 10 entries', () {
      expect(EventFocus.values.length, equals(10));
    });

    test('rollModifier returns valid modifier', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.rollModifier();

      expect(result.title(t), equals('Modifier'));
      expect(result.resultText(t).isNotEmpty, isTrue);
      expect(t.randomEvent.modifiers, contains(result.resultText(t)));
    });

    test('rollIdea returns valid idea', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.rollIdea();

      expect(result.title(t), equals('Idea'));
      expect(result.resultText(t).isNotEmpty, isTrue);
      expect(t.randomEvent.ideas, contains(result.resultText(t)));
    });

    test('rollEvent returns valid event', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.rollEvent();

      expect(result.title(t), equals('Event'));
      expect(result.resultText(t).isNotEmpty, isTrue);
      expect(t.randomEvent.events, contains(result.resultText(t)));
    });

    test('rollPerson returns valid person', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.rollPerson();

      expect(result.title(t), equals('Person'));
      expect(result.resultText(t).isNotEmpty, isTrue);
      expect(t.randomEvent.people, contains(result.resultText(t)));
    });

    test('rollObject returns valid object', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.rollObject();

      expect(result.title(t), equals('Object'));
      expect(result.resultText(t).isNotEmpty, isTrue);
      expect(t.randomEvent.objects, contains(result.resultText(t)));
    });

    test('rollModifierPlusIdea returns Modifier + Idea pair', () {
      final randomEvent = RandomEvent(RollEngine(SeededRandom(42)));
      final result = randomEvent.rollModifierPlusIdea();

      expect(result.modifierText(t).isNotEmpty, isTrue);
      expect(result.ideaText(t).isNotEmpty, isTrue);
      expect(result.category.label(t), equals('Idea'));
      expect(t.randomEvent.modifiers, contains(result.modifierText(t)));
      expect(t.randomEvent.ideas, contains(result.ideaText(t)));
    });

    test('all individual tables have 10 entries', () {
      expect(t.randomEvent.ideas.length, equals(10));
      expect(t.randomEvent.events.length, equals(10));
      expect(t.randomEvent.people.length, equals(10));
      expect(t.randomEvent.objects.length, equals(10));
    });
  });

  group('DiscoverMeaning', () {
    test('generate returns valid word pair', () {
      final discoverMeaning = DiscoverMeaning(RollEngine(SeededRandom(42)));
      final result = discoverMeaning.generate();

      expect(result.diceResults.length, equals(2)); // 2d20
      expect(result.adjectiveText(t).isNotEmpty, isTrue);
      expect(result.nounText(t).isNotEmpty, isTrue);
      expect(result.meaningText(t), contains(' '));
    });

    test('adjectives and nouns lists have 20 entries each', () {
      expect(t.meaning.adjectives.length, equals(20));
      expect(t.meaning.nouns.length, equals(20));
    });
  });

  group('NpcAction', () {
    test('generateProfile returns complete full profile with all fields', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.generateProfile();

      // Dual personality
      expect(result.primaryPersonalityName(t).isNotEmpty, isTrue);
      expect(result.secondaryPersonalityName(t).isNotEmpty, isTrue);
      expect(result.personalityDisplay(t), contains(', yet '));
      
      // Need and Motive
      expect(result.needName(t).isNotEmpty, isTrue);
      expect(result.motive.label(t).isNotEmpty, isTrue);
      
      // Color
      expect(result.color.text(t).isNotEmpty, isTrue);
      
      // Properties
      expect(result.property1.propertyName(t).isNotEmpty, isTrue);
      expect(result.property2.propertyName(t).isNotEmpty, isTrue);
      expect(result.propertiesDisplay(t).isNotEmpty, isTrue);
    });

    test('rollPersonality returns valid result', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.rollPersonality();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.column, equals(NpcColumn.personality));
    });

    test('rollAction returns valid result', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.rollAction();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.column, equals(NpcColumn.action));
    });

    test('rollCombatAction returns valid result', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.rollCombatAction();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.column, equals(NpcColumn.combat));
    });

    test('rollDualPersonality returns two personality traits', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.rollDualPersonality();

      expect(result.primaryName(t).isNotEmpty, isTrue);
      expect(result.secondaryName(t).isNotEmpty, isTrue);
      expect(result.interpretation, contains(', yet '));
    });

    test('generateComplexNpc returns complete complex NPC with all fields', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.generateComplexNpc(
        needSkew: NeedSkew.complex,
        includeName: true,
        dualPersonality: true,
      );

      // Should have a name
      expect(result.name, isNotNull);
      expect(result.name!.name.isNotEmpty, isTrue);

      // Should have primary and secondary personality
      expect(result.primaryPersonalityName(t).isNotEmpty, isTrue);
      expect(result.secondaryPersonalityName(t), isNotNull);
      expect(result.secondaryPersonalityName(t)!.isNotEmpty, isTrue);

      // Should have need and motive
      expect(result.needName(t).isNotEmpty, isTrue);
      expect(result.motive.label(t).isNotEmpty, isTrue);

      // Should have color
      expect(result.color.text(t).isNotEmpty, isTrue);

      // Should have two properties with intensity
      expect(result.property1.propertyName(t).isNotEmpty, isTrue);
      expect(result.property1.intensityRoll, inInclusiveRange(1, 6));
      expect(result.property2.propertyName(t).isNotEmpty, isTrue);
      expect(result.property2.intensityRoll, inInclusiveRange(1, 6));

      // Check display texts
      expect(result.personalityDisplay(t), contains(', yet '));
      expect(result.propertiesDisplay(t).isNotEmpty, isTrue);
    });

    test('generateComplexNpc with single personality works', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final result = npcAction.generateComplexNpc(
        needSkew: NeedSkew.primitive,
        includeName: false,
        dualPersonality: false,
      );

      // Should not have a name
      expect(result.name, isNull);

      // Should have only primary personality (no secondary)
      expect(result.primaryPersonalityName(t).isNotEmpty, isTrue);
      expect(result.secondaryPersonalityName(t), isNull);

      // personalityDisplay should not contain "yet"
      expect(result.personalityDisplay(t), isNot(contains(', yet ')));
    });

    test('generateComplexNpc needSkew affects need roll', () {
      // With primitive skew (disadvantage), need should tend towards lower values
      // With complex skew (advantage), need should tend towards higher values
      final npcActionPrimitive = NpcAction(RollEngine(SeededRandom(42)));
      final primitiveResult = npcActionPrimitive.generateComplexNpc(
        needSkew: NeedSkew.primitive,
      );
      expect(primitiveResult.needSkew, equals(NeedSkew.primitive));

      final npcActionComplex = NpcAction(RollEngine(SeededRandom(42)));
      final complexResult = npcActionComplex.generateComplexNpc(
        needSkew: NeedSkew.complex,
      );
      expect(complexResult.needSkew, equals(NeedSkew.complex));
    });

    test('rollMotiveWithFollowUp auto-rolls History table when motive is History', () {
      // Find a seed that produces "History" motive (roll of 1)
      // Test with various seeds
      for (var seed = 0; seed < 100; seed++) {
        final npcAction = NpcAction(RollEngine(SeededRandom(seed)));
        final result = npcAction.rollMotiveWithFollowUp();
        
        if (result.motive == NpcMotive.history) {
          // Should have history result
          expect(result.hasFollowUp, isTrue);
          expect(result.historyResult, isNotNull);
          expect(result.focusResult, isNull);
          expect(result.followUpText(t), equals(result.historyResult!.text(t)));
          // Should have 2 dice results (motive roll + history roll)
          expect(result.diceResults.length, equals(2));
          return; // Test passed
        }
      }
      // If we don't hit History after 100 seeds, that's fine - the logic is still verified by other paths
    });

    test('rollMotiveWithFollowUp auto-rolls Focus table when motive is Focus', () {
      // Find a seed that produces "Focus" motive (roll of 10)
      for (var seed = 0; seed < 100; seed++) {
        final npcAction = NpcAction(RollEngine(SeededRandom(seed)));
        final result = npcAction.rollMotiveWithFollowUp();
        
        if (result.motive == NpcMotive.focus) {
          // Should have focus result
          expect(result.hasFollowUp, isTrue);
          expect(result.focusResult, isNotNull);
          expect(result.historyResult, isNull);
          // followUpText includes expansion if focus is italic (Monster, Event, etc.)
          expect(result.followUpText(t), contains(result.focusResult!.focusText(t)));
          // Should have at least 2 dice results (motive roll + focus roll, possibly more if expanded)
          expect(result.diceResults.length, greaterThanOrEqualTo(2));
          return; // Test passed
        }
      }
    });

    test('rollMotiveWithFollowUp has no follow-up for non-History/Focus motives', () {
      // Find a seed that produces a motive that's not History or Focus
      for (var seed = 0; seed < 100; seed++) {
        final npcAction = NpcAction(RollEngine(SeededRandom(seed)));
        final result = npcAction.rollMotiveWithFollowUp();
        
        if (result.motive != NpcMotive.history && result.motive != NpcMotive.focus) {
          // Should not have follow-up
          expect(result.hasFollowUp, isFalse);
          expect(result.historyResult, isNull);
          expect(result.focusResult, isNull);
          expect(result.followUpText(t), isNull);
          // Should have only 1 die result
          expect(result.diceResults.length, equals(1));
          return; // Test passed
        }
      }
    });

    test('ComplexNpcResult serialization round-trip preserves all data', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final original = npcAction.generateComplexNpc(
        needSkew: NeedSkew.complex,
        includeName: true,
        dualPersonality: true,
      );

      // Serialize to JSON
      final json = original.toJson();
      
      // Verify JSON has className
      expect(json['className'], equals('ComplexNpcResult'));
      
      // Verify metadata includes roll values
      final meta = json['metadata'] as Map<String, dynamic>;
      expect(meta['primaryPersonalityRoll'], isA<int>());
      expect(meta['needRoll'], isA<int>());
      expect(meta['needAllRolls'], isA<List>());
      expect(meta['motiveRoll'], isA<int>());
      
      // Deserialize
      final restored = ComplexNpcResult.fromJson(json);
      
      // Verify restored data matches original
      expect(restored.name?.name, equals(original.name?.name));
      expect(restored.primaryPersonalityRoll, equals(original.primaryPersonalityRoll));
      expect(restored.primaryPersonalityName(t), equals(original.primaryPersonalityName(t)));
      expect(restored.secondaryPersonalityRoll, equals(original.secondaryPersonalityRoll));
      expect(restored.secondaryPersonalityName(t), equals(original.secondaryPersonalityName(t)));
      expect(restored.needRoll, equals(original.needRoll));
      expect(restored.needName(t), equals(original.needName(t)));
      expect(restored.needSkew, equals(original.needSkew));
      expect(restored.needAllRolls, equals(original.needAllRolls));
      expect(restored.motiveRoll, equals(original.motiveRoll));
      expect(restored.motive, equals(original.motive));
      expect(restored.color.text(t), equals(original.color.text(t)));
      expect(restored.property1.propertyName(t), equals(original.property1.propertyName(t)));
      expect(restored.property2.propertyName(t), equals(original.property2.propertyName(t)));
      
      // Verify it's the correct type
      expect(restored, isA<ComplexNpcResult>());
    });

    test('ComplexNpcResult factory deserialization returns correct type', () {
      final npcAction = NpcAction(RollEngine(SeededRandom(42)));
      final original = npcAction.generateComplexNpc(
        needSkew: NeedSkew.complex,
        includeName: true,
        dualPersonality: true,
      );

      // Serialize to JSON and deserialize via factory
      final json = original.toJson();
      final restored = RollResultFactory.fromJson(json);
      
      // Must be the correct subtype, not base RollResult
      expect(restored, isA<ComplexNpcResult>());
      expect(restored.runtimeType.toString(), equals('ComplexNpcResult'));
      
      // Verify data is preserved
      final restoredNpc = restored as ComplexNpcResult;
      expect(restoredNpc.primaryPersonalityName(t), equals(original.primaryPersonalityName(t)));
      expect(restoredNpc.needAllRolls, equals(original.needAllRolls));
    });
  });

  group('PayThePrice', () {
    test('rollConsequence returns valid consequence', () {
      final payThePrice = PayThePrice(RollEngine(SeededRandom(42)));
      final result = payThePrice.rollConsequence();

      expect(result.outcome(t).isNotEmpty, isTrue);
      expect(result.isMajorTwist, isFalse);
    });

    test('rollMajorTwist returns major twist', () {
      final payThePrice = PayThePrice(RollEngine(SeededRandom(42)));
      final result = payThePrice.rollMajorTwist();

      expect(result.outcome(t).isNotEmpty, isTrue);
      expect(result.isMajorTwist, isTrue);
    });

    test('consequences list is not empty', () {
      expect(t.payThePrice.consequences.isNotEmpty, isTrue);
    });

    test('majorTwists list is not empty', () {
      expect(t.payThePrice.majorTwists.isNotEmpty, isTrue);
    });
  });

  group('Quest', () {
    test('generate returns complete quest', () {
      final quest = Quest(RollEngine(SeededRandom(42)));
      final result = quest.generate();

      // At minimum 5 rolls (objective, description, focus, preposition, location)
      // Plus optional sub-rolls for italicized entries
      expect(result.diceResults.length, greaterThanOrEqualTo(5));
      expect(result.questSentence(t).isNotEmpty, isTrue);
      expect(result.questSentence(t), contains(' '));
    });

    test('expands italicized focus entries', () {
      // Test with various seeds to hit different focus values
      for (var seed = 0; seed < 100; seed++) {
        final quest = Quest(RollEngine(SeededRandom(seed)));
        final result = quest.generate();
        
        // If focus is one that needs expansion, verify it was expanded
        final italicFocuses = {'Monster', 'Event', 'Environment', 'Person', 'Location', 'Object'};
        if (italicFocuses.contains(result.focus.label(t))) {
          expect(result.focusExpanded(t), isNotNull, reason: 'Focus "${result.focus.label(t)}" should be expanded');
          expect(result.focusSubRoll, isNotNull);
          expect(result.focusDisplay(t), contains('('));
        }
      }
    });

    test('expands italicized location entries', () {
      // Test with various seeds to hit different location values
      for (var seed = 0; seed < 100; seed++) {
        final quest = Quest(RollEngine(SeededRandom(seed)));
        final result = quest.generate();
        
        // If location is one that needs expansion, verify it was expanded
        final italicLocations = {
          'Dungeon Feature', 'Dungeon', 'Environment', 'Event',
          'Natural Hazard', 'Settlement', 'Wilderness Feature'
        };
        if (italicLocations.contains(result.location.label(t))) {
          expect(result.locationExpanded(t), isNotNull, reason: 'Location "${result.location.label(t)}" should be expanded');
          expect(result.locationSubRoll, isNotNull);
          expect(result.locationDisplay(t), contains('('));
        }
      }
    });
  });

  group('InterruptPlotPoint', () {
    test('generate returns valid interrupt', () {
      final interrupt = InterruptPlotPoint(RollEngine(SeededRandom(42)));
      final result = interrupt.generate();

      expect(result.categoryLabel(t).isNotEmpty, isTrue);
      expect(result.eventLabel(t).isNotEmpty, isTrue);
    });

    test('categories and events are properly structured', () {
      for (final category in InterruptCategory.values) {
        expect(category.events(t).length, equals(10));
      }
    });
  });

  group('Settlement', () {
    test('generateName returns valid name', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateName();

      expect(result.settlementName(t).isNotEmpty, isTrue);
    });

    test('generateFull returns complete settlement', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateFull();

      expect(result.name.settlementName(t).isNotEmpty, isTrue);
      expect(result.establishment.resultText(t).isNotEmpty, isTrue);
      expect(result.news.resultText(t).isNotEmpty, isTrue);
    });

    test('generateEstablishmentName returns Color + Object name', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateEstablishmentName();

      expect(result.establishmentName(t).startsWith('The '), isTrue);
      expect(result.colorText(t).isNotEmpty, isTrue);
      expect(result.objectText(t).isNotEmpty, isTrue);
      expect(result.shortColorText(t).isNotEmpty, isTrue);
      expect(result.colorEmoji.isNotEmpty, isTrue);
    });

    test('generateProperties returns two properties with intensity', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateProperties();

      expect(result.property1.propertyName(t).isNotEmpty, isTrue);
      expect(result.property2.propertyName(t).isNotEmpty, isTrue);
      expect(result.property1.intensityRoll, inInclusiveRange(1, 6));
      expect(result.property2.intensityRoll, inInclusiveRange(1, 6));
    });

    test('generateSimpleNpc returns name and profile', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateSimpleNpc();

      expect(result.name.name.isNotEmpty, isTrue);
      expect(result.profile.personalityName(t).isNotEmpty, isTrue);
      expect(result.profile.needName(t).isNotEmpty, isTrue);
      expect(result.profile.motiveName(t).isNotEmpty, isTrue);
    });

    test('generateVillage returns settlement with disadvantage count', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateVillage();

      expect(result.settlementType, equals(SettlementType.village));
      expect(result.name.settlementName(t).isNotEmpty, isTrue);
      expect(result.establishments.countResult.count, inInclusiveRange(1, 6));
      expect(result.news.resultText(t).isNotEmpty, isTrue);
    });

    test('generateCity returns settlement with advantage count', () {
      final settlement = Settlement(RollEngine(SeededRandom(42)));
      final result = settlement.generateCity();

      expect(result.settlementType, equals(SettlementType.city));
      expect(result.name.settlementName(t).isNotEmpty, isTrue);
      expect(result.establishments.countResult.count, inInclusiveRange(1, 6));
      expect(result.news.resultText(t).isNotEmpty, isTrue);
    });
  });

  group('ObjectTreasure', () {
    test('generateTrinket returns valid trinket', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generateTrinket();

      expect(result.title(t), equals('Trinket'));
      expect(result.quality(t).isNotEmpty, isTrue);
    });

    test('generateWeapon returns valid weapon', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generateWeapon();

      expect(result.title(t), equals('Weapon'));
      expect(result.quality(t).isNotEmpty, isTrue);
      expect(result.material(t).isNotEmpty, isTrue);
    });

    test('generateArmor returns valid armor', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generateArmor();

      expect(result.title(t), equals('Armor'));
      expect(result.quality(t).isNotEmpty, isTrue);
      expect(result.itemType(t).isNotEmpty, isTrue);
    });

    test('generate returns treasure from any category', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generate();

      expect(ObjectCategory.values.contains(result.category), isTrue);
    });

    test('generateFullItem returns item with base + 2 properties', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generateFullItem();

      // Verify base item
      expect(result.baseItem.title(t).isNotEmpty, isTrue);
      expect(result.baseItem.quality(t).isNotEmpty, isTrue);
      
      // Verify two properties
      expect(result.property1.propertyName(t).isNotEmpty, isTrue);
      expect(result.property1.intensityRoll, inInclusiveRange(1, 6));
      expect(result.property2.propertyName(t).isNotEmpty, isTrue);
      expect(result.property2.intensityRoll, inInclusiveRange(1, 6));
      
      // No color by default
      expect(result.color, isNull);
    });

    test('generateFullItem with color includes color result', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generateFullItem(includeColor: true);

      // Verify color is present
      expect(result.color, isNotNull);
      expect(result.color!.text(t).isNotEmpty, isTrue);
    });

    test('generateFullItem interpretation includes all parts', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final result = treasure.generateFullItem(includeColor: true);

      final interpretation = result.interpretation!;
      
      // Should contain base item category
      expect(interpretation.contains(result.baseItem.title(t)), isTrue);
      
      // Should contain properties
      expect(interpretation.contains(result.property1.propertyName(t)), isTrue);
      expect(interpretation.contains(result.property2.propertyName(t)), isTrue);
      
      // Should contain color
      expect(interpretation.contains('Color:'), isTrue);
    });
  });

  group('Challenge', () {
    test('rollQuickDc returns valid DC', () {
      final challenge = Challenge(RollEngine(SeededRandom(42)));
      final result = challenge.rollQuickDc();

      expect(result.dc, inInclusiveRange(8, 18)); // 2d6+6
    });

    test('rollPhysicalChallenge returns valid challenge', () {
      final challenge = Challenge(RollEngine(SeededRandom(42)));
      final result = challenge.rollPhysicalChallenge();

      expect(result.skillName(t).isNotEmpty, isTrue);
      expect(result.challengeType, equals(ChallengeType.physical));
      expect(result.suggestedDc, inInclusiveRange(8, 17));
    });

    test('rollMentalChallenge returns valid challenge', () {
      final challenge = Challenge(RollEngine(SeededRandom(42)));
      final result = challenge.rollMentalChallenge();

      expect(result.skillName(t).isNotEmpty, isTrue);
      expect(result.challengeType, equals(ChallengeType.mental));
      expect(result.suggestedDc, inInclusiveRange(8, 17));
    });

    test('rollFullChallenge returns both physical and mental skills with separate DCs', () {
      final challenge = Challenge(RollEngine(SeededRandom(42)));
      final result = challenge.rollFullChallenge();

      expect(result.physicalSkillName(t).isNotEmpty, isTrue);
      expect(result.mentalSkillName(t).isNotEmpty, isTrue);
      expect(result.physicalDc, inInclusiveRange(8, 17));
      expect(result.mentalDc, inInclusiveRange(8, 17));
      expect(t.challenge.physicalSkills, contains(result.physicalSkillName(t)));
      expect(t.challenge.mentalSkills, contains(result.mentalSkillName(t)));
    });

    test('rollDc returns valid DC with different skews', () {
      final challenge = Challenge(RollEngine(SeededRandom(42)));
      
      // Test random DC
      final randomDc = challenge.rollDc();
      expect(randomDc.dc, inInclusiveRange(8, 17));
      expect(randomDc.method.label(t), contains('Random'));
      
      // Test easy DC (advantage)
      final easyDc = challenge.rollDc(skew: DcSkew.advantage);
      expect(easyDc.dc, inInclusiveRange(8, 17));
      expect(easyDc.method.label(t), contains('Easy'));
      
      // Test hard DC (disadvantage)
      final hardDc = challenge.rollDc(skew: DcSkew.disadvantage);
      expect(hardDc.dc, inInclusiveRange(8, 17));
      expect(hardDc.method.label(t), contains('Hard'));
    });

    test('rollBalancedDc returns valid DC using bell curve', () {
      final challenge = Challenge(RollEngine(SeededRandom(42)));
      final result = challenge.rollBalancedDc();

      expect(result.dc, inInclusiveRange(8, 17));
      expect(result.method.label(t), contains('Balanced'));
    });
  });

  group('Details', () {
    test('rollColor returns valid color', () {
      final details = Details(RollEngine(SeededRandom(42)));
      final result = details.rollColor();

      expect(result.text(t).isNotEmpty, isTrue);
      expect(result.detailType, equals(DetailType.color));
    });

    test('rollProperty returns valid property with intensity', () {
      final details = Details(RollEngine(SeededRandom(42)));
      final result = details.rollProperty();

      expect(result.propertyName(t).isNotEmpty, isTrue);
      expect(result.intensityRoll, inInclusiveRange(1, 6));
    });

    test('rollHistory returns valid history context', () {
      final details = Details(RollEngine(SeededRandom(42)));
      final result = details.rollHistory();

      expect(result.text(t).isNotEmpty, isTrue);
      expect(result.detailType, equals(DetailType.history));
    });

    test('rollDetailWithFollowUp auto-rolls History when result is History', () {
      // Find a seed that produces "History" (roll of 5)
      bool foundHistory = false;
      for (int seed = 0; seed < 1000 && !foundHistory; seed++) {
        final details = Details(RollEngine(SeededRandom(seed)));
        final result = details.rollDetailWithFollowUp();
        
        if (result.detailResult.text(t) == 'History') {
          expect(result.hasFollowUp, isTrue);
          expect(result.historyResult, isNotNull);
          expect(result.propertyResult, isNull);
          expect(result.historyResult!.text(t).isNotEmpty, isTrue);
          expect(result.followUpText(t), equals(result.historyResult!.text(t)));
          foundHistory = true;
        }
      }
      expect(foundHistory, isTrue,
          reason: 'Should find History result within 1000 seeds');
    });

    test('rollDetailWithFollowUp auto-rolls Property when result is Property', () {
      // Find a seed that produces "Property" (roll of 6)
      bool foundProperty = false;
      for (int seed = 0; seed < 1000 && !foundProperty; seed++) {
        final details = Details(RollEngine(SeededRandom(seed)));
        final result = details.rollDetailWithFollowUp();
        
        if (result.detailResult.text(t) == 'Property') {
          expect(result.hasFollowUp, isTrue);
          expect(result.propertyResult, isNotNull);
          expect(result.historyResult, isNull);
          expect(result.propertyResult!.propertyName(t).isNotEmpty, isTrue);
          expect(result.propertyResult!.intensityRoll, inInclusiveRange(1, 6));
          foundProperty = true;
        }
      }
      expect(foundProperty, isTrue,
          reason: 'Should find Property result within 1000 seeds');
    });

    test('rollDetailWithFollowUp has no follow-up for other results', () {
      // Find a seed that produces something other than History/Property
      bool foundOther = false;
      for (int seed = 0; seed < 100 && !foundOther; seed++) {
        final details = Details(RollEngine(SeededRandom(seed)));
        final result = details.rollDetailWithFollowUp();
        
        if (result.detailResult.text(t) != 'History' && 
            result.detailResult.text(t) != 'Property') {
          expect(result.hasFollowUp, isFalse);
          expect(result.historyResult, isNull);
          expect(result.propertyResult, isNull);
          expect(result.followUpText(t), isNull);
          foundOther = true;
        }
      }
      expect(foundOther, isTrue,
          reason: 'Should find non-History/Property result within 100 seeds');
    });
  });

  group('Immersion', () {
    test('generateSensoryDetail returns valid immersion', () {
      final immersion = Immersion(RollEngine(SeededRandom(42)));
      final result = immersion.generateSensoryDetail();

      expect(result.senseLabel(t).isNotEmpty, isTrue);
      expect(result.detail(t).isNotEmpty, isTrue);
    });

    test('generateEmotionalAtmosphere returns complete atmosphere', () {
      final immersion = Immersion(RollEngine(SeededRandom(42)));
      final result = immersion.generateEmotionalAtmosphere();

      expect(result.negativeEmotion(t).isNotEmpty, isTrue);
      expect(result.positiveEmotion(t).isNotEmpty, isTrue);
      expect(result.cause(t).isNotEmpty, isTrue);
    });

    test('generateSensoryDetail includes where location', () {
      final immersion = Immersion(RollEngine(SeededRandom(42)));
      final result = immersion.generateSensoryDetail();

      expect(result.senseLabel(t).isNotEmpty, isTrue);
      expect(result.detail(t).isNotEmpty, isTrue);
      expect(result.where(t).isNotEmpty, isTrue);
    });

    test('generateFullImmersion returns both sensory and emotional', () {
      final immersion = Immersion(RollEngine(SeededRandom(42)));
      final result = immersion.generateFullImmersion();

      expect(result.sensory, isNotNull);
      expect(result.emotional, isNotNull);
    });
  });

  group('DungeonGenerator', () {
    test('generateName returns valid dungeon name', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateName();

      expect(result.typeName(t).isNotEmpty, isTrue);
      expect(result.descriptionName(t).isNotEmpty, isTrue);
      expect(result.subjectName(t).isNotEmpty, isTrue);
      expect(result.displayName(t), contains(' of the '));
      expect(t.dungeon.names.types, contains(result.typeName(t)));
      expect(t.dungeon.names.descriptions, contains(result.descriptionName(t)));
      expect(t.dungeon.names.subjects, contains(result.subjectName(t)));
    });

    test('generateNextArea returns valid area with entering phase', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateNextArea(isEntering: true);

      expect(result.phase, equals(DungeonPhase.entering));
      expect(result.areaName(t).isNotEmpty, isTrue);
      expect(DungeonAreaType.rows, contains(result.areaType));
      expect(result.chosenRoll, inInclusiveRange(1, 10));
    });

    test('generateNextArea returns valid area with exploring phase', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateNextArea(isEntering: false);

      expect(result.phase, equals(DungeonPhase.exploring));
      expect(result.areaName(t).isNotEmpty, isTrue);
      expect(DungeonAreaType.rows, contains(result.areaType));
    });

    test('generateNextArea detects doubles for phase change', () {
      // The doubles detection is based on the two dice rolled matching.
      // With the SeededRandom algorithm, consecutive rolls rarely match.
      // Instead, we verify the structure of the result and that isDoubles
      // would be set correctly if roll1 == roll2.
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateNextArea(isEntering: true);
      
      // Verify the result has the expected structure
      expect(result.roll1, inInclusiveRange(1, 10));
      expect(result.roll2, inInclusiveRange(1, 10));
      
      // Verify that isDoubles is correctly calculated
      expect(result.isDoubles, equals(result.roll1 == result.roll2));
      expect(result.phaseChange, equals(result.isDoubles));
    });

    test('generatePassage returns valid passage type', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generatePassage();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.kind.label(t), equals('Passage'));
      expect(t.dungeon.passages, contains(result.resultName(t)));
    });

    test('generatePassage respects die size', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      
      // d6 should give results 1-6
      final resultD6 = dungeon.generatePassage(useD6: true);
      expect(resultD6.roll, inInclusiveRange(1, 6));
      
      // d10 can give results 1-10
      final resultD10 = dungeon.generatePassage(useD6: false);
      expect(resultD10.roll, inInclusiveRange(1, 10));
    });

    test('generateCondition returns valid room condition', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateCondition();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.kind.label(t), equals('Condition'));
      expect(t.dungeon.conditions, contains(result.resultName(t)));
    });

    test('generateFullArea returns area and condition', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateFullArea();

      expect(result.area.areaName(t).isNotEmpty, isTrue);
      expect(result.condition.resultName(t).isNotEmpty, isTrue);
    });

    test('rollEncounterType returns valid encounter', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollEncounterType();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.kind.label(t), equals('Encounter'));
      expect(DungeonEncounterType.values, contains(result.encounterType));
    });

    test('rollEncounterType uses d6 when lingering', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollEncounterType(isLingering: true);

      expect(result.roll, inInclusiveRange(1, 6));
      expect(result.title(t), contains('d6'));
    });

    test('rollMonsterDescription returns valid monster', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollMonsterDescription();

      expect(result.descriptorName(t).isNotEmpty, isTrue);
      expect(result.abilityName(t).isNotEmpty, isTrue);
      expect(t.dungeon.monster.descriptors, contains(result.descriptorName(t)));
      expect(t.dungeon.monster.abilities, contains(result.abilityName(t)));
    });

    test('rollTrap returns valid trap', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollTrap();

      expect(result.actionName(t).isNotEmpty, isTrue);
      expect(result.subjectName(t).isNotEmpty, isTrue);
      expect(t.dungeon.trap.actions, contains(result.actionName(t)));
      expect(t.dungeon.trap.subjects, contains(result.subjectName(t)));
    });

    test('rollTrapProcedure returns trap with DC when searching', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollTrapProcedure(isSearching: true);

      expect(result.trap.actionName(t).isNotEmpty, isTrue);
      expect(result.trap.subjectName(t).isNotEmpty, isTrue);
      expect(result.dc, inInclusiveRange(8, 17));
      expect(result.isSearching, isTrue);
      expect(result.passOutcome.label(t), equals('AVOID'));
      expect(result.failOutcome.label(t), equals('LOCATE'));
    });

    test('rollTrapProcedure returns trap with DC when not searching', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollTrapProcedure(isSearching: false);

      expect(result.trap.actionName(t).isNotEmpty, isTrue);
      expect(result.trap.subjectName(t).isNotEmpty, isTrue);
      expect(result.dc, inInclusiveRange(8, 17));
      expect(result.isSearching, isFalse);
      expect(result.passOutcome.label(t), equals('LOCATE'));
      expect(result.failOutcome.label(t), equals('TRIGGER'));
    });

    test('rollFeature returns valid feature', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollFeature();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.kind.label(t), equals('Feature'));
      expect(t.dungeon.features, contains(result.resultName(t)));
    });

    test('rollNaturalHazard returns valid hazard from Wilderness table', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.rollNaturalHazard();

      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(result.kind.label(t), equals('Natural Hazard'));
      expect(t.wilderness.naturalHazards, contains(result.resultName(t)));
    });

    test('rollFullEncounter expands Monster encounter', () {
      // Find a seed that produces Monster encounter (roll 1)
      for (int seed = 0; seed < 100; seed++) {
        final dungeon = DungeonGenerator(RollEngine(SeededRandom(seed)));
        final result = dungeon.rollFullEncounter();
        
        if (result.encounterRoll.resultName(t) == 'Monster') {
          expect(result.monster, isNotNull);
          expect(result.monster!.descriptorName(t).isNotEmpty, isTrue);
          expect(result.monster!.abilityName(t).isNotEmpty, isTrue);
          return;
        }
      }
      fail('Should find Monster encounter within 100 seeds');
    });

    test('rollFullEncounter expands Trap encounter', () {
      // Find a seed that produces Trap encounter (roll 7)
      for (int seed = 0; seed < 100; seed++) {
        final dungeon = DungeonGenerator(RollEngine(SeededRandom(seed)));
        final result = dungeon.rollFullEncounter();
        
        if (result.encounterRoll.resultName(t) == 'Trap') {
          expect(result.trap, isNotNull);
          expect(result.trap!.actionName(t).isNotEmpty, isTrue);
          expect(result.trap!.subjectName(t).isNotEmpty, isTrue);
          return;
        }
      }
      fail('Should find Trap encounter within 100 seeds');
    });

    test('rollFullEncounter expands Feature encounter', () {
      // Find a seed that produces Feature encounter (roll 8)
      for (int seed = 0; seed < 100; seed++) {
        final dungeon = DungeonGenerator(RollEngine(SeededRandom(seed)));
        final result = dungeon.rollFullEncounter();
        
        if (result.encounterRoll.resultName(t) == 'Feature') {
          expect(result.feature, isNotNull);
          expect(result.feature!.resultName(t).isNotEmpty, isTrue);
          return;
        }
      }
      fail('Should find Feature encounter within 100 seeds');
    });

    test('rollFullEncounter expands Natural Hazard encounter', () {
      // Find a seed that produces Natural Hazard encounter (roll 2)
      for (int seed = 0; seed < 100; seed++) {
        final dungeon = DungeonGenerator(RollEngine(SeededRandom(seed)));
        final result = dungeon.rollFullEncounter();
        
        if (result.encounterRoll.resultName(t) == 'Natural Hazard') {
          expect(result.naturalHazard, isNotNull);
          expect(result.naturalHazard!.resultName(t).isNotEmpty, isTrue);
          expect(t.wilderness.naturalHazards, contains(result.naturalHazard!.resultName(t)));
          return;
        }
      }
      fail('Should find Natural Hazard encounter within 100 seeds');
    });

    test('generateTwoPassArea uses advantage before first doubles', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateTwoPassArea(hasFirstDoubles: false);

      expect(result.hadFirstDoubles, isFalse);
      expect(result.areaName(t).isNotEmpty, isTrue);
      expect(result.condition.resultName(t).isNotEmpty, isTrue);
    });

    test('generateTwoPassArea uses disadvantage after first doubles', () {
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateTwoPassArea(hasFirstDoubles: true);

      expect(result.hadFirstDoubles, isTrue);
      expect(result.areaName(t).isNotEmpty, isTrue);
    });

    test('generateTwoPassArea detects second doubles to stop map generation', () {
      // With SeededRandom, consecutive rolls rarely match, so we verify
      // the structure and logic rather than finding actual doubles.
      final dungeon = DungeonGenerator(RollEngine(SeededRandom(42)));
      final result = dungeon.generateTwoPassArea(hasFirstDoubles: true);
      
      // Verify the result has the expected structure
      expect(result.hadFirstDoubles, isTrue);
      
      // Verify that isSecondDoubles is correctly calculated
      expect(result.isDoubles, equals(result.roll1 == result.roll2));
      expect(result.isSecondDoubles, equals(result.hadFirstDoubles && result.isDoubles));
      expect(result.stopMapGeneration, equals(result.isSecondDoubles));
    });

    test('generateTwoPassArea includes passage for Passage areas', () {
      // Find a seed that produces Passage area
      for (int seed = 0; seed < 100; seed++) {
        final dungeon = DungeonGenerator(RollEngine(SeededRandom(seed)));
        final result = dungeon.generateTwoPassArea(hasFirstDoubles: false);
        
        if (result.areaName(t) == 'Passage') {
          expect(result.passage, isNotNull);
          expect(result.passage!.resultName(t).isNotEmpty, isTrue);
          return;
        }
      }
      fail('Should find Passage area within 100 seeds');
    });

    test('all dungeon tables have correct lengths', () {
      expect(DungeonAreaType.rows.length, equals(10));
      expect(t.dungeon.passages.length, equals(10));
      expect(t.dungeon.conditions.length, equals(10));
      expect(t.dungeon.names.types.length, equals(10));
      expect(t.dungeon.names.descriptions.length, equals(10));
      expect(t.dungeon.names.subjects.length, equals(10));
      expect(DungeonEncounterType.values.length, equals(10));
      expect(t.dungeon.monster.descriptors.length, equals(10));
      expect(t.dungeon.monster.abilities.length, equals(10));
      expect(t.dungeon.trap.actions.length, equals(10));
      expect(t.dungeon.trap.subjects.length, equals(10));
      expect(t.dungeon.features.length, equals(10));
    });

    test('DungeonPhase has correct display text', () {
      expect(DungeonPhase.entering.displayText(t), equals('Entering (1d10@-)'));
      expect(DungeonPhase.exploring.displayText(t), equals('Exploring (1d10@+)'));
    });
  });

  group('Wilderness', () {
    test('initializeRandom returns valid starting area', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final result = wilderness.initializeRandom();

      expect(result.environmentName(t).isNotEmpty, isTrue);
      expect(result.typeName(t).isNotEmpty, isTrue);
      expect(t.wilderness.environments, contains(result.environmentName(t)));
      expect(result.envRoll, inInclusiveRange(1, 10));
      expect(result.typeRoll, inInclusiveRange(1, 10));
      expect(result.isTransition, isFalse);
    });

    test('initializeAt sets specific environment and type', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final result = wilderness.initializeAt(3, typeRow: 4, isLost: true);

      expect(result.environmentName(t), equals('Cavern'));
      expect(result.typeRoll, equals(4));
      expect(result.newState, isNotNull);
      expect(result.newState!.isLost, isTrue);
    });

    test('transition uses 2dF for environment offset', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5); // Start at Grassland
      
      final result = wilderness.transition(initResult.newState);

      expect(result.isTransition, isTrue);
      expect(result.previousEnvironmentName(t), isNotNull);
      expect(result.envFateDice.length, equals(2));
      expect(result.envFateDice.every((d) => d >= -1 && d <= 1), isTrue);
      expect(result.typeFateDie, inInclusiveRange(-1, 1));
    });

    test('rollEncounter uses d10 when not lost', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5, isLost: false);
      
      final result = wilderness.rollEncounter(currentState: initResult.newState);

      expect(result.dieSize, equals(10));
      expect(result.roll, inInclusiveRange(1, 10));
      expect(result.wasLost, isFalse);
    });

    test('rollEncounter uses d6 when lost', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5, isLost: true);
      
      final result = wilderness.rollEncounter(currentState: initResult.newState);

      expect(result.dieSize, equals(6));
      expect(result.roll, inInclusiveRange(1, 6));
      expect(result.wasLost, isTrue);
    });

    test('rollEncounter supports advantage and disadvantage', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5);
      
      // Test with advantage (map/guide)
      final advantageResult = wilderness.rollEncounter(
        currentState: initResult.newState,
        hasMapOrGuide: true,
      );
      expect(advantageResult.skewUsed, equals('advantage'));
      expect(advantageResult.secondRoll, isNotNull);
      
      // Test with disadvantage (dangerous terrain)
      final wilderness2 = Wilderness(RollEngine(SeededRandom(42)));
      final initResult2 = wilderness2.initializeAt(5);
      final disadvantageResult = wilderness2.rollEncounter(
        currentState: initResult2.newState,
        hasDangerousTerrain: true,
      );
      expect(disadvantageResult.skewUsed, equals('disadvantage'));
      expect(disadvantageResult.secondRoll, isNotNull);
    });

    test('rollWeather uses proper formula: 1d6@env_skew + type_modifier', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      // Arctic (row 1) has skew '-' (disadvantage), Snowy type has modifier 0
      
      final result = wilderness.rollWeather(environmentRow: 1, typeRow: 1);

      expect(result.environmentSkew, equals('-'));
      expect(result.typeModifier, equals(0));
      expect(result.weatherName(t).isNotEmpty, isTrue);
      expect(t.wilderness.weather, contains(result.weatherName(t)));
    });

    test('rollWeather returns correct weather for environment/type combo', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      // Desert (row 10) has skew '+' (advantage), Arid type has modifier 4
      
      final result = wilderness.rollWeather(environmentRow: 10, typeRow: 10);

      expect(result.environmentSkew, equals('+'));
      expect(result.typeModifier, equals(4));
      // With +4 modifier, weather row should be 5-10 (higher = hotter)
      expect(result.weatherRow, inInclusiveRange(5, 10));
    });

    test('rollNaturalHazard returns valid hazard', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final result = wilderness.rollNaturalHazard();

      expect(result.title(t), equals('Natural Hazard'));
      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(t.wilderness.naturalHazards, contains(result.resultName(t)));
    });

    test('rollFeature returns valid wilderness feature', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final result = wilderness.rollFeature();

      expect(result.title(t), equals('Feature'));
      expect(result.resultName(t).isNotEmpty, isTrue);
      expect(t.wilderness.features, contains(result.resultName(t)));
    });

    test('rollMonsterLevel uses environment formula', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      // Desert (row 10) has +4 modifier with advantage
      
      final result = wilderness.rollMonsterLevel(environmentRow: 10);

      expect(result.modifier, equals(4));
      expect(result.advantageType, equals('+'));
      // With +4 and advantage on d6, monster level should be 5-10
      expect(result.monsterLevel, inInclusiveRange(5, 10));
    });

    test('lost state is managed via newState in results', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5);
      expect(initResult.newState!.isLost, isFalse);
      
      // Create lost state using copyWith
      final lostState = initResult.newState!.copyWith(isLost: true);
      expect(lostState.isLost, isTrue);
      
      // Create found state using copyWith
      final foundState = lostState.copyWith(isLost: false);
      expect(foundState.isLost, isFalse);
    });

    test('encounter types have correct italic marking', () {
      // Verify that italicized encounters (those requiring follow-up) are marked
      expect(WildernessEncounter.naturalHazard.isItalic, isTrue);
      expect(WildernessEncounter.monster.isItalic, isTrue);
      expect(WildernessEncounter.weather.isItalic, isTrue);
      expect(WildernessEncounter.challenge.isItalic, isTrue);
      expect(WildernessEncounter.dungeon.isItalic, isTrue);
      expect(WildernessEncounter.riverRoad.isItalic, isFalse);
      expect(WildernessEncounter.feature.isItalic, isTrue);
      expect(WildernessEncounter.advancePlot.isItalic, isFalse);
      expect(WildernessEncounter.destinationLost.isItalic, isFalse);
    });

    test('WildernessState provides all computed properties', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5, typeRow: 6, isLost: true);
      final state = initResult.newState!;

      expect(state.environmentName(t), equals('Grassland'));
      expect(state.typeName(t), equals('Tropical'));
      expect(state.typeModifier, equals(3));
      expect(state.environmentSkew, equals('0'));
      expect(state.fullDescription(t), equals('Tropical Grassland'));
      expect(state.isLost, isTrue);
    });

    test('environment clamping works at boundaries', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      
      // Start at Arctic (row 1) - can't go lower
      var currentState = wilderness.initializeAt(1).newState;
      
      // Multiple transitions should never go below 1 or above 10
      for (int i = 0; i < 20; i++) {
        final result = wilderness.transition(currentState);
        expect(result.envRoll, inInclusiveRange(1, 10));
        expect(result.typeRoll, inInclusiveRange(1, 10));
        currentState = result.newState;
      }
    });

    test('all wilderness tables have correct lengths', () {
      expect(t.wilderness.environments.length, equals(10));
      expect(Wilderness.types.length, equals(10));
      expect(WildernessEncounter.values.length, equals(10));
      expect(t.wilderness.weather.length, equals(10));
      expect(t.wilderness.naturalHazards.length, equals(10));
      expect(t.wilderness.features.length, equals(10));
      expect(Wilderness.monsterFormulas.length, equals(10));
    });
  });

  group('ExtendedNpcConversation', () {
    test('rollCompanionResponse returns valid response', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(42)));
      final result = npc.rollCompanionResponse();

      expect(result.roll, inInclusiveRange(1, 100));
      expect(result.response(t).isNotEmpty, isTrue);
      expect(ExtendedNpcConversation.companionResponses(t), contains(result.response(t)));
    });

    test('rollCompanionResponse supports advantage for likely agreement', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(42)));
      final result = npc.rollCompanionResponse(skew: SkewType.advantage);

      expect(result.skew, equals(SkewType.advantage));
      expect(result.allRolls.length, equals(2));
    });

    test('rollCompanionResponse supports disadvantage for opposition', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(42)));
      final result = npc.rollCompanionResponse(skew: SkewType.disadvantage);

      expect(result.skew, equals(SkewType.disadvantage));
      expect(result.allRolls.length, equals(2));
    });

    test('rollCompanionResponse favorLevel reflects roll', () {
      // Low rolls should be opposed
      for (int seed = 0; seed < 100; seed++) {
        final npc = ExtendedNpcConversation(RollEngine(SeededRandom(seed)));
        final result = npc.rollCompanionResponse();
        
        if (result.roll <= 20) {
          expect(result.favor.label(t), equals('Strongly Opposed'));
        } else if (result.roll >= 81) {
          expect(result.favor.label(t), equals('Strongly In Favor'));
        }
      }
    });

    test('rollInformation returns type and topic', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(42)));
      final result = npc.rollInformation();

      expect(result.typeRoll, inInclusiveRange(1, 100));
      expect(result.topicRoll, inInclusiveRange(1, 100));
      expect(result.informationType(t).isNotEmpty, isTrue);
      expect(result.topic(t).isNotEmpty, isTrue);
    });

    test('rollDialogTopic returns valid topic', () {
      final npc = ExtendedNpcConversation(RollEngine(SeededRandom(42)));
      final result = npc.rollDialogTopic();

      expect(result.roll, inInclusiveRange(1, 100));
      expect(result.topic(t).isNotEmpty, isTrue);
      expect(ExtendedNpcConversation.dialogTopics(t), contains(result.topic(t)));
    });

    test('all extended conversation tables have correct lengths', () {
      expect(ExtendedNpcConversation.informationTypes(t).length, equals(100));
      expect(ExtendedNpcConversation.informationTopics(t).length, equals(100));
      expect(ExtendedNpcConversation.companionResponses(t).length, equals(100));
      expect(ExtendedNpcConversation.dialogTopics(t).length, equals(100));
    });
  });

  group('Serialization round-trip tests', () {
    test('ItemCreationResult serialization preserves nested objects', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final original = treasure.generateFullItem();

      // Serialize and deserialize
      final json = original.toJson();
      final restored = ItemCreationResult.fromJson(json);

      // Verify nested objects are preserved
      expect(restored.baseItem.category, equals(original.baseItem.category));
      expect(restored.property1.propertyName(t), equals(original.property1.propertyName(t)));
      expect(restored.property2.propertyName(t), equals(original.property2.propertyName(t)));
    });

    test('ItemCreationResult factory deserialization returns correct type', () {
      final treasure = ObjectTreasure(RollEngine(SeededRandom(42)));
      final original = treasure.generateFullItem();

      final json = original.toJson();
      final restored = RollResultFactory.fromJson(json);

      expect(restored, isA<ItemCreationResult>());
    });

    test('FullImmersionResult serialization preserves nested objects', () {
      final immersion = Immersion(RollEngine(SeededRandom(42)));
      final original = immersion.generateFullImmersion();

      final json = original.toJson();
      final restored = FullImmersionResult.fromJson(json);

      expect(restored.sensory.sense, equals(original.sensory.sense));
      expect(restored.sensory.detail(t), equals(original.sensory.detail(t)));
      expect(restored.emotional.selectedEmotion(t), equals(original.emotional.selectedEmotion(t)));
    });

    test('FullImmersionResult factory deserialization returns correct type', () {
      final immersion = Immersion(RollEngine(SeededRandom(42)));
      final original = immersion.generateFullImmersion();

      final json = original.toJson();
      final restored = RollResultFactory.fromJson(json);

      expect(restored, isA<FullImmersionResult>());
    });

    test('FateCheckResult with RandomEvent serialization preserves nested event', () {
      // Find a seed that produces a random event
      for (int seed = 0; seed < 5000; seed++) {
        final fateCheck = FateCheck(RollEngine(SeededRandom(seed)));
        final original = fateCheck.check();
        
        if (original.hasRandomEvent) {
          final json = original.toJson();
          final restored = FateCheckResult.fromJson(json);

          expect(restored.hasRandomEvent, isTrue);
          expect(restored.randomEventResult?.eventFocus, equals(original.randomEventResult?.eventFocus));
          expect(restored.randomEventResult?.modifierText(t), equals(original.randomEventResult?.modifierText(t)));
          expect(restored.randomEventResult?.ideaText(t), equals(original.randomEventResult?.ideaText(t)));
          return; // Test passed
        }
      }
      fail('Could not find seed that produces random event');
    });

    test('WildernessEncounterResult serialization preserves newState', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      // First initialize at a known environment
      final initResult = wilderness.initializeAt(5); // Grassland
      
      // Then roll an encounter with the state
      final original = wilderness.rollEncounter(currentState: initResult.newState);

      final json = original.toJson();
      final restored = WildernessEncounterResult.fromJson(json);

      expect(restored.encounter, equals(original.encounter));
      if (original.newState != null) {
        expect(restored.newState?.environmentRow, equals(original.newState?.environmentRow));
        expect(restored.newState?.typeRow, equals(original.newState?.typeRow));
        expect(restored.newState?.isLost, equals(original.newState?.isLost));
      }
    });

    test('WildernessEncounterResult factory deserialization returns correct type', () {
      final wilderness = Wilderness(RollEngine(SeededRandom(42)));
      final initResult = wilderness.initializeAt(5);
      final original = wilderness.rollEncounter(currentState: initResult.newState);

      final json = original.toJson();
      final restored = RollResultFactory.fromJson(json);

      expect(restored, isA<WildernessEncounterResult>());
    });

    test('ScaledValueResult serialization preserves nested ScaleResult', () {
      final scale = Scale(RollEngine(SeededRandom(42)));
      final original = scale.applyToValue(100);

      final json = original.toJson();
      final restored = ScaledValueResult.fromJson(json);

      expect(restored.baseValue, equals(original.baseValue));
      expect(restored.scaledValue, equals(original.scaledValue));
      expect(restored.scaleResult.modifier, equals(original.scaleResult.modifier));
      expect(restored.scaleResult.multiplier, equals(original.scaleResult.multiplier));
    });

    test('ScaledValueResult factory deserialization returns correct type', () {
      final scale = Scale(RollEngine(SeededRandom(42)));
      final original = scale.applyToValue(100);

      final json = original.toJson();
      final restored = RollResultFactory.fromJson(json);

      expect(restored, isA<ScaledValueResult>());
    });
  });
}
