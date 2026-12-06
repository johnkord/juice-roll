import '../../data/object_treasure_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';
import 'details_result.dart';

/// Result of an Object/Treasure generation.
class ObjectTreasureResult extends RollResult {
  final ObjectCategory category;

  /// Category die followed by the rows of the three property columns.
  final List<int> rolls;

  ObjectTreasureResult({
    required this.category,
    required this.rolls,
    DateTime? timestamp,
  })  : assert(rolls.length == 4),
        super(
          type: RollType.objectTreasure,
          description: category.label(AppLocale.en.translations),
          diceResults: rolls,
          total: rolls.reduce((a, b) => a + b),
          interpretation: _describe(AppLocale.en.translations, category, rolls),
          timestamp: timestamp,
          metadata: {
            'categoryId': category.name,
            'rolls': rolls,
            // English text is kept for older app versions reading this data.
            'category': category.label(AppLocale.en.translations),
            'quality': _values(AppLocale.en.translations, category, rolls)[0],
            'material': _values(AppLocale.en.translations, category, rolls)[1],
            'itemType': _values(AppLocale.en.translations, category, rolls)[2],
            'columnLabels': _columnLabels(AppLocale.en.translations, category),
          },
        );

  @override
  String get className => 'ObjectTreasureResult';

  @override
  String title(Translations t) => category.label(t);

  @override
  String summary(Translations t) => _describe(t, category, rolls);

  /// Rows of the three property columns, in [ObjectCategory.columns] order.
  List<int> get rows => rolls.sublist(1);

  /// Text of the three property columns.
  List<String> values(Translations t) => _values(t, category, rolls);

  String quality(Translations t) => values(t)[0];
  String material(Translations t) => values(t)[1];
  String itemType(Translations t) => values(t)[2];

  List<String> columnLabels(Translations t) => _columnLabels(t, category);

  /// Sessions saved before localization have no `categoryId`: the category
  /// comes from its English label. Rows come from `rolls`, which were always
  /// stored. If they can't be recovered this throws, and
  /// `RollResultFactory` shows the saved English text as-is.
  factory ObjectTreasureResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final rolls = (meta['rolls'] as List?)?.cast<int>() ??
        (json['diceResults'] as List).cast<int>();
    final category = ObjectCategory.parse(
          name: meta['categoryId'] as String?,
          legacyLabel: meta['category'] as String?,
        ) ??
        (rolls.isNotEmpty && rolls.first >= 1 && rolls.first <= 6
            ? ObjectCategory.fromRoll(rolls.first)
            : throw const FormatException('Unknown object category'));
    final tables = category.tables(AppLocale.en.translations);
    final legacyText = [meta['quality'], meta['material'], meta['itemType']];
    int row(int column) {
      final rolled = rolls.length > column + 1 ? rolls[column + 1] : null;
      if (rolled != null && rolled >= 1 && rolled <= objectTreasureRowCount) {
        return rolled;
      }
      return legacyRow(tables[column], legacyText[column]) ??
          (throw FormatException('No row for column ${column + 1}'));
    }

    return ObjectTreasureResult(
      category: category,
      rolls: [
        rolls.isNotEmpty ? rolls.first : category.roll,
        row(0),
        row(1),
        row(2),
      ],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static List<String> _values(
      Translations t, ObjectCategory category, List<int> rolls) {
    final tables = category.tables(t);
    return [
      for (var i = 0; i < 3; i++) tables[i][rolls[i + 1] - 1],
    ];
  }

  static List<String> _columnLabels(Translations t, ObjectCategory category) =>
      [for (final column in category.columns) column.label(t)];

  static String _describe(
      Translations t, ObjectCategory category, List<int> rolls) {
    final v = _values(t, category, rolls);
    final d = t.treasure.descriptions;
    return switch (category) {
      ObjectCategory.treasure when rolls[2] == treasureNoContainerRow =>
        d.treasureNoContainer(quality: v[0], contents: v[2]),
      ObjectCategory.treasure =>
        d.treasure(quality: v[0], container: v[1], contents: v[2]),
      ObjectCategory.document =>
        d.document(type: v[0], content: v[1], subject: v[2]),
      ObjectCategory.trinket ||
      ObjectCategory.accessory ||
      ObjectCategory.weapon ||
      ObjectCategory.armor =>
        d.item(quality: v[0], material: v[1], type: v[2]),
    };
  }

  String fullDescription(Translations t) => summary(t);

  /// Formatted roll details showing each column.
  String rollDetails(Translations t) {
    final line = t.treasure.results.rollDetail;
    final labels = columnLabels(t);
    final texts = values(t);
    return [
      line(label: t.treasure.columns.category, value: title(t), roll: rolls[0]),
      for (var i = 0; i < 3; i++)
        line(label: labels[i], value: texts[i], roll: rolls[i + 1]),
    ].join('\n');
  }

  @override
  String toString() => 'ObjectTreasure: ${category.name} $rolls';
}

/// Result of the full Item Creation procedure.
/// Combines 4d6 Object/Treasure + 2 Property rolls + optional Color.
///
/// Example interpretation:
/// "Accessory: Simple Silver Necklace" with
/// Property 1: "Major Value" (1d10=9, 1d6=5)
/// Property 2: "Moderate Power" (1d10=5, 1d6=4)
/// Color: "Crimson Red" (optional, for appearance/elemental)
class ItemCreationResult extends RollResult {
  final ObjectTreasureResult baseItem;
  final PropertyResult property1;
  final PropertyResult property2;
  final DetailResult? color;

