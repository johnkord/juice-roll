import '../../data/interrupt_plot_point_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';

export '../../data/interrupt_plot_point_data.dart' show InterruptCategory;

/// Result of an Interrupt/Plot Point roll.
/// Uses a category (Action, Tension, Mystery, Social, Personal)
/// and an event from that category's table.
class InterruptPlotPointResult extends RollResult {
  final int categoryRoll;

  /// Also the event row (1-10) in the category's column.
  final int eventRoll;

  InterruptPlotPointResult({
    required this.categoryRoll,
    required this.eventRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.interruptPlotPoint,
          description: AppLocale.en.translations.plotPoint.results.title,
          diceResults: [categoryRoll, eventRoll],
          total: categoryRoll + eventRoll,
          interpretation:
              _summary(AppLocale.en.translations, categoryRoll, eventRoll),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'category': InterruptCategory.fromRoll(categoryRoll)
                .label(AppLocale.en.translations),
            'event': _event(AppLocale.en.translations, categoryRoll, eventRoll),
            'categoryRoll': categoryRoll,
            'eventRoll': eventRoll,
          },
        );

  static String _event(Translations t, int categoryRoll, int eventRoll) =>
      InterruptCategory.fromRoll(categoryRoll).events(t)[eventRoll - 1];

  static String _summary(Translations t, int categoryRoll, int eventRoll) =>
      t.plotPoint.results.summary(
        category: InterruptCategory.fromRoll(categoryRoll).label(t),
        event: _event(t, categoryRoll, eventRoll),
      );

  @override
  String get className => 'InterruptPlotPointResult';

  @override
  String title(Translations t) => t.plotPoint.results.title;

  @override
  String summary(Translations t) => _summary(t, categoryRoll, eventRoll);

  InterruptCategory get categoryKind => InterruptCategory.fromRoll(categoryRoll);

  String categoryLabel(Translations t) => categoryKind.label(t);
  String eventLabel(Translations t) => _event(t, categoryRoll, eventRoll);

  // English until Next Scene is localized.
  String get category => categoryLabel(AppLocale.en.translations);

  // English until Next Scene is localized.
  String get event => eventLabel(AppLocale.en.translations);

  factory InterruptPlotPointResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    // Rolls have been saved since the first version; they are the table rows.
    return InterruptPlotPointResult(
      categoryRoll: meta['categoryRoll'] as int? ?? diceResults[0],
      eventRoll: meta['eventRoll'] as int? ?? diceResults[1],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Interrupt (${categoryKind.name}): row $eventRoll';
}
