import '../../data/settlement_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'details_result.dart';
import 'json_utils.dart';
import 'npc_action_result.dart';
import 'name_result.dart';
import 'random_event_result.dart';

Translations get _en => AppLocale.en.translations;

/// Settlement type (village vs city).
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SettlementType {
  village,
  city;

  String label(Translations t) => switch (this) {
        village => t.settlement.settlementTypes.village,
        city => t.settlement.settlementTypes.city,
      };

  /// How the establishment count is rolled for this type.
  String countSkew(Translations t) => switch (this) {
        village => t.settlement.countSkews.village,
        city => t.settlement.countSkews.city,
      };
}

String _settlementName(Translations t, int prefixRow, int suffixRow) =>
    t.settlement.name(
      prefix: t.settlement.namePrefixes[prefixRow - 1],
      suffix: t.settlement.nameSuffixes[suffixRow - 1],
    );

/// Result of rolling a settlement name.
class SettlementNameResult extends RollResult {
  /// Prefix row (1-10), equal to the d10 roll.
  final int prefixRoll;

  /// Suffix row (1-10), equal to the d10 roll.
  final int suffixRoll;

  SettlementNameResult({
    required this.prefixRoll,
    required this.suffixRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.nameTitle,
          diceResults: [prefixRoll, suffixRoll],
          total: prefixRoll + suffixRoll,
          interpretation: _settlementName(_en, prefixRoll, suffixRoll),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'prefix': _en.settlement.namePrefixes[prefixRoll - 1],
            'prefixRoll': prefixRoll,
            'suffix': _en.settlement.nameSuffixes[suffixRoll - 1],
            'suffixRoll': suffixRoll,
          },
        );

  @override
  String get className => 'SettlementNameResult';

  @override
  String title(Translations t) => t.settlement.results.nameTitle;

  @override
  String summary(Translations t) => settlementName(t);

  factory SettlementNameResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final en = _en.settlement;
    return SettlementNameResult(
      prefixRoll: meta['prefixRoll'] as int? ??
          legacyRow(en.namePrefixes, meta['prefix']) ??
          diceResults[0],
      suffixRoll: meta['suffixRoll'] as int? ??
          legacyRow(en.nameSuffixes, meta['suffix']) ??
          diceResults[1],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  String prefix(Translations t) => t.settlement.namePrefixes[prefixRoll - 1];
  String suffix(Translations t) => t.settlement.nameSuffixes[suffixRoll - 1];

  String settlementName(Translations t) =>
      _settlementName(t, prefixRoll, suffixRoll);

  @override
  String toString() => 'Settlement: ${settlementName(_en)}';
}

String _detailText(
  Translations t,
  SettlementDetailKind kind,
  SettlementEstablishment? establishment,
  SettlementArtisan? artisan,
  SettlementNews? news,
) {
  switch (kind) {
    case SettlementDetailKind.establishment:
      final label = establishment!.label(t);
      if (artisan == null) return label;
      return t.settlement.artisanEstablishment(
        artisan: artisan.label(t),
        establishment: label,
      );
    case SettlementDetailKind.artisan:
      return artisan!.label(t);
    case SettlementDetailKind.news:
      return news!.label(t);
  }
}

String _detailDescription(
  Translations t,
  SettlementDetailKind kind,
  SettlementEstablishment? establishment,
  SettlementArtisan? artisan,
  SettlementNews? news,
) {
  if (artisan != null) return artisan.description(t);
  return switch (kind) {
    SettlementDetailKind.news => news!.description(t),
    _ => establishment!.description(t),
  };
}

/// Result of rolling a settlement detail.
class SettlementDetailResult extends RollResult {
  final SettlementDetailKind kind;
  final int roll;
  final int? subRoll;
  final int? dieSize;

  /// Set when [kind] is [SettlementDetailKind.establishment].
  final SettlementEstablishment? establishment;

  /// Set when [kind] is [SettlementDetailKind.artisan], or for an Artisan
  /// establishment.
  final SettlementArtisan? artisan;

  /// Set when [kind] is [SettlementDetailKind.news].
  final SettlementNews? news;

