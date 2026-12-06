/// Static table data for Object and Treasure generator.
/// Extracted from object_treasure.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/treasure.i18n.json.
/// This file keeps only the structure that drives the rolls.
///
/// Reference: object-treasure.md tables
library;

import '../i18n/strings.g.dart';

/// Rows in every Object/Treasure column (d6).
const int objectTreasureRowCount = 6;

/// Treasure container row that means "no container".
const int treasureNoContainerRow = 1;

/// Column of the Object/Treasure table.
///
/// Not persisted: a category always rolls the same columns.
enum ObjectColumn {
  quality,
  material,
  type,
  container,
  contents,
  content,
  subject;

  String label(Translations t) {
    final c = t.treasure.columns;
    return switch (this) {
      quality => c.quality,
      material => c.material,
      type => c.type,
      container => c.container,
      contents => c.contents,
      content => c.content,
      subject => c.subject,
    };
  }
}

/// Object/Treasure category (first d6), in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum ObjectCategory {
  trinket([ObjectColumn.quality, ObjectColumn.material, ObjectColumn.type]),
  treasure([ObjectColumn.quality, ObjectColumn.container, ObjectColumn.contents]),
  document([ObjectColumn.type, ObjectColumn.content, ObjectColumn.subject]),
  accessory([ObjectColumn.quality, ObjectColumn.material, ObjectColumn.type]),
  weapon([ObjectColumn.quality, ObjectColumn.material, ObjectColumn.type]),
  armor([ObjectColumn.quality, ObjectColumn.material, ObjectColumn.type]);

  const ObjectCategory(this.columns);

  /// The three property columns rolled after the category die.
  final List<ObjectColumn> columns;

  /// Category die face.
  int get roll => index + 1;

  static ObjectCategory fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final c = t.treasure.categories;
    return switch (this) {
      trinket => c.trinket,
      treasure => c.treasure,
      document => c.document,
      accessory => c.accessory,
      weapon => c.weapon,
      armor => c.armor,
    };
  }

  /// Tables of the three property columns, in [columns] order.
  List<List<String>> tables(Translations t) {
    final x = t.treasure.tables;
    return switch (this) {
      trinket => [x.trinket.qualities, x.trinket.materials, x.trinket.types],
      treasure => [x.treasure.qualities, x.treasure.containers, x.treasure.contents],
      document => [x.document.types, x.document.contents, x.document.subjects],
      accessory => [x.accessory.qualities, x.accessory.materials, x.accessory.types],
      weapon => [x.weapon.qualities, x.weapon.materials, x.weapon.types],
      armor => [x.armor.qualities, x.armor.materials, x.armor.types],
    };
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before categories were stored by name.
  static ObjectCategory? parse({String? name, String? legacyLabel}) {
    if (name != null) {
      for (final value in values) {
        if (value.name == name) return value;
      }
    }
    if (legacyLabel != null) {
      final en = AppLocale.en.translations;
      for (final value in values) {
        if (value.label(en) == legacyLabel) return value;
      }
    }
    return null;
  }
}
