import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/details.dart';
import 'package:juice_roll/presets/next_scene.dart';
import 'package:juice_roll/presets/random_event.dart' show TableWord;
import 'package:juice_roll/presets/npc_action.dart';
import 'package:juice_roll/presets/settlement.dart';
import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1(
  String className, {
  required String description,
  required List<int> dice,
  required int total,
  String? interpretation,
  required Map<String, dynamic> metadata,
  String type = 'npcAction',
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
    test('action result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'NpcActionResult',
        description: 'NPC Action (d10 Active @+)',
        dice: [2, 1],
        total: 2,
        interpretation: 'Talks',
        metadata: {
          'column': 'action',
          'result': 'Talks',
          'roll': 2,
          'dieSize': 10,
          'disposition': 'active',
          'context': 'active',
          'allRolls': [2, 1],
        },
      )) as NpcActionResult;

      expect(result.title(en), 'NPC Action (d10 Active @+)');
      expect(result.summary(en), 'Talks');
    });

    test('need result with skew keeps its title', () {
      final result = RollResultFactory.fromJson(_v1(
        'NpcActionResult',
        description: 'NPC Need (@- Primitive)',
        dice: [3, 8],
        total: 3,
        interpretation: 'Recovery',
        metadata: {
          'column': 'need',
          'result': 'Recovery',
          'roll': 3,
          'needSkew': 'primitive',
          'allRolls': [3, 8],
        },
      )) as NpcActionResult;

      expect(result.title(en), 'NPC Need (@- Primitive)');
      expect(result.summary(en), 'Recovery');
    });

    test('motive with a History follow-up keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'MotiveWithFollowUpResult',
        description: 'NPC Motive',
        dice: [1, 1],
        total: 1,
        interpretation: 'History → Backstory',
        metadata: {
          'column': 'motive',
          'roll': 1,
          'motive': 'History',
          'history': 'Backstory',
        },
      )) as MotiveWithFollowUpResult;

      expect(result.motive, NpcMotive.history);
      expect(result.title(en), 'NPC Motive');
      expect(result.summary(en), 'History → Backstory');
      expect(result.followUpText(en), 'Backstory');
      expect(result.hasFollowUp, isTrue);
    });

    test('motive with an expanded Focus keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'MotiveWithFollowUpResult',
        description: 'NPC Motive',
        dice: [10, 6, 3],
        total: 10,
        interpretation: 'Focus → Person → Noble',
        metadata: {
          'column': 'motive',
          'roll': 10,
          'motive': 'Focus',
          'focus': 'Person',
          'focusExpansionRoll': 3,
          'focusExpanded': 'Noble',
        },
      )) as MotiveWithFollowUpResult;

      expect(result.motive, NpcMotive.focus);
      expect(result.summary(en), 'Focus → Person → Noble');
    });

    test('simple profile keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'SimpleNpcProfileResult',
        description: 'NPC Simple Profile (Need: @+ Complex)',
        dice: [2, 9, 7],
        total: 18,
        interpretation: 'Curious / Recognition / Wealth',
        metadata: {
          'personality': 'Curious',
          'personalityRoll': 2,
          'need': 'Recognition',
          'needRoll': 9,
          'motive': 'Wealth',
          'motiveRoll': 7,
          'needSkew': 'complex',
          'needAllRolls': [9, 4],
        },
      )) as SimpleNpcProfileResult;

      expect(result.title(en), 'NPC Simple Profile (Need: @+ Complex)');
      expect(result.summary(en), 'Curious / Recognition / Wealth');
      expect(result.motiveKind, NpcMotive.wealth);
    });

    test('full profile keeps its text', () {
      // Written by the app before localization.
      final result = RollResultFactory.fromJson(_v1(
        'NpcProfileResult',
        description: 'NPC Full Profile',
        dice: [1, 8, 9, 10, 7, 9, 3, 6, 2, 3],
        total: 28,
        interpretation: 'Cautious, yet Compassionate / Recognition / '
            'Focus → Information\n🟨 Midas Gold\n'
            'Maximum Familiarity + Mundane Durability',
        metadata: {
          'primaryPersonality': 'Cautious',
          'primaryPersonalityRoll': 1,
          'secondaryPersonality': 'Compassionate',
          'secondaryPersonalityRoll': 8,
          'need': 'Recognition',
          'needRoll': 9,
          'motive': 'Focus',
          'motiveRoll': 10,
          'needSkew': 'none',
          'needAllRolls': [9],
          'focus': 'Information',
          'color': 'Midas Gold',
          'property1': 'Maximum Familiarity',
          'property2': 'Mundane Durability',
        },
      )) as NpcProfileResult;

      expect(result.title(en), 'NPC Full Profile');
      expect(result.summary(en), result.interpretation);
      expect(result.summary(en),
          'Cautious, yet Compassionate / Recognition / Focus → Information\n'
          '🟨 Midas Gold\nMaximum Familiarity + Mundane Durability');
    });

    test('dual personality keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DualPersonalityResult',
        description: 'Dual Personality',
        dice: [9, 5],
        total: 14,
        interpretation: 'Confident, yet Reserved',
        metadata: {'primary': 'Confident', 'secondary': 'Reserved'},
      )) as DualPersonalityResult;

      expect(result.title(en), 'Dual Personality');
      expect(result.summary(en), 'Confident, yet Reserved');
    });

    test('complex NPC with an Environment focus keeps its text', () {
      final details = Details(RollEngine(SeededRandom(1)));
      final color = details.rollColor();
      final prop1 = details.rollProperty();
      final prop2 = details.rollProperty();
      final result = RollResultFactory.fromJson(_v1(
        'ComplexNpcResult',
        description: 'Complex NPC',
        dice: [1, 2, 3, 10, 4, 6],
        total: 14,
        metadata: {
          'primaryPersonalityRoll': 1,
          'primaryPersonality': 'Cautious',
          'secondaryPersonalityRoll': 1,
          'secondaryPersonality': 'Cautious',
          'needRoll': 3,
          'need': 'Recovery',
          'needSkew': 'complex',
          'needAllRolls': [3, 2],
          'motiveRoll': 10,
          'motive': 'Focus',
          'focusJson': {
            'className': 'FocusResult',
            'type': 'nextScene',
            'description': 'Focus',
            'diceResults': [4],
            'total': 4,
            'interpretation': 'Environment',
            'timestamp': '2025-01-01T12:00:00.000',
            'metadata': {'focus': 'Environment', 'roll': 4},
          },
          'focusExpansionRoll': 6,
          'focusExpanded': 'Forest',
          'colorJson': color.toJson(),
          'property1Json': prop1.toJson(),
          'property2Json': prop2.toJson(),
        },
      )) as ComplexNpcResult;

      expect(result.title(en), 'Complex NPC');
      expect(result.personalityDisplay(en), 'Very Cautious');
      expect(result.needName(en), 'Recovery');
      expect(result.motiveDisplay(en), 'Focus → Environment → Forest');
      expect(result.followUp.expansion, NpcFocusExpansion.environment);
    });

    test('settlement NPC reads the profile by its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'SimpleNpcResult',
        type: 'settlement',
        description: 'Simple NPC',
        dice: [1, 2, 3, 4],
        total: 10,
        interpretation: 'Kalo: Organized, Status, Treasure',
        metadata: {
          'name': 'Kalo',
          'personality': 'Organized',
          'need': 'Status',
          'motive': 'Treasure',
        },
      )) as SimpleNpcResult;

      expect(result.profile.personalityName(en), 'Organized');
      expect(result.profile.needName(en), 'Status');
      expect(result.profile.motiveName(en), 'Treasure');
      expect(result.interpretation, 'Kalo: Organized, Status, Treasure');
    });
  });

  group('Saved results', () {
    test('embedded follow-ups survive a save', () {
      for (var seed = 0; seed < 200; seed++) {
        final npc = NpcAction(RollEngine(SeededRandom(seed)));
        final original = npc.generateProfile();
        final restored = _roundTrip(original) as NpcProfileResult;

        expect(restored.summary(en), original.summary(en), reason: 'seed $seed');
        expect(restored.diceResults, original.diceResults, reason: 'seed $seed');
      }
    });

    test('motive follow-ups survive a save', () {
      for (var seed = 0; seed < 200; seed++) {
        final npc = NpcAction(RollEngine(SeededRandom(seed)));
        final original = npc.rollMotiveWithFollowUp();
        final restored = _roundTrip(original) as MotiveWithFollowUpResult;

        expect(restored.summary(en), original.summary(en), reason: 'seed $seed');
        expect(restored.followUp.expansion, original.followUp.expansion);
      }
    });

    test('a Location focus keeps its settlement name as rows', () {
      final name = SettlementNameResult(prefixRoll: 2, suffixRoll: 5);
      final original = MotiveWithFollowUpResult(
        roll: NpcMotive.focus.index + 1,
        followUp: NpcMotiveFollowUp(
          focus: FocusResult(
              roll: SceneFocus.location.index + 1,
              focusWord: TableWord(SceneFocus.location.index + 1)),
          expansion: NpcFocusExpansion.location,
          expansionRoll: 4,
          locationName: name,
        ),
      );
      final restored = _roundTrip(original) as MotiveWithFollowUpResult;

      expect(restored.followUp.locationName?.diceResults, name.diceResults);
      expect(restored.followUp.expandedText(en), name.settlementName(en));
      expect(restored.summary(en), original.summary(en));
      expect(original.summary(en),
          'Focus → Location → ${name.settlementName(en)}');
    });

    test('older app versions still find English text in metadata', () {
      final npc = NpcAction(RollEngine(SeededRandom(42)));
      final profile = npc.generateSimpleProfile();
      final meta = profile.toJson()['metadata'] as Map<String, dynamic>;

      expect(meta['personality'], en.npcAction.personalities[profile.personalityRoll - 1]);
      expect(meta['need'], en.npcAction.needs[profile.needRoll - 1]);
      expect(meta['motive'], profile.motiveKind.label(en));
      expect(profile.toJson()['interpretation'], profile.summary(en));
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('enum names are frozen', () {
      expect(NpcColumn.values.map((e) => e.name),
          ['personality', 'need', 'motive', 'action', 'combat']);
      expect(NpcDisposition.values.map((e) => e.name), ['passive', 'active']);
      expect(NpcContext.values.map((e) => e.name), ['passive', 'active']);
      expect(NpcFocus.values.map((e) => e.name), ['passive', 'active']);
      expect(NpcObjective.values.map((e) => e.name), ['defensive', 'offensive']);
      expect(NeedSkew.values.map((e) => e.name), ['none', 'primitive', 'complex']);
      expect(NpcFocusExpansion.values.map((e) => e.name),
          ['monster', 'event', 'environment', 'person', 'location', 'object']);
      expect(NpcMotive.values.map((e) => e.name), [
        'history',
        'family',
        'experience',
        'flaws',
        'reputation',
        'superiors',
        'wealth',
        'equipment',
        'treasure',
        'focus',
      ]);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final n = locale.translations.npcAction;
      final tables = {
        'personalities': (n.personalities, en.npcAction.personalities),
        'needs': (n.needs, en.npcAction.needs),
        'actions': (n.actions, en.npcAction.actions),
        'combatActions': (n.combatActions, en.npcAction.combatActions),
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

      test('${locale.languageTag}: every motive and column has a label', () {
        for (final motive in NpcMotive.values) {
          expect(motive.label(locale.translations), isNotEmpty);
        }
        for (final column in NpcColumn.values) {
          expect(column.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
