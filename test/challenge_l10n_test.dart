import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/challenge.dart';
import 'package:juice_roll/ui/dialogs/challenge_dialog.dart';
import 'package:juice_roll/ui/theme/juice_theme.dart';
import 'package:juice_roll/ui/widgets/result_displays/challenge_displays.dart';
import 'package:juice_roll/ui/widgets/roll_history.dart';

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
      'type': 'challenge',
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
    test('full challenge keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FullChallengeResult',
        description: 'Challenge',
        dice: [8, 2],
        total: 21,
        interpretation: 'Stealth (DC 12) OR Nature (DC 9)',
        metadata: {
          'physicalSkill': 'Stealth',
          'physicalRoll': 8,
          'physicalDc': 12,
          'mentalSkill': 'Nature',
          'mentalRoll': 2,
          'mentalDc': 9,
          'dcMethod': 'Easy (1d10@+)',
        },
      )) as FullChallengeResult;

      expect(result.title(en), 'Challenge');
      expect(result.summary(en), 'Stealth (DC 12) OR Nature (DC 9)');
      expect(result.physicalSkillName(en), 'Stealth');
      expect(result.mentalSkillName(en), 'Nature');
      expect(result.dcMethod, DcMethod.easy);
    });

    test('full challenge without rolls is read by skill names', () {
      final result = RollResultFactory.fromJson(_v1(
        'FullChallengeResult',
        description: 'Challenge',
        dice: [1, 1],
        total: 20,
        metadata: {
          'physicalSkill': 'Acrobatics',
          'physicalDc': 10,
          'mentalSkill': 'Religion',
          'mentalDc': 10,
          'dcMethod': 'Hard (1d10@-)',
        },
      )) as FullChallengeResult;

      expect(result.physicalSkillName(en), 'Acrobatics');
      expect(result.mentalSkillName(en), 'Religion');
      expect(result.dcMethod, DcMethod.hard);
    });

    test('DC result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'DcResult',
        description: 'DC',
        dice: [42],
        total: 13,
        interpretation: 'DC 13 (Balanced (1d100))',
        metadata: {'roll': 42, 'dc': 13, 'method': 'Balanced (1d100)'},
      )) as DcResult;

      expect(result.method, DcMethod.balanced);
      expect(result.title(en), 'DC');
      expect(result.summary(en), 'DC 13 (Balanced (1d100))');
    });

    test('quick DC keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'QuickDcResult',
        description: 'Quick DC',
        dice: [3, 4],
        total: 13,
        interpretation: 'DC 13',
        metadata: {
          'dice': [3, 4],
          'rawSum': 7,
          'dc': 13,
        },
      )) as QuickDcResult;

      expect(result.title(en), 'Quick DC');
      expect(result.summary(en), 'DC 13');
    });

    test('skill result keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'ChallengeSkillResult',
        description: 'Mental Challenge',
        dice: [6],
        total: 6,
        interpretation: 'Language (DC 12)',
        metadata: {
          'challengeType': 'mental',
          'roll': 6,
          'skill': 'Language',
          'suggestedDc': 12,
        },
      )) as ChallengeSkillResult;

      expect(result.challengeType, ChallengeType.mental);
      expect(result.title(en), 'Mental Challenge');
      expect(result.summary(en), 'Language (DC 12)');
      expect(result.skillName(en), 'Language');
    });

    test('percentage chance keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'PercentageChanceResult',
        description: '% Chance',
        dice: [5],
        total: 42,
        interpretation: '34-50%',
        metadata: {
          'roll': 5,
          'minPercent': 34,
          'maxPercent': 50,
          'percent': 42,
        },
      )) as PercentageChanceResult;

      expect(result.title(en), '% Chance');
      expect(result.summary(en), '34-50%');
      expect(result.chanceLabel(en), 'Even Odds');
    });
  });

  group('Saved results', () {
    final challenge = Challenge(RollEngine(SeededRandom(42)));

    test('full challenge survives a save', () {
      final result = challenge.rollFullChallenge(dcSkew: DcSkew.disadvantage);
      final restored = _roundTrip(result) as FullChallengeResult;

      expect(restored.physicalRoll, result.physicalRoll);
      expect(restored.mentalRoll, result.mentalRoll);
      expect(restored.dcMethod, DcMethod.hard);
      expect(restored.summary(en), result.summary(en));
    });

    test('DC and skill results survive a save', () {
      final dc = challenge.rollBalancedDc();
      expect((_roundTrip(dc) as DcResult).method, DcMethod.balanced);

      final skill = challenge.rollMentalChallenge();
      final restoredSkill = _roundTrip(skill) as ChallengeSkillResult;
      expect(restoredSkill.challengeType, ChallengeType.mental);
      expect(restoredSkill.skillName(en), skill.skillName(en));
    });

    test('older app versions still find English text in metadata', () {
      final result = FullChallengeResult(
        physicalRoll: 7,
        physicalDc: 11,
        mentalRoll: 6,
        mentalDc: 12,
        dcMethod: DcMethod.random,
      );
      final json = result.toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], 'Challenge');
      expect(json['interpretation'],
          'Sleight of Hand (DC 11) OR Language (DC 12)');
      expect(meta['physicalSkill'], 'Sleight of Hand');
      expect(meta['mentalSkill'], 'Language');
      expect(meta['dcMethod'], 'Random (1d10)');
    });
  });

  testWidgets('dialog shows table text in English', (tester) async {
    await tester.pumpWidget(withTranslations(MaterialApp(
      home: Scaffold(
        body: ChallengeDialog(
          challenge: Challenge(RollEngine(SeededRandom(1))),
          onRoll: (_) {},
        ),
      ),
    )));

    expect(find.text('Medicine, Survival, Athletics...'), findsOneWidget);
    expect(find.text('Nature, Arcana, Insight...'), findsOneWidget);
    expect(
      find.text('Stealth or Nature - Capture an elusive creature',
          findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('375px history keeps short options together and wraps long ones', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.reset);
    addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
    final fonts = FontLoader(JuiceTheme.fontFamilySans)
      ..addFont(rootBundle.load('assets/fonts/Roboto-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Roboto-Bold.ttf'));
    await fonts.load();
    registerChallengeDisplays();
    final roll = FullChallengeResult(
      physicalRoll: 3, physicalDc: 15, mentalRoll: 10, mentalDc: 17, dcMethod: DcMethod.random,
    );
    for (final locale in [AppLocale.en, AppLocale.ru]) {
      LocaleSettings.setLocaleSync(locale);
      await tester.pumpWidget(withTranslations(MaterialApp(
        theme: JuiceTheme.themeData, home: Scaffold(body: RollHistory(history: [roll])),
      )));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final t = locale.translations;
      final left = tester.getTopLeft(find.text(roll.physicalSkillName(t)));
      final right = tester.getTopLeft(find.text(roll.mentalSkillName(t)));
      expect(right.dy, locale == AppLocale.en ? equals(left.dy) : greaterThan(left.dy));
      expect(tester.getBottomRight(find.text(t.challenge.results.dc(dc: 17))).dx,
          lessThanOrEqualTo(375));
    }
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('challenge type names are frozen', () {
      expect(ChallengeType.values.map((e) => e.name), ['physical', 'mental']);
    });

    test('DC method names are frozen', () {
      expect(DcMethod.values.map((e) => e.name),
          ['random', 'easy', 'hard', 'balanced']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final c = locale.translations.challenge;
      final tables = {
        'physicalSkills': (c.physicalSkills, en.challenge.physicalSkills),
        'mentalSkills': (c.mentalSkills, en.challenge.mentalSkills),
      };

      for (final MapEntry(key: name, value: (table, english))
          in tables.entries) {
        test('${locale.languageTag}: $name has one row per die face', () {
          expect(table.length, english.length);
          expect(table.length, 10);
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

      test('${locale.languageTag}: every DC method has a label', () {
        for (final method in DcMethod.values) {
          expect(method.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
