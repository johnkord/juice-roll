/// Static table data for Settlement generator.
/// Extracted from settlement.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/settlement.i18n.json.
/// This file keeps only the table order that drives the rolls.
///
/// Reference: settlement.md tables
library;

import '../i18n/strings.g.dart';

/// Rows in the name prefix and suffix columns (d10).
const int settlementNameRowCount = 10;

/// Finds a value saved by name, or by its English label in sessions saved
/// before values were stored by name.
T? _parse<T extends Enum>(
  List<T> values,
  String Function(T value, Translations t) label, {
  String? name,
  String? legacyLabel,
}) {
  if (name != null) {
    for (final value in values) {
      if (value.name == name) return value;
    }
  }
  if (legacyLabel != null) {
    final en = AppLocale.en.translations;
    for (final value in values) {
      if (label(value, en) == legacyLabel) return value;
    }
  }
  return null;
}

/// Establishments - d10 (d6 for villages, d10 for cities), in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SettlementEstablishment {
  stable,
  tavern,
  inn,
  entertainment,
  generalStore,
  artisan, // roll on the artisan table
  courier,
  temple,
  guildHall,
  magicShop;

  /// Establishment for a d6 or d10 roll.
  static SettlementEstablishment fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final e = t.settlement.establishments;
    return switch (this) {
      stable => e.stable,
      tavern => e.tavern,
      inn => e.inn,
      entertainment => e.entertainment,
      generalStore => e.generalStore,
      artisan => e.artisan,
      courier => e.courier,
      temple => e.temple,
      guildHall => e.guildHall,
      magicShop => e.magicShop,
    };
  }

  String description(Translations t) {
    final d = t.settlement.establishmentDescriptions;
    return switch (this) {
      stable => d.stable,
      tavern => d.tavern,
      inn => d.inn,
      entertainment => d.entertainment,
      generalStore => d.generalStore,
      artisan => d.artisan,
      courier => d.courier,
      temple => d.temple,
      guildHall => d.guildHall,
      magicShop => d.magicShop,
    };
  }

  static SettlementEstablishment? parse({String? name, String? legacyLabel}) =>
      _parse(values, (v, t) => v.label(t),
          name: name, legacyLabel: legacyLabel);
}

/// Artisans - d10, in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SettlementArtisan {
  artist,
  baker,
  tailor,
  tanner,
  archer,
  blacksmith,
  carpenter,
  apothecary,
  jeweler,
  scribe;

  static SettlementArtisan fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final a = t.settlement.artisans;
    return switch (this) {
      artist => a.artist,
      baker => a.baker,
      tailor => a.tailor,
      tanner => a.tanner,
      archer => a.archer,
      blacksmith => a.blacksmith,
      carpenter => a.carpenter,
      apothecary => a.apothecary,
      jeweler => a.jeweler,
      scribe => a.scribe,
    };
  }

  String description(Translations t) {
    final d = t.settlement.artisanDescriptions;
    return switch (this) {
      artist => d.artist,
      baker => d.baker,
      tailor => d.tailor,
      tanner => d.tanner,
      archer => d.archer,
      blacksmith => d.blacksmith,
      carpenter => d.carpenter,
      apothecary => d.apothecary,
      jeweler => d.jeweler,
      scribe => d.scribe,
    };
  }

  static SettlementArtisan? parse({String? name, String? legacyLabel}) =>
      _parse(values, (v, t) => v.label(t),
          name: name, legacyLabel: legacyLabel);
}

/// News/Events - d10, in roll order.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SettlementNews {
  war,
  sickness,
  naturalDisaster,
  crime,
  succession,
  remoteEvent,
  arrival,
  mail,
  sale,
  celebration;

  static SettlementNews fromRoll(int roll) => values[roll - 1];

  String label(Translations t) {
    final n = t.settlement.news;
    return switch (this) {
      war => n.war,
      sickness => n.sickness,
      naturalDisaster => n.naturalDisaster,
      crime => n.crime,
      succession => n.succession,
      remoteEvent => n.remoteEvent,
      arrival => n.arrival,
      mail => n.mail,
      sale => n.sale,
      celebration => n.celebration,
    };
  }

  String description(Translations t) {
    final d = t.settlement.newsDescriptions;
    return switch (this) {
      war => d.war,
      sickness => d.sickness,
      naturalDisaster => d.naturalDisaster,
      crime => d.crime,
      succession => d.succession,
      remoteEvent => d.remoteEvent,
      arrival => d.arrival,
      mail => d.mail,
      sale => d.sale,
      celebration => d.celebration,
    };
  }

  static SettlementNews? parse({String? name, String? legacyLabel}) =>
      _parse(values, (v, t) => v.label(t),
          name: name, legacyLabel: legacyLabel);
}

/// Which settlement table a single detail roll came from.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SettlementDetailKind {
  establishment,
  artisan,
  news;

  String label(Translations t) => switch (this) {
        establishment => t.settlement.detailKinds.establishment,
        artisan => t.settlement.detailKinds.artisan,
        news => t.settlement.detailKinds.news,
      };

  String title(Translations t) => switch (this) {
        establishment => t.settlement.results.detailTitles.establishment,
        artisan => t.settlement.results.detailTitles.artisan,
        news => t.settlement.results.detailTitles.news,
      };

  static SettlementDetailKind? parse({String? name, String? legacyLabel}) =>
      _parse(values, (v, t) => v.label(t),
          name: name, legacyLabel: legacyLabel);
}
