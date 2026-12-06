import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/core/roll_engine.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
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
  Map<String, dynamic> extra = const {},
}) =>
    {
      'className': className,
      'type': 'settlement',
      'description': description,
      'diceResults': dice,
      'total': total,
      'interpretation': interpretation,
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': metadata,
      'imagePath': null,
      ...extra,
    };

Map<String, dynamic> _v1Name() => _v1(
      'SettlementNameResult',
      description: 'Settlement Name',
      dice: [5, 4],
      total: 9,
      interpretation: 'RavenHaven',
      metadata: {
        'prefix': 'Raven',
        'prefixRoll': 5,
        'suffix': 'Haven',
        'suffixRoll': 4,
      },
    );

Map<String, dynamic> _v1Tavern() => _v1(
      'SettlementDetailResult',
      description: 'Settlement Establishment',
      dice: [2],
      total: 2,
      interpretation: 'Tavern',
      metadata: {
        'detailType': 'Establishment',
        'result': 'Tavern',
        'detailDescription':
            'Food, drink, stories, rumors. Great for NPC info and side quests.',
        'dieSize': 6,
      },
    );

Map<String, dynamic> _v1Baker() => _v1(
      'SettlementDetailResult',
      description: 'Settlement Establishment',
      dice: [6, 2],
      total: 8,
      interpretation: 'Baker (Artisan)',
      metadata: {
        'detailType': 'Establishment',
        'result': 'Baker (Artisan)',
        'subResult': 'Baker',
        'detailDescription': 'Delicious meals, breads, rations.',
        'dieSize': 10,
      },
    );

Map<String, dynamic> _v1News() => _v1(
      'SettlementDetailResult',
      description: 'Settlement News',
      dice: [3],
      total: 3,
      interpretation: 'Natural Disaster',
      metadata: {
        'detailType': 'News',
        'result': 'Natural Disaster',
        'detailDescription': 'Fire, earthquake, flood, tornado.',
      },
    );

Map<String, dynamic> _v1Multi() => _v1(
      'MultiEstablishmentResult',
      description: 'Settlement Establishments',
      dice: [2, 5, 2, 6, 2],
      total: 2,
      interpretation: 'Tavern, Baker (Artisan)',
      metadata: {
        'count': 2,
        'establishments': ['Tavern', 'Baker (Artisan)'],
      },
      extra: {
        'countResult': _v1(
          'EstablishmentCountResult',
          description: 'Establishment Count',
          dice: [2, 5],
          total: 2,
          interpretation: '2 establishments',
          metadata: {
            'count': 2,
            'settlementType': 'village',
            'skewUsed': '@- (disadvantage)',
          },
        ),
        'establishments': [_v1Tavern(), _v1Baker()],
      },
    );

RollResult _roundTrip(RollResult result) =>
    RollResultFactory.fromJson(result.toJson());