  ItemCreationResult({
    required this.baseItem,
    required this.property1,
    required this.property2,
    this.color,
    DateTime? timestamp,
  }) : super(
          type: RollType.objectTreasure,
          description:
              AppLocale.en.translations.treasure.results.itemCreationTitle,
          diceResults: _combineDiceResults(baseItem, property1, property2, color),
          total: baseItem.total + property1.total + property2.total + (color?.total ?? 0),
          interpretation: _buildInterpretation(
              AppLocale.en.translations, baseItem, property1, property2, color),
          timestamp: timestamp,
          metadata: {
            'baseItem': baseItem.toJson(),
            'property1': property1.toJson(),
            'property2': property2.toJson(),
            if (color != null) 'color': color.toJson(),
          },
        );

  @override
  String get className => 'ItemCreationResult';

  @override
  String title(Translations t) => t.treasure.results.itemCreationTitle;

  @override
  String summary(Translations t) =>
      _buildInterpretation(t, baseItem, property1, property2, color);

  /// Serialization - keep in sync with fromJson below.
  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'metadata': {
      'baseItem': baseItem.toJson(),
      'property1': property1.toJson(),
      'property2': property2.toJson(),
      if (color != null) 'color': color!.toJson(),
    },
  };

  /// Deserialization - keep in sync with toJson above.
  factory ItemCreationResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;

    // Safely cast nested Maps (JSON may return Map<dynamic, dynamic>)
    final baseItemJson = requireMap(meta['baseItem'], 'baseItem');
    final prop1Json = requireMap(meta['property1'], 'property1');
    final prop2Json = requireMap(meta['property2'], 'property2');
    final colorJson = safeMap(meta['color']);

    return ItemCreationResult(
      baseItem: ObjectTreasureResult.fromJson(baseItemJson),
      property1: PropertyResult.fromJson(prop1Json),
      property2: PropertyResult.fromJson(prop2Json),
      color: colorJson != null ? DetailResult.fromJson(colorJson) : null,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static List<int> _combineDiceResults(
    ObjectTreasureResult baseItem,
    PropertyResult property1,
    PropertyResult property2,
    DetailResult? color,
  ) {
    return [
      ...baseItem.diceResults,
      ...property1.diceResults,
      ...property2.diceResults,
      if (color != null) ...color.diceResults,
    ];
  }

  static String _buildInterpretation(
    Translations t,
    ObjectTreasureResult baseItem,
    PropertyResult property1,
    PropertyResult property2,
    DetailResult? color,
  ) {
    final r = t.treasure.results;
    return [
      r.itemLine(category: baseItem.title(t), item: baseItem.summary(t)),
      r.propertyLine(property: property1.summary(t)),
      r.propertyLine(property: property2.summary(t)),
      if (color != null) r.colorLine(color: color.summary(t)),
    ].join('\n').trim();
  }

  @override
  String toString() {
    final colorStr = color != null ? ' [${color!.text(AppLocale.en.translations)}]' : '';
    return 'Item: ${baseItem.category.name} ${baseItem.rolls}$colorStr (${property1.intensityName(AppLocale.en.translations)} ${property1.propertyName(AppLocale.en.translations)}, ${property2.intensityName(AppLocale.en.translations)} ${property2.propertyName(AppLocale.en.translations)})';
  }
}
