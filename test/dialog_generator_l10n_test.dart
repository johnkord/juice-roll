import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/dialog_generator.dart';
import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1({
  required List<int> dice,
  required String interpretation,
  required Map<String, dynamic> metadata,
}) =>
    {
      'className': 'DialogResult',
      'type': 'dialog',
      'description': 'Dialog',
      'diceResults': dice,
      'total': dice[0] + dice[1],
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
    };

void main() {
  group('Sessions saved before localization', () {
    test('a move keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        dice: [4, 7],
        interpretation: '→ Need (Present) [Defensive tone about You]',
        metadata: {
          'direction': 'left',
          'directionRoll': 4,
          'tone': 'Defensive',
          'subject': 'You',
          'subjectRoll': 7,
          'oldFragment': 'Fact',
          'oldRow': 2,
          'oldCol': 2,
          'newFragment': 'Need',
          'isPast': false,
          'isDoubles': false,
          'row': 2,
          'col': 1,
          'fragmentDescription': 'NPC expresses a need or requirement',
        },
      )) as DialogResult;

      expect(result.direction, DialogDirection.left);
      expect(result.tone, DialogTone.defensive);
      expect(result.subject, DialogSubject.you);
      expect(result.oldFragment, DialogFragment.fact);
      expect(result.newFragment, DialogFragment.need);
      expect(result.title(en), 'Dialog');
      expect(result.summary(en), '→ Need (Present) [Defensive tone about You]');
      expect(result.fragmentDescription(en), 'NPC expresses a need or requirement');
      expect(result.movementDescription(en), 'Fact ← Need');
    });

    test('doubles keep their text', () {
      final result = RollResultFactory.fromJson(_v1(
        dice: [3, 3],
        interpretation: '[Defensive tone about Me] DOUBLES - Conversation Ends',
        metadata: {
          'direction': 'left',
          'directionRoll': 3,
          'tone': 'Defensive',
          'subject': 'Me',
          'subjectRoll': 3,
          'oldFragment': 'Fact',
          'oldRow': 2,
          'oldCol': 2,
          'newFragment': 'Fact',
          'isPast': false,
          'isDoubles': true,
          'row': 2,
          'col': 2,
          'fragmentDescription': 'NPC states a fact or observation',
        },
      )) as DialogResult;

      expect(result.summary(en),
          '[Defensive tone about Me] DOUBLES - Conversation Ends');
      expect(result.movementDescription(en), 'Conversation ends (doubles)');
    });

    test('missing fragment names fall back to the grid position', () {
      final result = RollResultFactory.fromJson(_v1(
        dice: [1, 9],
        interpretation: '→ Query (Past) [Neutral tone about Us]',
        metadata: {
          'direction': 'up',
          'tone': 'Neutral',
          'subject': 'Us',
          'oldFragment': 'Fact',
          'newFragment': 'Something renamed',
          'isPast': true,
          'isDoubles': false,
          'row': 1,
          'col': 1,
        },
      )) as DialogResult;

      expect(result.newFragment, DialogFragment.query);
      expect(result.summary(en), '→ Query (Past) [Neutral tone about Us]');
    });
  });

  group('Saved results', () {
    test('round trip keeps enums and positions', () {
      final generator = DialogGenerator(RollEngine(SeededRandom(11)));
      for (var i = 0; i < 10; i++) {
        final original = generator.generate();
        final restored =
            RollResultFactory.fromJson(original.toJson()) as DialogResult;

        expect(restored.direction, original.direction);
        expect(restored.tone, original.tone);
        expect(restored.subject, original.subject);
        expect(restored.oldFragment, original.oldFragment);
        expect(restored.newFragment, original.newFragment);
        expect(restored.summary(en), original.summary(en));
      }
    });

    test('older app versions still find English text in metadata', () {
      final json = DialogGenerator(RollEngine(SeededRandom(5))).generate().toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], 'Dialog');
      expect(['Neutral', 'Defensive', 'Aggressive', 'Helpful'], contains(meta['tone']));
      expect(['Them', 'Me', 'You', 'Us'], contains(meta['subject']));
      expect(meta['newFragment'], isA<String>());
      expect(meta['fragmentDescription'], startsWith('NPC '));
    });
  });

  group('Rolls', () {
    test('direction, tone and subject follow the d10 ranges', () {
      expect(DialogGenerator.getDirection(2), DialogDirection.up);
      expect(DialogGenerator.getDirection(3), DialogDirection.left);
      expect(DialogGenerator.getDirection(8), DialogDirection.right);
      expect(DialogGenerator.getDirection(10), DialogDirection.down);
      expect(DialogGenerator.getTone(5), DialogTone.defensive);
      expect(DialogGenerator.getTone(9), DialogTone.helpful);
      expect(DialogGenerator.getSubject(1), DialogSubject.them);
      expect(DialogGenerator.getSubject(6), DialogSubject.you);
      expect(DialogGenerator.getSubject(10), DialogSubject.us);
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('fragment names are frozen', () {
      expect(DialogFragment.values.map((e) => e.name),
          ['fact', 'query', 'need', 'want', 'action', 'denial', 'support']);
    });

    test('direction names are frozen', () {
      expect(DialogDirection.values.map((e) => e.name),
          ['up', 'left', 'right', 'down']);
    });

    test('tone names are frozen', () {
      expect(DialogTone.values.map((e) => e.name),
          ['neutral', 'defensive', 'aggressive', 'helpful']);
    });

    test('subject names are frozen', () {
      expect(DialogSubject.values.map((e) => e.name), ['them', 'me', 'you', 'us']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;
      test('${locale.languageTag}: every value has a label', () {
        for (final fragment in DialogFragment.values) {
          expect(fragment.label(t), isNotEmpty);
          expect(fragment.description(t), isNotEmpty);
        }
        for (final tone in DialogTone.values) {
          expect(tone.label(t), isNotEmpty);
        }
        for (final subject in DialogSubject.values) {
          expect(subject.label(t), isNotEmpty);
        }
      });
    }
  });
}
