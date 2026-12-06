import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/name_generator.dart';
import 'test_utils.dart';

final en = AppLocale.en.translations;

Map<String, dynamic> _v1({
  required String description,
  required List<int> dice,
  required List<String> syllables,
  required String name,
  required String style,
  required String method,
  String? pattern,
}) =>
    {
      'className': 'NameResult',
      'type': 'nameGenerator',
      'description': description,
      'diceResults': dice,
      'total': dice.reduce((a, b) => a + b),
      'interpretation': name,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': {
        'syllables': syllables,
        'name': name,
        'style': style,
        'method': method,
        if (pattern != null) 'pattern': pattern,
      },
      'imagePath': null,
    };

NameResult _load(Map<String, dynamic> json) =>
    RollResultFactory.fromJson(json) as NameResult;

void main() {
  group('Sessions saved before localization', () {
    test('simple name recovers its rows', () {
      final result = _load(_v1(
        description: 'Name Generator (Simple (3d20))',
        dice: [7, 8, 14],
        syllables: ['ka', 'lim', 'elle'],
        name: 'Kalimelle',
        style: 'neutral',
        method: 'simple',
      ));

      expect(result.parts, [
        (column: 1, row: 7),
        (column: 2, row: 8),
        (column: 3, row: 14),
      ]);
      expect(result.title(en), 'Name Generator (Simple (3d20))');
      expect(result.nameText(en), 'Kalimelle');
      expect(result.syllableTexts(en), ['ka', 'lim', 'elle']);
    });

    test('column 1 name uses consonant forms after the first syllable', () {
      final result = _load(_v1(
        description: 'Name Generator (Column 1 Only)',
        dice: [6, 1, 3],
        syllables: ['de', 'fa', 'vi'],
        name: 'Defavi',
        style: 'neutral',
        method: 'column1',
      ));

      expect(result.parts, isNotNull);
      expect(result.nameText(en), 'Defavi');
      expect(result.syllableTexts(en), ['de', 'fa', 'vi']);
    });

    test('pattern name recovers its rows and suffix', () {
      final result = _load(_v1(
        description: 'Name Generator (Feminine (@+), Pattern: 12o)',
        dice: [1, 2, 3],
        syllables: ['e', 'del'],
        name: 'Edelo',
        style: 'feminine',
        method: 'pattern',
        pattern: '12o',
      ));

      expect(result.parts, [(column: 1, row: 2), (column: 2, row: 3)]);
      expect(result.title(en), 'Name Generator (Feminine (@+), Pattern: 12o)');
      expect(result.nameText(en), 'Edelo');
      expect(result.suffixText(en), 'o');
    });

    test('a name whose dice do not rebuild it stays as text', () {
      final result = _load(_v1(
        description: 'Name Generator (Simple (3d20))',
        dice: [1],
        syllables: ['Demor'],
        name: 'Demor',
        style: 'neutral',
        method: 'simple',
      ));

      expect(result.parts, isNull);
      expect(result.nameText(en), 'Demor');
      expect(result.syllableTexts(en), ['Demor']);
    });
  });

  group('Saved results', () {
    test('round trip keeps the rows', () {
      final generator = NameGenerator(RollEngine(SeededRandom(21)));
      final results = [
        generator.generate(),
        generator.generateColumn1Only(),
        generator.generatePatternNeutral(),
        generator.generateMasculine(),
        generator.generateFeminine(),
      ];
      for (final original in results) {
        final restored = _load(original.toJson());

        expect(restored.parts, original.parts);
        expect(restored.nameText(en), original.nameText(en));
        expect(restored.title(en), original.title(en));
      }
    });

    test('older app versions still find English text in metadata', () {
      final result = NameGenerator(RollEngine(SeededRandom(2))).generate();
      final json = result.toJson();
      final meta = json['metadata'] as Map;

      expect(json['interpretation'], result.name);
      expect(meta['name'], result.name);
      expect(meta['syllables'], result.syllables);
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('style names are frozen', () {
      expect(NameStyle.values.map((e) => e.name),
          ['neutral', 'masculine', 'feminine']);
    });

    test('method names are frozen', () {
      expect(NameMethod.values.map((e) => e.name),
          ['simple', 'column1', 'pattern']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final s = locale.translations.names.syllables;
      final english = en.names.syllables;

      test('${locale.languageTag}: syllable columns have one row per die face', () {
        expect(s.column1.length, english.column1.length);
        expect(s.column1Alt.length, english.column1Alt.length);
        expect(s.column2.length, english.column2.length);
        expect(s.column3.length, english.column3.length);
        expect(english.column1.length, 20);
        expect(english.column1Alt.length, 5);
      });

      test('${locale.languageTag}: every style and method has a label', () {
        for (final style in NameStyle.values) {
          expect(style.label(locale.translations), isNotEmpty);
        }
        for (final method in NameMethod.values) {
          expect(method.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
