import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/results/ironsworn_result.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/ui/theme/juice_theme.dart';
import 'package:juice_roll/ui/widgets/dice_roll_dialog.dart';

import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1(
  String className, {
  required String type,
  required String description,
  required List<int> dice,
  required int total,
  String? interpretation,
  Map<String, dynamic>? metadata,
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
    test('action roll keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'IronswornActionResult',
        type: 'ironswornAction',
        description: 'Action Roll +3',
        dice: [5, 4, 4],
        total: 8,
        interpretation: 'Strong Hit with a Match!',
        metadata: {
          'actionDie': 5,
          'challengeDice': [4, 4],
          'statBonus': 2,
          'adds': 1,
          'actionScore': 8,
          'outcome': 'strongHit',
          'isMatch': true,
        },
      ));

      expect(result, isA<IronswornActionResult>());
      expect(result.title(en), 'Action Roll +3');
      expect(result.summary(en), 'Strong Hit with a Match!');
    });

    test('yes/no oracle keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'IronswornYesNoResult',
        type: 'ironswornOracle',
        description: 'Ask the Oracle (50/50)',
        dice: [33],
        total: 33,
        interpretation: 'No! (Extreme/Twist)',
        metadata: {'roll': 33, 'odds': 'fiftyFifty', 'isYes': false, 'isMatch': true},
      )) as IronswornYesNoResult;

      expect(result.title(en), 'Ask the Oracle (50/50)');
      expect(result.summary(en), 'No! (Extreme/Twist)');
      expect(result.answer, IronswornAnswer.no);
    });

    test('cursed oracle keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'IronswornCursedOracleResult',
        type: 'ironswornOracle',
        description: 'Cursed Oracle: Peril',
        dice: [77, 10],
        total: 77,
        interpretation: '77 + Match + CURSED!',
        metadata: {
          'oracleRoll': 77,
          'cursedDie': 10,
          'isCursed': true,
          'isMatch': true,
          'oracleTable': 'Peril',
        },
      ));

      expect(result.title(en), 'Cursed Oracle: Peril');
      expect(result.summary(en), '77 + Match + CURSED!');
    });

    test('momentum burn keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'IronswornMomentumBurnResult',
        type: 'ironswornAction',
        description: 'Action Roll (Momentum Burn)',
        dice: [1, 5, 7],
        total: 9,
        interpretation: 'Miss → Strong Hit (Momentum Burned!)',
        metadata: {
          'actionDie': 1,
          'challengeDice': [5, 7],
          'statBonus': 1,
          'adds': 0,
          'originalActionScore': 2,
          'momentumValue': 9,
          'originalOutcome': 'miss',
          'burnedOutcome': 'strongHit',
          'isMatch': false,
          'momentumBurned': true,
        },
      ));

      expect(result.title(en), 'Action Roll (Momentum Burn)');
      expect(result.summary(en), 'Miss → Strong Hit (Momentum Burned!)');
    });

    test('plain dice roll stays a generic result with its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'RollResult',
        type: 'advantage',
        description: '2d6 (advantage)',
        dice: [5, 6],
        total: 12,
        interpretation: 'Chose 11 over 4',
        metadata: {'discarded': [1, 3], 'discardedSum': 4},
      ));

      expect(result.title(en), '2d6 (advantage)');
      expect(result.summary(en), 'Chose 11 over 4');
    });
  });

  group('English text', () {
    test('progress, oracle and burn without upgrade', () {
      expect(
        IronswornProgressResult(progressScore: 6, challengeDice: [3, 8])
            .summary(en),
        'Weak Hit',
      );
      expect(IronswornProgressResult(progressScore: 6, challengeDice: [3, 8])
          .title(en), 'Progress Roll');
      expect(IronswornOracleResult(oracleRoll: 44).summary(en),
          '44 (Match - Twist!)');
      expect(IronswornOracleResult(oracleRoll: 44).title(en), 'Oracle Roll');
      expect(
        IronswornMomentumBurnResult(
          actionDie: 6,
          challengeDice: [2, 2],
          momentumValue: 4,
        ).summary(en),
        'Strong Hit (Momentum: 4) with a Match!',
      );
      expect(IronswornOdds.likely.rangeDescription(en), 'Yes on 26-100');
    });

    test('dice roller titles keep their format', () {
      expect(
        DiceRollResult(
          type: RollType.advantage,
          diceCount: 2,
          diceSides: 6,
          dice: [5, 6],
          modifier: 1,
          discardedRoll: [1, 3],
        ).title(en),
        '2d6 (advantage)',
      );
      expect(
        DiceRollResult(
          type: RollType.disadvantage,
          diceCount: 1,
          diceSides: 20,
          dice: [4],
          discardedRoll: [17],
        ).summary(en),
        'Chose 4 over 17',
      );
      expect(
        DiceRollResult(
          type: RollType.skewed,
          diceCount: 2,
          diceSides: 6,
          dice: [5, 6],
          skew: 2,
        ).title(en),
        '2d6 (skew +2)',
      );
      expect(
        DiceRollResult(
          type: RollType.standard,
          diceCount: 3,
          diceSides: 6,
          dice: [1, 2, 3],
          modifier: -1,
        ).title(en),
        '3d6-1',
      );
    });
  });

  group('Dice roller results', () {
    test('total adds the modifier to the kept dice', () {
      final result = DiceRollResult(
        type: RollType.advantage,
        diceCount: 2,
        diceSides: 6,
        dice: [5, 6],
        modifier: 1,
        discardedRoll: [1, 3],
      );

      expect(result.total, 12);
      expect(result.summary(en), 'Chose 11 over 4');
    });

    test('round trip keeps dice and options', () {
      final original = DiceRollResult(
        type: RollType.skewed,
        diceCount: 2,
        diceSides: 6,
        dice: [5, 6],
        modifier: 2,
        skew: -1,
      );
      final restored = _roundTrip(original) as DiceRollResult;

      expect(restored.type, RollType.skewed);
      expect(restored.diceResults, [5, 6]);
      expect(restored.total, 13);
      expect(restored.skew, -1);
      expect(restored.title(en), '2d6 (skew -1)');
    });

    test('older app versions still find English text and display keys', () {
      final json = DiceRollResult(
        type: RollType.disadvantage,
        diceCount: 2,
        diceSides: 6,
        dice: [1, 3],
        discardedRoll: [5, 6],
      ).toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], '2d6 (disadvantage)');
      expect(json['interpretation'], 'Chose 4 over 11');
      expect(meta['discarded'], [5, 6]);
      expect(meta['discardedSum'], 11);
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('outcome names are frozen', () {
      expect(IronswornOutcome.values.map((e) => e.name),
          ['strongHit', 'weakHit', 'miss']);
    });

    test('odds names are frozen', () {
      expect(IronswornOdds.values.map((e) => e.name), [
        'almostCertain',
        'likely',
        'fiftyFifty',
        'unlikely',
        'smallChance',
      ]);
    });

    test('roll kind names are frozen', () {
      expect(IronswornRollKind.values.map((e) => e.name),
          ['action', 'progress', 'oracle', 'yesno', 'cursed']);
    });

    test('unknown roll kind falls back to action', () {
      expect(IronswornRollKind.parse('bogus'), IronswornRollKind.action);
      expect(IronswornRollKind.parse(null), IronswornRollKind.action);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;
      test('${locale.languageTag}: every enum value has a label', () {
        for (final outcome in IronswornOutcome.values) {
          expect(outcome.label(t), isNotEmpty);
          expect(outcome.description(t), isNotEmpty);
        }
        for (final odds in IronswornOdds.values) {
          expect(odds.label(t), isNotEmpty);
          expect(odds.shortLabel(t), isNotEmpty);
        }
        for (final kind in IronswornRollKind.values) {
          expect(kind.label(t), isNotEmpty);
          expect(kind.hint(t), isNotEmpty);
        }
      });
    }
  });

  group('Dice roll dialog', () {
    Future<RollResult?> roll(
      WidgetTester tester, {
      int mode = 0,
      String ironswornRollType = 'action',
    }) async {
      await tester.binding.setSurfaceSize(const Size(430, 1400));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      RollResult? rolled;
      await tester.pumpWidget(withTranslations(MaterialApp(
        theme: JuiceTheme.themeData,
        home: Scaffold(
          body: DiceRollDialog(
            rollEngine: RollEngine(SeededRandom(7)),
            onRoll: (r) => rolled = r,
            initialDiceMode: mode,
            initialIronswornRollType: ironswornRollType,
          ),
        ),
      )));

      await tester.tap(find.text(en.dice.dialog.roll));
      await tester.pumpAndSettle();
      return rolled;
    }

    testWidgets('standard mode rolls a dice result', (tester) async {
      final result = await roll(tester);

      expect(result, isA<DiceRollResult>());
      expect(result!.title(en), '2d6');
    });

    testWidgets('ironsworn mode restores the saved roll type', (tester) async {
      final result = await roll(tester, mode: 2, ironswornRollType: 'yesno');

      expect(result, isA<IronswornYesNoResult>());
    });
  });
}
