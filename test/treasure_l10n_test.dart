import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/object_treasure.dart';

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

Map<String, dynamic> _v1Object(
  String category,
  List<int> rolls,
  List<String> texts,
  String interpretation, {
  List<String> columnLabels = const ['Quality', 'Material', 'Type'],
  bool withRolls = true,
}) =>
    _v1(
      'ObjectTreasureResult',
      type: 'objectTreasure',
      description: category,
      dice: rolls,
      total: rolls.reduce((a, b) => a + b),
      interpretation: interpretation,
      metadata: {
        'category': category,
        'quality': texts[0],
        'material': texts[1],
        'itemType': texts[2],
        'columnLabels': columnLabels,
        if (withRolls) 'rolls': rolls,
      },
    );

Map<String, dynamic> _v1Property(int propertyRoll, String property, int intensity) =>
    _v1(
      'PropertyResult',
      type: 'details',
      description: 'Property',
      dice: [propertyRoll, intensity],
      total: propertyRoll + intensity,
      interpretation: '$property (Major)',
      metadata: {
        'property': property,
        'propertyRoll': propertyRoll,
        'intensity': intensity,
      },
    );

RollResult _roundTrip(RollResult result) =>
    RollResultFactory.fromJson(result.toJson());

void main() {
  group('Sessions saved before localization', () {
    test('treasure with a container keeps its text', () {
      final result = RollResultFactory.fromJson(_v1Object(
        'Treasure',
        [2, 5, 4, 2],
        ['New', 'Satchel', 'Art'],
        'New Satchel full of Art',
        columnLabels: ['Quality', 'Container', 'Contents'],
      )) as ObjectTreasureResult;

      expect(result.category, ObjectCategory.treasure);
      expect(result.title(en), 'Treasure');
      expect(result.summary(en), 'New Satchel full of Art');
      expect(result.columnLabels(en), ['Quality', 'Container', 'Contents']);
    });

    test('treasure without a container keeps its text', () {
      final result = RollResultFactory.fromJson(_v1Object(
        'Treasure',
        [2, 1, 1, 5],
        ['Dusty', 'None', 'Gold Coins'],
        'Dusty Gold Coins',
        columnLabels: ['Quality', 'Container', 'Contents'],
      )) as ObjectTreasureResult;

      expect(result.summary(en), 'Dusty Gold Coins');
    });

    test('document keeps its text', () {
      final result = RollResultFactory.fromJson(_v1Object(
        'Document',
        [3, 4, 5, 5],
        ['Scroll', 'Arcane', 'History'],
        'Scroll Arcane History',
        columnLabels: ['Type', 'Content', 'Subject'],
      )) as ObjectTreasureResult;

      expect(result.category, ObjectCategory.document);
      expect(result.summary(en), 'Scroll Arcane History');
      expect(result.columnLabels(en), ['Type', 'Content', 'Subject']);
    });

    test('rows come from the text when rolls are missing', () {
      final json = _v1Object(
        'Weapon',
        [5, 5, 3, 5],
        ['Martial', 'Steel', 'Bow'],
        'Martial Steel Bow',
        withRolls: false,
      );
      json['diceResults'] = [5];

      final result = RollResultFactory.fromJson(json) as ObjectTreasureResult;

      expect(result.category, ObjectCategory.weapon);
      expect(result.rows, [5, 3, 5]);
      expect(result.summary(en), 'Martial Steel Bow');
    });

    test('unrecoverable rows keep the saved text as-is', () {
      final json = _v1Object(
        'Weapon',
        [5],
        ['Rusty', 'Tin', 'Spoon'],
        'Rusty Tin Spoon',
      );

      final result = RollResultFactory.fromJson(json);

      expect(result, isNot(isA<ObjectTreasureResult>()));
      expect(result.title(en), 'Weapon');
      expect(result.summary(en), 'Rusty Tin Spoon');
    });

    test('item creation keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'ItemCreationResult',
        type: 'objectTreasure',
        description: 'Item Creation',
        dice: [4, 3, 4, 5, 9, 5, 5, 5],
        total: 40,
        interpretation: 'Accessory: Simple Silver Necklace\n'
            '• Value (Major)\n'
            '• Power (Major)',
        metadata: {
          'baseItem': _v1Object(
            'Accessory',
            [4, 3, 4, 5],
            ['Simple', 'Silver', 'Necklace'],
            'Simple Silver Necklace',
          ),
          'property1': _v1Property(9, 'Value', 5),
          'property2': _v1Property(5, 'Power', 5),
        },
      )) as ItemCreationResult;

      expect(result.baseItem.category, ObjectCategory.accessory);
      expect(result.title(en), 'Item Creation');
      expect(
        result.summary(en),
        'Accessory: Simple Silver Necklace\n• Value (Major)\n• Power (Major)',
      );
    });
  });

  group('Saved results', () {
    test('new results render the same English as before', () {
      final result = ObjectTreasure().generateFromRolls(2, 5, 4, 2);

      expect(result.title(en), 'Treasure');
      expect(result.summary(en), 'New Satchel full of Art');
      expect(
        result.rollDetails(en),
        'Category: Treasure (2)\n'
        'Quality: New (5)\n'
        'Container: Satchel (4)\n'
        'Contents: Art (2)',
      );
    });

    test('older app versions still find English text in metadata', () {
      final json = ObjectTreasure().generateFromRolls(4, 3, 4, 5).toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], 'Accessory');
      expect(json['interpretation'], 'Simple Silver Necklace');
      expect(meta['categoryId'], 'accessory');
      expect(meta['category'], 'Accessory');
      expect(meta['quality'], 'Simple');
      expect(meta['material'], 'Silver');
      expect(meta['itemType'], 'Necklace');
      expect(meta['columnLabels'], ['Quality', 'Material', 'Type']);
      expect(meta['rolls'], [4, 3, 4, 5]);
    });

    test('item creation survives a save', () {
      final original = ObjectTreasure().generateFullItem(includeColor: true);
      final restored = _roundTrip(original) as ItemCreationResult;

      expect(restored.baseItem.category, original.baseItem.category);
      expect(restored.baseItem.rolls, original.baseItem.rolls);
      expect(restored.summary(en), original.summary(en));
      expect(restored.summary(en), original.interpretation);
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('category names are frozen', () {
      expect(ObjectCategory.values.map((e) => e.name), [
        'trinket',
        'treasure',
        'document',
        'accessory',
        'weapon',
        'armor',
      ]);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;

      for (final category in ObjectCategory.values) {
        final tables = category.tables(t);
        final english = category.tables(en);

        test('${locale.languageTag}: ${category.name} has one row per die face',
            () {
          for (var i = 0; i < tables.length; i++) {
            expect(tables[i].length, english[i].length);
            expect(tables[i].length, 6);
          }
        });

        test('${locale.languageTag}: ${category.name} keeps equal rows equal',
            () {
          for (var c = 0; c < tables.length; c++) {
            for (var i = 0; i < english[c].length; i++) {
              for (var j = i + 1; j < english[c].length; j++) {
                if (english[c][i] == english[c][j]) {
                  expect(tables[c][i], tables[c][j],
                      reason: 'column ${c + 1}, rows ${i + 1}, ${j + 1}');
                }
              }
            }
          }
        });
      }

      test('${locale.languageTag}: every category and column has a label', () {
        for (final category in ObjectCategory.values) {
          expect(category.label(t), isNotEmpty);
        }
        for (final column in ObjectColumn.values) {
          expect(column.label(t), isNotEmpty);
        }
      });
    }
  });
}