void main() {
  group('Sessions saved before localization', () {
    test('settlement name keeps its text', () {
      final result =
          RollResultFactory.fromJson(_v1Name()) as SettlementNameResult;

      expect(result.title(en), 'Settlement Name');
      expect(result.summary(en), 'RavenHaven');
      expect(result.prefix(en), 'Raven');
      expect(result.suffix(en), 'Haven');
    });

    test('establishment is read by its label', () {
      final result =
          RollResultFactory.fromJson(_v1Tavern()) as SettlementDetailResult;

      expect(result.kind, SettlementDetailKind.establishment);
      expect(result.establishment, SettlementEstablishment.tavern);
      expect(result.artisan, isNull);
      expect(result.title(en), 'Settlement Establishment');
      expect(result.resultText(en), 'Tavern');
      expect(result.detailDescription(en),
          'Food, drink, stories, rumors. Great for NPC info and side quests.');
      expect(result.dieSize, 6);
    });

    test('artisan establishment keeps its artisan', () {
      final result =
          RollResultFactory.fromJson(_v1Baker()) as SettlementDetailResult;

      expect(result.establishment, SettlementEstablishment.artisan);
      expect(result.artisan, SettlementArtisan.baker);
      expect(result.resultText(en), 'Baker (Artisan)');
      expect(result.detailDescription(en), 'Delicious meals, breads, rations.');
    });

    test('artisan roll is read by its label', () {
      final result = RollResultFactory.fromJson(_v1(
        'SettlementDetailResult',
        description: 'Settlement Artisan',
        dice: [8],
        total: 8,
        interpretation: 'Apothecary',
        metadata: {
          'detailType': 'Artisan',
          'result': 'Apothecary',
          'detailDescription': 'Medicine, herbs, pharmacy. Knowledge of flora.',
        },
      )) as SettlementDetailResult;

      expect(result.kind, SettlementDetailKind.artisan);
      expect(result.artisan, SettlementArtisan.apothecary);
      expect(result.title(en), 'Settlement Artisan');
    });

    test('news is read by its label', () {
      final result =
          RollResultFactory.fromJson(_v1News()) as SettlementDetailResult;

      expect(result.kind, SettlementDetailKind.news);
      expect(result.news, SettlementNews.naturalDisaster);
      expect(result.title(en), 'Settlement News');
      expect(result.summary(en), 'Natural Disaster');
    });

    test('establishment count keeps its text', () {
      final result = RollResultFactory.fromJson(_v1Multi()['countResult']
          as Map<String, dynamic>) as EstablishmentCountResult;

      expect(result.title(en), 'Establishment Count');
      expect(result.summary(en), '2 establishments');
      expect(result.skewUsed(en), '@- (disadvantage)');
    });

    test('multiple establishments keep their text', () {
      final result =
          RollResultFactory.fromJson(_v1Multi()) as MultiEstablishmentResult;

      expect(result.title(en), 'Settlement Establishments');
      expect(result.summary(en), 'Tavern, Baker (Artisan)');
    });

    test('full settlement keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'FullSettlementResult',
        description: 'Settlement',
        dice: [5, 4, 2, 3],
        total: 14,
        interpretation: 'RavenHaven - Tavern - Natural Disaster',
        metadata: {
          'name': 'RavenHaven',
          'establishment': 'Tavern',
          'news': 'Natural Disaster',
        },
        extra: {
          'name': _v1Name(),
          'establishment': _v1Tavern(),
          'news': _v1News(),
        },
      )) as FullSettlementResult;

      expect(result.title(en), 'Settlement');
      expect(result.summary(en), 'RavenHaven - Tavern - Natural Disaster');
    });

    test('complete settlement keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'CompleteSettlementResult',
        description: 'Village',
        dice: [5, 4, 2, 5, 2, 6, 2, 3],
        total: 14,
        interpretation: 'Village of RavenHaven\n'
            'Establishments: Tavern, Baker (Artisan)\n'
            'News: Natural Disaster',
        metadata: {
          'settlementType': 'village',
          'name': 'RavenHaven',
          'establishments': ['Tavern', 'Baker (Artisan)'],
          'news': 'Natural Disaster',
        },
        extra: {
          'settlementType': 'village',
          'name': _v1Name(),
          'establishments': _v1Multi(),
          'news': _v1News(),
        },
      )) as CompleteSettlementResult;

      expect(result.title(en), 'Village');
      expect(
          result.summary(en),
          'Village of RavenHaven\n'
          'Establishments: Tavern, Baker (Artisan)\n'
          'News: Natural Disaster');
    });

    test('establishment name keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'EstablishmentNameResult',
        description: 'Establishment Name',
        dice: [1, 4],
        total: 5,
        interpretation: '🔴 The Crimson Hourglass',
        metadata: {
          'color': 'Crimson Red',
          'colorRoll': 1,
          'shortColor': 'Crimson',
          'colorEmoji': '🔴',
          'object': 'Hourglass',
          'objectRoll': 4,
          'name': 'The Crimson Hourglass',
        },
      )) as EstablishmentNameResult;

      expect(result.title(en), 'Establishment Name');
      expect(result.establishmentName(en), 'The Crimson Hourglass');
      expect(result.summary(en), '🔴 The Crimson Hourglass');
    });

    test('settlement properties keep their text', () {
      final result = RollResultFactory.fromJson(_v1(
        'SettlementPropertiesResult',
        description: 'Settlement Properties',
        dice: [7, 5, 10, 1],
        total: 17,
        interpretation: 'Style (Major) + Weight (Minimal)',
        metadata: {
          'property1': 'Style',
          'property1Roll': 7,
          'intensity1': 5,
          'property2': 'Weight',
          'property2Roll': 10,
          'intensity2': 1,
        },
      )) as SettlementPropertiesResult;

      expect(result.title(en), 'Settlement Properties');
      expect(result.summary(en), 'Style (Major) + Weight (Minimal)');
    });

    test('simple NPC saved without its children keeps its text', () {
      final result = RollResultFactory.fromJson(_v1(
        'SimpleNpcResult',
        description: 'Simple NPC',
        dice: [1, 2, 3, 4, 5, 6],
        total: 21,
        interpretation: 'Kalo: Curious, Shelter, Wealth',
        metadata: {
          'name': 'Kalo',
          'personality': 'Curious',
          'need': 'Shelter',
          'motive': 'Wealth',
        },
      )) as SimpleNpcResult;

      expect(result.title(en), 'Simple NPC');
      expect(result.summary(en), 'Kalo: Curious, Shelter, Wealth');
      final restored = _roundTrip(result) as SimpleNpcResult;
      expect(restored.diceResults, [1, 2, 3, 4, 5, 6]);
      expect(restored.total, 21);
      expect(restored.name.nameText(AppLocale.ru.translations), 'Kalo');
    });

    test('legacy settlement NPC preserves the actual name dice and total', () {
      final result = RollResultFactory.fromJson(_v1(
        'SimpleNpcResult',
        description: 'Simple NPC',
        dice: [8, 5, 14, 7, 6, 3],
        total: 43,
        interpretation: 'Libarelle: Critical, Friendship, Experience',
        metadata: {
          'name': 'Libarelle', 'personality': 'Critical',
          'need': 'Friendship', 'motive': 'Experience',
        },
      )) as SimpleNpcResult;
      for (final npc in [result, _roundTrip(result) as SimpleNpcResult]) {
        expect(npc.name.rolls, [8, 5, 14]);
        expect(npc.diceResults, [8, 5, 14, 7, 6, 3]);
        expect(npc.total, 43);
        expect(npc.summary(en), 'Libarelle: Critical, Friendship, Experience');
        expect(npc.name.nameText(AppLocale.ru.translations), isNot('Libarelle'));
      }
    });

    test('an unmappable NPC profile keeps the saved prompt instead of guessing', () {
      const prompt = 'Kalo: Watchful, Shelter, Wealth';
      final saved = _v1('SimpleNpcResult',
          description: 'Simple NPC',
          dice: [1, 2, 3, 4, 5, 6],
          total: 21,
          interpretation: prompt,
          metadata: {
            'name': 'Kalo', 'personality': 'Watchful',
            'need': 'Shelter', 'motive': 'Wealth',
          });
      final restored = _roundTrip(RollResultFactory.fromJson(saved));
      expect(restored.summary(AppLocale.ru.translations), prompt);
      expect(restored.diceResults, saved['diceResults']);
      expect(restored.total, 21);
    });
  });

  group('Saved results', () {
    test('establishment name stores its color and object rows', () {
      final original =
          Settlement(RollEngine(SeededRandom(3))).generateEstablishmentName();
      final json = original.toJson();
      final meta = json['metadata'] as Map;
      final restored = _roundTrip(original) as EstablishmentNameResult;

      expect(restored.colorRow, original.colorRow);
      expect(restored.objectWord.row, original.objectWord.row);
      expect(restored.summary(en), original.summary(en));
      expect(meta['colorRow'], original.colorRow);
      expect(meta['objectRow'], original.objectWord.row);
      expect(meta['shortColor'], original.shortColorText(en));
      expect(meta['name'], original.establishmentName(en));
    });

    test('rolled results render the same English as before', () {
      for (var seed = 0; seed < 30; seed++) {
        final settlement = Settlement(RollEngine(SeededRandom(seed)));
        final village = settlement.generateVillage();
        final estList =
            village.establishments.establishments.map((e) => e.resultText(en));

        expect(
            village.summary(en),
            'Village of ${village.name.settlementName(en)}\n'
            'Establishments: ${estList.join(', ')}\n'
            'News: ${village.news.resultText(en)}');
        expect(village.interpretation, village.summary(en));
        expect(village.description, village.title(en));
      }
    });

    test('artisan establishment survives a save', () {
      SettlementDetailResult? artisan;
      for (var seed = 0; artisan == null; seed++) {
        final roll = Settlement(RollEngine(SeededRandom(seed)))
            .rollEstablishment();
        if (roll.establishment == SettlementEstablishment.artisan) {
          artisan = roll;
        }
      }

      final restored = _roundTrip(artisan) as SettlementDetailResult;

      expect(restored.establishment, SettlementEstablishment.artisan);
      expect(restored.artisan, artisan.artisan);
      expect(restored.resultText(en), endsWith(' (Artisan)'));
    });

    test('simple NPC keeps its embedded name and profile', () {
      final npc =
          Settlement(RollEngine(SeededRandom(7))).generateSimpleNpc();

      final restored = _roundTrip(npc) as SimpleNpcResult;

      expect(restored.diceResults, npc.diceResults);
      expect(restored.name.syllables, npc.name.syllables);
      expect(restored.summary(en), npc.summary(en));
    });

    test('older app versions still find English text in metadata', () {
      final json = SettlementDetailResult(
        kind: SettlementDetailKind.establishment,
        roll: 6,
        subRoll: 2,
        dieSize: 10,
        establishment: SettlementEstablishment.artisan,
        artisan: SettlementArtisan.baker,
      ).toJson();
      final meta = json['metadata'] as Map;

      expect(json['description'], 'Settlement Establishment');
      expect(json['interpretation'], 'Baker (Artisan)');
      expect(meta['detailType'], 'Establishment');
      expect(meta['result'], 'Baker (Artisan)');
      expect(meta['subResult'], 'Baker');
      expect(meta['detailDescription'], 'Delicious meals, breads, rations.');
    });
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('settlement type names are frozen', () {
      expect(SettlementType.values.map((e) => e.name), ['village', 'city']);
    });

    test('establishment names are frozen', () {
      expect(SettlementEstablishment.values.map((e) => e.name), [
        'stable',
        'tavern',
        'inn',
        'entertainment',
        'generalStore',
        'artisan',
        'courier',
        'temple',
        'guildHall',
        'magicShop',
      ]);
    });

    test('artisan names are frozen', () {
      expect(SettlementArtisan.values.map((e) => e.name), [
        'artist',
        'baker',
        'tailor',
        'tanner',
        'archer',
        'blacksmith',
        'carpenter',
        'apothecary',
        'jeweler',
        'scribe',
      ]);
    });

    test('news names are frozen', () {
      expect(SettlementNews.values.map((e) => e.name), [
        'war',
        'sickness',
        'naturalDisaster',
        'crime',
        'succession',
        'remoteEvent',
        'arrival',
        'mail',
        'sale',
        'celebration',
      ]);
    });

    test('detail kind names are frozen', () {
      expect(SettlementDetailKind.values.map((e) => e.name),
          ['establishment', 'artisan', 'news']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      final t = locale.translations;
      final tables = {
        'namePrefixes': (t.settlement.namePrefixes, en.settlement.namePrefixes),
        'nameSuffixes': (t.settlement.nameSuffixes, en.settlement.nameSuffixes),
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

      test('${locale.languageTag}: every table row has text', () {
        for (final value in SettlementEstablishment.values) {
          expect(value.label(t), isNotEmpty);
          expect(value.description(t), isNotEmpty);
        }
        for (final value in SettlementArtisan.values) {
          expect(value.label(t), isNotEmpty);
          expect(value.description(t), isNotEmpty);
        }
        for (final value in SettlementNews.values) {
          expect(value.label(t), isNotEmpty);
          expect(value.description(t), isNotEmpty);
        }
      });
    }
  });
}