  SettlementDetailResult({
    required this.kind,
    required this.roll,
    this.subRoll,
    this.dieSize,
    this.establishment,
    this.artisan,
    this.news,
    DateTime? timestamp,
  })  : assert(kind != SettlementDetailKind.establishment || establishment != null),
        assert(kind != SettlementDetailKind.artisan || artisan != null),
        assert(kind != SettlementDetailKind.news || news != null),
        super(
          type: RollType.settlement,
          description: kind.title(_en),
          diceResults: subRoll != null ? [roll, subRoll] : [roll],
          total: roll + (subRoll ?? 0),
          interpretation: _detailText(_en, kind, establishment, artisan, news),
          timestamp: timestamp,
          metadata: {
            'kind': kind.name,
            if (establishment != null) 'establishmentId': establishment.name,
            if (artisan != null) 'artisanId': artisan.name,
            if (news != null) 'newsId': news.name,
            // English text is kept for older app versions reading this data.
            'detailType': kind.label(_en),
            'result': _detailText(_en, kind, establishment, artisan, news),
            if (kind == SettlementDetailKind.establishment && artisan != null)
              'subResult': artisan.label(_en),
            'detailDescription':
                _detailDescription(_en, kind, establishment, artisan, news),
            if (dieSize != null) 'dieSize': dieSize,
          },
        );

  @override
  String get className => 'SettlementDetailResult';

  @override
  String title(Translations t) => kind.title(t);

  @override
  String summary(Translations t) => resultText(t);

  /// The rolled row, e.g. "Tavern" or "Baker (Artisan)".
  String resultText(Translations t) =>
      _detailText(t, kind, establishment, artisan, news);

  String detailDescription(Translations t) =>
      _detailDescription(t, kind, establishment, artisan, news);

  factory SettlementDetailResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final roll = diceResults[0];
    final subRoll = diceResults.length > 1 ? diceResults[1] : null;
    final row = roll.clamp(1, 10);
    final kind = SettlementDetailKind.parse(
          name: meta['kind'] as String?,
          legacyLabel: meta['detailType'] as String?,
        ) ??
        SettlementDetailKind.establishment;

    SettlementEstablishment? establishment;
    SettlementArtisan? artisan;
    SettlementNews? news;
    switch (kind) {
      case SettlementDetailKind.establishment:
        establishment = SettlementEstablishment.parse(
              name: meta['establishmentId'] as String?,
              legacyLabel: meta['result'] as String?,
            ) ??
            SettlementEstablishment.fromRoll(row);
        if (establishment == SettlementEstablishment.artisan) {
          artisan = SettlementArtisan.parse(
                name: meta['artisanId'] as String?,
                legacyLabel: meta['subResult'] as String?,
              ) ??
              (subRoll == null
                  ? null
                  : SettlementArtisan.fromRoll(subRoll.clamp(1, 10)));
        }
      case SettlementDetailKind.artisan:
        artisan = SettlementArtisan.parse(
              name: meta['artisanId'] as String?,
              legacyLabel: meta['result'] as String?,
            ) ??
            SettlementArtisan.fromRoll(row);
      case SettlementDetailKind.news:
        news = SettlementNews.parse(
              name: meta['newsId'] as String?,
              legacyLabel: meta['result'] as String?,
            ) ??
            SettlementNews.fromRoll(row);
    }

    return SettlementDetailResult(
      kind: kind,
      roll: roll,
      subRoll: subRoll,
      dieSize: meta['dieSize'] as int?,
      establishment: establishment,
      artisan: artisan,
      news: news,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => '${kind.name}: ${resultText(_en)}';
}

/// Result of rolling establishment count.
class EstablishmentCountResult extends RollResult {
  final int count;
  final List<int> dice;
  final SettlementType settlementType;

