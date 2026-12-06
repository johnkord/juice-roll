import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/expectation_check.dart';
import 'package:juice_roll/presets/fate_check.dart';
import 'package:juice_roll/presets/random_event.dart';
import 'package:juice_roll/presets/scale.dart';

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
    test('fate check with a random event keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FateCheckResult',
        type: 'fateCheck',
        description: 'Fate Check (Likely)',
        dice: [0, 0, 4, 2, 7, 3],
        total: 0,
        interpretation: 'Yes + Random Event! + Advance Time: Ancient Weapon',
        metadata: {
          'likelihood': 'Likely',
          'fateDice': [0, 0],
          'fateSum': 0,
          'intensity': 4,
          'outcome': 'yes',
          'specialTrigger': 'randomEvent',
          'primaryOnLeft': true,
          'randomEvent': {
            'focus': 'Advance Time',
            'focusRoll': 2,
            'modifier': 'Ancient',
            'modifierRoll': 7,
            'idea': 'Weapon',
            'ideaRoll': 3,
          },
        },
      )) as FateCheckResult;

      expect(result.likelihood, Likelihood.likely);
      expect(result.title(en), 'Fate Check (Likely)');
      expect(result.summary(en),
          'Yes + Random Event! + Advance Time: Ancient Weapon');
      expect(result.intensityDescription(en), 'Moderate');
      expect(result.randomEventResult?.eventFocus.label(en), 'Advance Time');
    });

    test('fate check with an unknown likelihood falls back to Even Odds', () {
      final result = RollResultFactory.fromJson(_v1(
        'FateCheckResult',
        type: 'fateCheck',
        description: 'Fate Check (Somewhat)',
        dice: [1, 0, 2],
        total: 1,
        interpretation: 'Yes, because...',
        metadata: {
          'likelihood': 'Somewhat',
          'fateDice': [1, 0],
          'fateSum': 1,
          'intensity': 2,
          'outcome': 'yesBecause',
          'specialTrigger': null,
          'primaryOnLeft': true,
        },
      )) as FateCheckResult;

      expect(result.likelihood, Likelihood.evenOdds);
      expect(result.summary(en), 'Yes, because...');
      expect(result.becauseExample(en), startsWith('Minor:'));
    });

    test('expectation check keeps its meaning text', () {
      final result = RollResultFactory.fromJson(_v1(
        'ExpectationCheckResult',
        type: 'expectationCheck',
        description: 'Expectation Check',
        dice: [0, 0, 12, 40],
        total: 0,
        interpretation: 'Modified Idea: Ancient Weapon',
        metadata: {
          'fateDice': [0, 0],
          'fateSum': 0,
          'outcome': 'modifiedIdea',
          'meaning': 'Ancient Weapon',
        },
      )) as ExpectationCheckResult;

      expect(result.outcome, ExpectationOutcome.modifiedIdea);
      expect(result.title(en), 'Expectation Check');
      expect(result.summary(en), 'Modified Idea: Ancient Weapon');
      expect(result.meaningResult, isNull);
      expect(_roundTrip(result).diceResults, [0, 0, 12, 40]);
    });

    test('legacy Modified Idea localizes only when both dice explain the saved words', () {
      for (final words in ['Deceive Memory', 'Handwritten prompt']) {
        final result = RollResultFactory.fromJson(_v1(
          'ExpectationCheckResult',
          type: 'expectationCheck',
          description: 'Expectation Check',
          dice: [0, 0, 14, 7],
          total: 0,
          metadata: {'outcome': 'modifiedIdea', 'meaning': words},
        ));
        final ru = AppLocale.ru.translations;
        final restored = _roundTrip(result) as ExpectationCheckResult;
        expect(restored.diceResults, [0, 0, 14, 7]);
        expect(restored.summary(en), 'Modified Idea: $words');
        if (words == 'Deceive Memory') {
          expect(restored.meaningResult?.adjectiveText(ru), ru.meaning.adjectives[13]);
          expect(restored.meaningResult?.nounText(ru), ru.meaning.nouns[6]);
          expect(restored.summary(ru), contains(restored.meaningResult!.summary(ru)));
        } else {
          expect(restored.meaningResult, isNull);
          expect(restored.summary(ru), contains(words));
        }
      }
    });

    test('scale result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'ScaleResult',
        type: 'scale',
        description: 'Scale',
        dice: [1, 0, 4],
        total: 5,
        interpretation: '+10%',
        metadata: {
          'fateDice': [1, 0],
          'fateSum': 1,
          'intensity': 4,
          'modifier': '+10%',
          'multiplier': 1.1,
        },
      )) as ScaleResult;

      expect(result.title(en), 'Scale');
      expect(result.summary(en), '+10%');
      expect(result.examples(en).first,
          'Shop price: Slightly marked up, popular item');
    });

    test('scaled value without an embedded scale result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'ScaledValueResult',
        type: 'scale',
        description: 'Scaled Value',
        dice: [-1, -1, 1],
        total: -1,
        interpretation: '100 → 0.0 (-100%)',
        metadata: {
          'baseValue': 100,
          'scaledValue': 0.0,
          'modifier': '-100%',
          'multiplier': 0.0,
        },
      )) as ScaledValueResult;

      expect(result.title(en), 'Scaled Value');
      expect(result.summary(en), '100 → 0.0 (-100%)');
      final time = DateTime.parse('2025-01-01T12:00:00.000');
      expect(result.timestamp, time);
      expect(result.scaleResult.timestamp, time);
      expect(_roundTrip(result).timestamp, time);
    });
  });

  group('Saved results', () {
    test('embedded random event survives a save', () {
      final event = RandomEvent(RollEngine(SeededRandom(1))).generate();
      final result = FateCheckResult(
        likelihood: Likelihood.unlikely,
        fateDice: [0, 0],
        fateSum: 0,
        intensity: 3,
        outcome: FateCheckOutcome.no,
        specialTrigger: SpecialTrigger.randomEvent,
        randomEventResult: event,
      );

      final restored = _roundTrip(result) as FateCheckResult;

      expect(restored.likelihood, Likelihood.unlikely);
      expect(restored.randomEventResult?.summary(en), event.summary(en));
      expect(restored.summary(en), result.summary(en));
      expect(restored.diceResults, result.diceResults);
    });

    test('embedded meaning survives a save', () {
      ExpectationCheckResult? original;
      for (var seed = 0; original == null; seed++) {
        final result = ExpectationCheck(RollEngine(SeededRandom(seed))).check();
        if (result.hasMeaning) original = result;
      }

      final restored = _roundTrip(original) as ExpectationCheckResult;

      expect(restored.meaningResult?.meaningText(en),
          original.meaningResult!.meaningText(en));
      expect(restored.summary(en), original.summary(en));
      expect(restored.diceResults, original.diceResults);
    });

    test('older app versions still find English text in metadata', () {
      final result = FateCheckResult(
        likelihood: Likelihood.evenOdds,
        fateDice: [1, 1],
        fateSum: 2,
        intensity: 6,
        outcome: FateCheckOutcome.yesAnd,
      );
      final json = result.toJson();

      expect(json['description'], 'Fate Check (Even Odds)');
      expect(json['interpretation'], 'Yes, and...');
      expect((json['metadata'] as Map)['likelihood'], 'Even Odds');
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('likelihood names are frozen', () {
      expect(Likelihood.values.map((e) => e.name),
          ['unlikely', 'evenOdds', 'likely']);
    });

    test('fate check outcome names are frozen', () {
      expect(FateCheckOutcome.values.map((e) => e.name), [
        'noAnd',
        'noBecause',
        'no',
        'noBut',
        'unfavorable',
        'favorable',
        'yesBut',
        'yes',
        'yesBecause',
        'yesAnd',
      ]);
    });

    test('special trigger names are frozen', () {
      expect(SpecialTrigger.values.map((e) => e.name),
          ['randomEvent', 'invalidAssumption']);
    });

    test('expectation outcome names are frozen', () {
      expect(ExpectationOutcome.values.map((e) => e.name), [
        'expectedIntensified',
        'expected',
        'nextMostExpected',
        'favorable',
        'modifiedIdea',
        'unfavorable',
        'opposite',
        'oppositeIntensified',
      ]);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;
      final tables = {
        'fateCheck.intensities':
            (t.fateCheck.intensities, en.fateCheck.intensities),
        'fateCheck.becauseExamples':
            (t.fateCheck.becauseExamples, en.fateCheck.becauseExamples),
        'fateCheck.becausePrompts':
            (t.fateCheck.becausePrompts, en.fateCheck.becausePrompts),
        'expectationCheck.outcomes.modifiedIdeaPrompts': (
          t.expectationCheck.outcomes.modifiedIdeaPrompts,
          en.expectationCheck.outcomes.modifiedIdeaPrompts,
        ),
      };

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per die face', () {
          expect(table.length, english.length);
        });
      }

      test('${locale.languageTag}: every enum value has a label', () {
        for (final value in Likelihood.values) {
          expect(value.label(t), isNotEmpty);
        }
        for (final value in FateCheckOutcome.values) {
          expect(value.label(t), isNotEmpty);
          expect(value.description(t), isNotEmpty);
        }
        for (final value in SpecialTrigger.values) {
          expect(value.label(t), isNotEmpty);
          expect(value.description(t), isNotEmpty);
        }
        for (final value in ExpectationOutcome.values) {
          expect(value.label(t), isNotEmpty);
          expect(value.description(t), isNotEmpty);
          expect(value.npcBehavior(t), isNotEmpty);
        }
      });
    }
  });
}
