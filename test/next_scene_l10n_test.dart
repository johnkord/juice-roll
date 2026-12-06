import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/interrupt_plot_point.dart';
import 'package:juice_roll/presets/next_scene.dart';
import 'package:juice_roll/presets/random_event.dart';
import 'package:juice_roll/ui/widgets/next_scene_dialog.dart';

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
      'type': 'nextScene',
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
    test('scene result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'NextSceneResult',
        description: 'Next Scene',
        dice: [-1, 1],
        total: 0,
        interpretation: 'Interrupt (Favorable)',
        metadata: {
          'fateDice': [-1, 1],
          'fateSum': 0,
          'sceneType': 'interruptFavorable',
          'requiresFollowUp': true,
          'followUpRoll': 'Plot Point',
        },
      )) as NextSceneResult;

      expect(result.title(en), 'Next Scene');
      expect(result.summary(en), 'Interrupt (Favorable)');
    });

    test('focus result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FocusResult',
        description: 'Focus',
        dice: [5],
        total: 5,
        interpretation: 'Community',
        metadata: {'focus': 'Community', 'roll': 5},
      )) as FocusResult;

      expect(result.sceneFocus, SceneFocus.community);
      expect(result.title(en), 'Focus');
      expect(result.summary(en), 'Community');
    });

    test('scene with a focus follow-up gets the focus back', () {
      final result = RollResultFactory.fromJson(_v1(
        'NextSceneWithFollowUpResult',
        description: 'Next Scene',
        dice: [1, 1, 10],
        total: 2,
        interpretation: 'Alter (Add Focus) → Ally',
        metadata: {
          'sceneType': 'alterAdd',
          'fateDice': [1, 1],
          'fateSum': 2,
          'focus': 'Ally',
        },
      )) as NextSceneWithFollowUpResult;

      expect(result.focusResult?.sceneFocus, SceneFocus.ally);
      expect(result.summary(en), 'Alter (Add Focus) → Ally');
      expect(result.diceResults, [1, 1, 10]);
    });

    test('scene with an idea follow-up keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'NextSceneWithFollowUpResult',
        description: 'Next Scene',
        dice: [1, -1, 9, 5],
        total: 0,
        interpretation: 'Alter (Remove Focus) → Stop Food',
        metadata: {
          'sceneType': 'alterRemove',
          'fateDice': [1, -1],
          'fateSum': 0,
          'idea': 'Stop Food',
        },
      )) as NextSceneWithFollowUpResult;

      expect(result.legacyFollowUpText, 'Stop Food');
      expect(result.summary(en), 'Alter (Remove Focus) → Stop Food');
      expect(result.diceResults, [1, -1, 9, 5]);

      final restored = _roundTrip(result) as NextSceneWithFollowUpResult;
      expect(restored.summary(en), 'Alter (Remove Focus) → Stop Food');
      expect(restored.diceResults, [1, -1, 9, 5]);
    });

    test('scene with a plot point follow-up keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'NextSceneWithFollowUpResult',
        description: 'Next Scene',
        dice: [-1, -1, 2, 7],
        total: -2,
        metadata: {
          'sceneType': 'interruptUnfavorable',
          'fateDice': [-1, -1],
          'fateSum': -2,
          'plotPoint': 'Action: Ambush',
        },
      )) as NextSceneWithFollowUpResult;

      expect(result.summary(en), 'Interrupt (Unfavorable) → Action: Ambush');
    });
  });

  group('Saved results', () {
    test('embedded follow-ups survive a save', () {
      final engine = RollEngine(SeededRandom(3));
      final scene = NextScene(engine).determineScene();
      final focus = NextScene(engine).rollFocus();
      final idea = RandomEvent(engine).rollModifierPlusIdea();
      final plotPoint = InterruptPlotPoint(engine).generate();

      for (final result in [
        NextSceneWithFollowUpResult(sceneResult: scene, focusResult: focus),
        NextSceneWithFollowUpResult(sceneResult: scene, ideaResult: idea),
        NextSceneWithFollowUpResult(
            sceneResult: scene, plotPointResult: plotPoint),
      ]) {
        final restored = _roundTrip(result) as NextSceneWithFollowUpResult;

        expect(restored.focusResult?.focusWord.row, result.focusResult?.focusWord.row);
        expect(restored.ideaResult?.phrase(en), result.ideaResult?.phrase(en));
        expect(restored.plotPointResult?.eventLabel(en),
            result.plotPointResult?.eventLabel(en));
        expect(restored.summary(en), result.summary(en));
        expect(restored.diceResults, result.diceResults);
      }
    });

    test('older app versions still find English text in metadata', () {
      final result = NextSceneWithFollowUpResult(
        sceneResult: NextSceneResult(
          fateDice: [1, 1],
          fateSum: 2,
          sceneType: SceneType.alterAdd,
        ),
        focusResult: FocusResult(roll: 10, focusWord: const TableWord(10)),
      );
      final json = result.toJson();

      expect(json['description'], 'Next Scene');
      expect(json['interpretation'], 'Alter (Add Focus) → Ally');
      expect((json['metadata'] as Map)['focus'], 'Ally');
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('scene type names are frozen', () {
      expect(SceneType.values.map((e) => e.name), [
        'normal',
        'alterAdd',
        'alterRemove',
        'interruptFavorable',
        'interruptUnfavorable',
      ]);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;

      test('${locale.languageTag}: focuses has one row per die face', () {
        expect(t.nextScene.focuses.length, SceneFocus.values.length);
        expect(t.nextScene.focuses.length, en.nextScene.focuses.length);
      });

      test('${locale.languageTag}: every scene type has its texts', () {
        for (final type in SceneType.values) {
          expect(type.label(t), isNotEmpty);
          expect(type.description(t), isNotEmpty);
        }
      });
    }
  });

  testWidgets('Next Scene dialog shows its English text', (tester) async {
    tester.view.physicalSize = const Size(1600, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(withTranslations(MaterialApp(
      home: Scaffold(
        body: NextSceneDialog(nextScene: NextScene(), onRoll: (_) {}),
      ),
    )));

    expect(find.text('Next Scene'), findsOneWidget);
    expect(find.text('Quick Roll (2dF)'), findsOneWidget);
    expect(find.text('"Ally" → Friend knocks on door.'), findsOneWidget);
  });
}