  EstablishmentCountResult({
    required this.count,
    required this.dice,
    required this.settlementType,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.countTitle,
          diceResults: dice,
          total: count,
          interpretation: _en.settlement.results.count(n: count),
          timestamp: timestamp,
          metadata: {
            'count': count,
            'settlementType': settlementType.name,
            // English text is kept for older app versions reading this data.
            'skewUsed': settlementType.countSkew(_en),
          },
        );

  @override
  String get className => 'EstablishmentCountResult';

  @override
  String title(Translations t) => t.settlement.results.countTitle;

  @override
  String summary(Translations t) => t.settlement.results.count(n: count);

  String skewUsed(Translations t) => settlementType.countSkew(t);

  factory EstablishmentCountResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return EstablishmentCountResult(
      count: meta['count'] as int,
      dice: diceResults,
      settlementType: SettlementType.values.firstWhere(
        (t) => t.name == meta['settlementType'],
        orElse: () => SettlementType.village,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Establishments: $count (${skewUsed(_en)})';
}

/// Result of generating multiple establishments.
class MultiEstablishmentResult extends RollResult {
  final EstablishmentCountResult countResult;
  final List<SettlementDetailResult> establishments;

  MultiEstablishmentResult({
    required this.countResult,
    required this.establishments,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.establishmentsTitle,
          diceResults: [
            ...countResult.diceResults,
            ...establishments.expand((e) => e.diceResults),
          ],
          total: establishments.length,
          interpretation: _list(_en, establishments),
          timestamp: timestamp,
          metadata: {
            'count': countResult.count,
            // English text is kept for older app versions reading this data.
            'establishments':
                establishments.map((e) => e.resultText(_en)).toList(),
          },
        );

  static String _list(
          Translations t, List<SettlementDetailResult> establishments) =>
      establishments
          .map((e) => e.resultText(t))
          .join(t.settlement.results.listSeparator);

  @override
  String get className => 'MultiEstablishmentResult';

  @override
  String title(Translations t) => t.settlement.results.establishmentsTitle;

  @override
  String summary(Translations t) => listText(t);

  /// Establishments in one line.
  String listText(Translations t) => _list(t, establishments);

  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'countResult': countResult.toJson(),
    'establishments': establishments.map((e) => e.toJson()).toList(),
  };

  factory MultiEstablishmentResult.fromJson(Map<String, dynamic> json) {
    return MultiEstablishmentResult(
      countResult: EstablishmentCountResult.fromJson(
        json['countResult'] as Map<String, dynamic>,
      ),
      establishments: (json['establishments'] as List)
          .map((e) => SettlementDetailResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Establishments (${countResult.count}): ${listText(_en)}';
}

/// Result of generating a full settlement.
class FullSettlementResult extends RollResult {
  final SettlementNameResult name;
  final SettlementDetailResult establishment;
  final SettlementDetailResult news;

  FullSettlementResult({
    required this.name,
    required this.establishment,
    required this.news,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.fullTitle,
          diceResults: [
            ...name.diceResults,
            ...establishment.diceResults,
            ...news.diceResults,
          ],
          total: name.total + establishment.total + news.total,
          interpretation: _summary(_en, name, establishment, news),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'name': name.settlementName(_en),
            'establishment': establishment.resultText(_en),
            'news': news.resultText(_en),
          },
        );

  static String _summary(
    Translations t,
    SettlementNameResult name,
    SettlementDetailResult establishment,
    SettlementDetailResult news,
  ) =>
      t.settlement.results.fullSummary(
        name: name.settlementName(t),
        establishment: establishment.resultText(t),
        news: news.resultText(t),
      );

  @override
  String get className => 'FullSettlementResult';

  @override
  String title(Translations t) => t.settlement.results.fullTitle;

  @override
  String summary(Translations t) => _summary(t, name, establishment, news);

  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'name': name.toJson(),
    'establishment': establishment.toJson(),
    'news': news.toJson(),
  };

  factory FullSettlementResult.fromJson(Map<String, dynamic> json) {
    return FullSettlementResult(
      name: SettlementNameResult.fromJson(
        json['name'] as Map<String, dynamic>,
      ),
      establishment: SettlementDetailResult.fromJson(
        json['establishment'] as Map<String, dynamic>,
      ),
      news: SettlementDetailResult.fromJson(
        json['news'] as Map<String, dynamic>,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      'Settlement: ${name.settlementName(_en)}\n  Has: ${establishment.resultText(_en)}\n  News: ${news.resultText(_en)}';
}

/// Result of generating a complete settlement (village or city).
class CompleteSettlementResult extends RollResult {
  final SettlementType settlementType;
  final SettlementNameResult name;
  final MultiEstablishmentResult establishments;
  final SettlementDetailResult news;

  CompleteSettlementResult({
    required this.settlementType,
    required this.name,
    required this.establishments,
    required this.news,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: settlementType.label(_en),
          diceResults: [
            ...name.diceResults,
            ...establishments.diceResults,
            ...news.diceResults,
          ],
          total: name.total + establishments.total + news.total,
          interpretation: _summary(_en, settlementType, name, establishments, news),
          timestamp: timestamp,
          metadata: {
            'settlementType': settlementType.name,
            // English text is kept for older app versions reading this data.
            'name': name.settlementName(_en),
            'establishments': establishments.establishments
                .map((e) => e.resultText(_en))
                .toList(),
            'news': news.resultText(_en),
          },
        );

  @override
  String get className => 'CompleteSettlementResult';

  @override
  String title(Translations t) => settlementType.label(t);

  @override
  String summary(Translations t) =>
      _summary(t, settlementType, name, establishments, news);

  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'settlementType': settlementType.name,
    'name': name.toJson(),
    'establishments': establishments.toJson(),
    'news': news.toJson(),
  };

  factory CompleteSettlementResult.fromJson(Map<String, dynamic> json) {
    return CompleteSettlementResult(
      settlementType: SettlementType.values.firstWhere(
        (t) => t.name == json['settlementType'],
        orElse: () => SettlementType.village,
      ),
      name: SettlementNameResult.fromJson(
        json['name'] as Map<String, dynamic>,
      ),
      establishments: MultiEstablishmentResult.fromJson(
        json['establishments'] as Map<String, dynamic>,
      ),
      news: SettlementDetailResult.fromJson(
        json['news'] as Map<String, dynamic>,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String _summary(
    Translations t,
    SettlementType type,
    SettlementNameResult name,
    MultiEstablishmentResult establishments,
    SettlementDetailResult news,
  ) =>
      t.settlement.results.completeSummary(
        type: type.label(t),
        name: name.settlementName(t),
        establishments: establishments.listText(t),
        news: news.resultText(t),
      );

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('${settlementType.label(_en)}: ${name.settlementName(_en)}');
    buffer.writeln('Establishments (${establishments.countResult.count}):');
    for (final est in establishments.establishments) {
      buffer.writeln('  • ${est.resultText(_en)}');
    }
    buffer.writeln('News: ${news.resultText(_en)}');
    return buffer.toString();
  }
}

/// Result of generating an establishment name using Color + Object pattern.
/// Per instructions: "Use Color + Object for naming Establishments"
/// Example: "The Crimson Hourglass", "The Violet Claw"
///
/// The color comes from the Details table and the object from the Random
/// Event table. Both are stored as rows and shown in the current language.
class EstablishmentNameResult extends RollResult {
  final int colorRoll;

  /// Row (1-10) of the Details color table. Null only for sessions saved
  /// before rows were stored, when the saved color is not in the table.
  final int? colorRow;

  /// Color text from old sessions whose row could not be recovered.
  final String? legacyColor;
  final String? legacyShortColor;
  final String colorEmoji;
  final int objectRoll;
  final TableWord objectWord;

  EstablishmentNameResult({
    required this.colorRoll,
    this.colorRow,
    this.legacyColor,
    this.legacyShortColor,
    required this.colorEmoji,
    required this.objectRoll,
    required this.objectWord,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.establishmentNameTitle,
          diceResults: [colorRoll, objectRoll],
          total: colorRoll + objectRoll,
          interpretation: '$colorEmoji ${_name(_en, colorRow, legacyShortColor, objectWord)}',
          timestamp: timestamp,
          metadata: {
            if (colorRow != null) 'colorRow': colorRow,
            if (objectWord.row != null) 'objectRow': objectWord.row,
            // English text is kept for older app versions reading this data.
            'color': _color(_en, colorRow, legacyColor),
            'colorRoll': colorRoll,
            'shortColor': _shortColor(_en, colorRow, legacyShortColor),
            'colorEmoji': colorEmoji,
            'object': objectWord.text(_en.randomEvent.objects),
            'objectRoll': objectRoll,
            'name': _name(_en, colorRow, legacyShortColor, objectWord),
          },
        );

  static String _color(Translations t, int? row, String? legacy) =>
      row != null ? t.details.colors[row - 1].full : legacy ?? '';

  static String _shortColor(Translations t, int? row, String? legacy) =>
      row != null ? t.details.colors[row - 1].short : legacy ?? '';

  static String _name(
          Translations t, int? colorRow, String? legacyShort, TableWord object) =>
      t.settlement.establishmentName(
        color: _shortColor(t, colorRow, legacyShort),
        object: object.text(t.randomEvent.objects),
      );

  @override
  String get className => 'EstablishmentNameResult';

  @override
  String title(Translations t) => t.settlement.results.establishmentNameTitle;

  @override
  String summary(Translations t) => '$colorEmoji ${establishmentName(t)}';

  /// Full color, e.g. "Crimson Red".
  String colorText(Translations t) => _color(t, colorRow, legacyColor);

  /// First word of the color, e.g. "Crimson".
  String shortColorText(Translations t) =>
      _shortColor(t, colorRow, legacyShortColor);

  String objectText(Translations t) => objectWord.text(t.randomEvent.objects);

  /// "The {color} {object}", e.g. "The Crimson Hourglass".
  String establishmentName(Translations t) =>
      _name(t, colorRow, legacyShortColor, objectWord);

  factory EstablishmentNameResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final objectRoll = meta['objectRoll'] as int? ?? diceResults[1];
    final colorRow = meta['colorRow'] as int? ??
        legacyRow([for (final c in _en.details.colors) c.full], meta['color']);
    return EstablishmentNameResult(
      colorRoll: meta['colorRoll'] as int? ?? diceResults[0],
      colorRow: colorRow,
      legacyColor: colorRow == null ? meta['color'] as String? : null,
      legacyShortColor: colorRow == null ? meta['shortColor'] as String? : null,
      colorEmoji: meta['colorEmoji'] as String,
      objectRoll: objectRoll,
      objectWord: TableWord.read(meta,
          rowKey: 'objectRow',
          textKey: 'object',
          english: _en.randomEvent.objects,
          roll: objectRoll),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Establishment: ${summary(_en)}';
}

/// Result of generating settlement properties.
/// Per instructions: "Roll two properties, such as 'Major Style' and 'Minimal Weight'"
class SettlementPropertiesResult extends RollResult {
  final PropertyResult property1;
  final PropertyResult property2;

  SettlementPropertiesResult({
    required this.property1,
    required this.property2,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.propertiesTitle,
          diceResults: [
            property1.propertyRoll,
            property1.intensityRoll,
            property2.propertyRoll,
            property2.intensityRoll,
          ],
          total: property1.propertyRoll + property2.propertyRoll,
          interpretation: _summary(_en, property1, property2),
          timestamp: timestamp,
          metadata: {
            'property1': property1.propertyName(_en),
            'property1Roll': property1.propertyRoll,
            if (property1.row != null) 'property1Row': property1.row,
            'intensity1': property1.intensityRoll,
            'property2': property2.propertyName(_en),
            'property2Roll': property2.propertyRoll,
            if (property2.row != null) 'property2Row': property2.row,
            'intensity2': property2.intensityRoll,
          },
        );

  static String _summary(
          Translations t, PropertyResult first, PropertyResult second) =>
      t.settlement.results.propertiesSummary(
        first: first.summary(t),
        second: second.summary(t),
      );

  @override
  String get className => 'SettlementPropertiesResult';

  @override
  String title(Translations t) => t.settlement.results.propertiesTitle;

  @override
  String summary(Translations t) => _summary(t, property1, property2);

  factory SettlementPropertiesResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return SettlementPropertiesResult(
      property1: PropertyResult(
        propertyRoll: meta['property1Roll'] as int? ?? 1,
        row: meta['property1Row'] as int?,
        property: meta['property1'] as String?,
        intensityRoll: meta['intensity1'] as int? ?? 1,
      ),
      property2: PropertyResult(
        propertyRoll: meta['property2Roll'] as int? ?? 1,
        row: meta['property2Row'] as int?,
        property: meta['property2'] as String?,
        intensityRoll: meta['intensity2'] as int? ?? 1,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      'Properties: ${property1.summary(_en)} + ${property2.summary(_en)}';
}

/// Result of generating a simple NPC (name + profile).
/// Per instructions: "For each establishment, generate a simple NPC as the owner."
class SimpleNpcResult extends RollResult {
  final NameResult name;
  final SimpleNpcProfileResult profile;

  SimpleNpcResult({
    required this.name,
    required this.profile,
    List<int>? savedDice,
    int? savedTotal,
    DateTime? timestamp,
  }) : super(
          type: RollType.settlement,
          description: _en.settlement.results.simpleNpcTitle,
          diceResults: savedDice ?? [
            ...name.diceResults,
            ...profile.diceResults,
          ],
          total: savedTotal ?? name.total + profile.total,
          interpretation: _summary(_en, name, profile),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'name': name.nameText(_en),
            'personality': profile.personalityName(_en),
            'need': profile.needName(_en),
            'motive': profile.motiveName(_en),
          },
        );

  static String _summary(
          Translations t, NameResult name, SimpleNpcProfileResult profile) =>
      t.settlement.results.simpleNpcSummary(
        name: name.nameText(t),
        personality: profile.personalityName(t),
        need: profile.needName(t),
        motive: profile.motiveName(t),
      );

  @override
  String get className => 'SimpleNpcResult';

  @override
  String title(Translations t) => t.settlement.results.simpleNpcTitle;

  @override
  String summary(Translations t) => _summary(t, name, profile);

  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'nameResult': name.toJson(),
    'profileResult': profile.toJson(),
  };

  factory SimpleNpcResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);
    final dice = (json['diceResults'] as List).cast<int>();
    final total = json['total'] as int;
    final nameJson = safeMap(json['nameResult']);
    final profileJson = safeMap(json['profileResult']);
    if (nameJson != null && profileJson != null) {
      return SimpleNpcResult(
        name: NameResult.fromJson(nameJson),
        profile: SimpleNpcProfileResult.fromJson(profileJson),
        savedDice: dice,
        savedTotal: total,
        timestamp: timestamp,
      );
    }
    // Flat saves have 3 name dice, 3 profile dice, then any motive follow-up.
    // Older readers sometimes re-saved the name as a single die.
    final nameCount = dice.length >= 6 ? 3 : dice.length - 3;
    if (nameCount < 1) {
      throw const FormatException('Simple NPC is missing name or profile dice');
    }
    final profile = SimpleNpcProfileResult(
      personalityRoll: dice[nameCount],
      personality: meta['personality'] as String,
      needRoll: dice[nameCount + 1],
      need: meta['need'] as String,
      motiveRoll: dice[nameCount + 2],
      motive: meta['motive'] as String,
      timestamp: timestamp,
    );
    // The factory can show the original interpretation if the table changed.
    if (profile.personalityName(_en) != meta['personality'] ||
        profile.needName(_en) != meta['need'] ||
        profile.motiveName(_en) != meta['motive']) {
      throw const FormatException('Unrecognized legacy NPC profile');
    }
    return SimpleNpcResult(
      name: NameResult.fromLegacySimple(
        rolls: dice.sublist(0, nameCount),
        name: meta['name'] as String,
        timestamp: timestamp,
      ),
      profile: profile,
      savedDice: dice,
      savedTotal: total,
      timestamp: timestamp,
    );
  }

  @override
  String toString() => 'NPC: ${summary(_en)}';
}
