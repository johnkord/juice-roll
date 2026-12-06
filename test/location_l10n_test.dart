import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/models/roll_result_factory.dart';
import 'package:juice_roll/presets/location.dart';

final en = AppLocale.en.translations;

void main() {
  group('English text', () {
    test('direction and distance', () {
      final result = Location.fromValue(16); // row 1, column 5

      expect(result.title(en), 'Location Grid');
      expect(result.summary(en), 'North-East, Far');
      expect(result.zoomDescription(en), 'Grid position [1,5]');
    });

    test('close cell', () {
      expect(Location.fromValue(44).summary(en), 'West, Close');
    });

    test('center cell', () {
      expect(Location.fromValue(48).summary(en), 'Here (Center)');
    });
  });

  test('session saved before localization keeps its text', () {
    final result = RollResultFactory.fromJson({
      'className': 'LocationResult',
      'type': 'location',
      'description': 'Location Grid',
      'diceResults': [87],
      'total': 86,
      'interpretation': 'South, Far',
      'timestamp': '2025-01-01T12:00:00.000',
      'metadata': {
        'roll': 86,
        'row': 5,
        'column': 2,
        'direction': 'southWest',
        'distance': 'far',
        'compassMethod': 'South-West, Far',
        'zoomMethod': 'Grid position [5,2]',
      },
      'imagePath': null,
    }) as LocationResult;

    expect(result.title(en), 'Location Grid');
    expect(result.summary(en), 'South-West, Far');
  });

  test('older app versions still find English text in metadata', () {
    final json = Location.fromValue(16).toJson();
    final meta = json['metadata'] as Map;

    expect(json['description'], 'Location Grid');
    expect(json['interpretation'], 'North-East, Far');
    expect(meta['compassMethod'], 'North-East, Far');
    expect(meta['zoomMethod'], 'Grid position [1,5]');
  });

  group('Stored identifiers', () {
    // Sessions store these names. Renaming one breaks saved sessions.
    test('direction names are frozen', () {
      expect(CompassDirection.values.map((e) => e.name), [
        'north',
        'northEast',
        'east',
        'southEast',
        'south',
        'southWest',
        'west',
        'northWest',
        'center',
      ]);
    });

    test('distance names are frozen', () {
      expect(LocationDistance.values.map((e) => e.name),
          ['center', 'close', 'far']);
    });
  });

  group('Translations', () {
    for (final locale in AppLocale.values) {
      test('${locale.languageTag}: every direction and distance has a label',
          () {
        for (final direction in CompassDirection.values) {
          expect(direction.label(locale.translations), isNotEmpty);
        }
        for (final distance in LocationDistance.values) {
          expect(distance.label(locale.translations), isNotEmpty);
        }
      });
    }
  });
}
