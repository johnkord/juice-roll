import '../i18n/strings.g.dart';

/// Types of rolls that can be performed.
enum RollType {
  // Basic dice
  standard,
  fate,
  advantage,
  disadvantage,
  skewed,
  tableLookup,
  
  // Ironsworn/Starforged
  ironswornAction,
  ironswornProgress,
  ironswornOracle,
  
  // Core Oracle
  fateCheck,
  nextScene,
  randomEvent,
  discoverMeaning,
  expectationCheck,
  
  // NPC & Dialog
  npcAction,
  dialog,
  
  // Plot & Story
  payThePrice,
  quest,
  interruptPlotPoint,
  
  // Exploration
  weather,
  encounter,
  dungeon,
  location,
  
  // Generation
  settlement,
  objectTreasure,
  challenge,
  details,
  immersion,
  nameGenerator,
  scale,
  
  // Abstract Icons
  abstractIcons,
}

/// Represents the result of any roll.
/// 
/// This is the base class for all roll results in the application.
/// It provides:
/// - Core data: type, description, dice results, total, interpretation
/// - Serialization: toJson/fromJson with className for type preservation
/// - Display hints: displayType and sections for generic UI rendering
/// 
/// ## IMPORTANT: Creating a new RollResult subclass
/// 
/// When creating a new subclass, you MUST:
/// 
/// 1. Override [className] to return your class name as a String
///    ```dart
///    @override
///    String get className => 'MyNewResult';
///    ```
/// 
/// 2. Implement a `fromJson` factory constructor
///    ```dart
///    factory MyNewResult.fromJson(Map<String, dynamic> json) { ... }
///    ```
/// 
/// 3. **Register your class in [RollResultFactory]** (lib/models/roll_result_factory.dart)
///    Add an entry to the `_registry` map:
///    ```dart
///    'MyNewResult': MyNewResult.fromJson,
///    ```
///    
///    ⚠️ If you skip this step, your result will not survive app reload!
///    The history will fall back to a generic RollResult and lose its
///    custom display formatting.
/// 
/// 4. Optionally add a display builder in `result_display_builder.dart`
///    for custom UI rendering.
class RollResult {
  final RollType type;
  final String description;
  final List<int> diceResults;
  final int total;
  final String? interpretation;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;
  final String? imagePath;

  RollResult({
    required this.type,
    required this.description,
    required this.diceResults,
    required this.total,
    this.interpretation,
    DateTime? timestamp,
    this.metadata,
    this.imagePath,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Title in the current language.
  ///
  /// Results that store table rows and IDs override this. Others show the
  /// English [description] they were created with.
  String title(Translations t) => description;

  /// Result text in the current language. See [title].
  String? summary(Translations t) => interpretation;

  /// Get the class name for serialization.
  /// Subclasses should override this to return their specific class name.
  String get className => 'RollResult';

  /// Serialize to JSON for persistence.
  /// Includes className for proper reconstruction on import.
  Map<String, dynamic> toJson() => {
    'className': className,
    'type': type.name,
    'description': description,
    'diceResults': diceResults,
    'total': total,
    'interpretation': interpretation,
    'timestamp': timestamp.toIso8601String(),
    'metadata': metadata,
    'imagePath': imagePath,
  };

  /// Deserialize from JSON.
  /// Returns a base RollResult that preserves all display information.
  factory RollResult.fromJson(Map<String, dynamic> json) {
    return RollResult(
      type: RollType.values.byName(json['type'] as String),
      description: json['description'] as String,
      diceResults: (json['diceResults'] as List<dynamic>).cast<int>(),
      total: json['total'] as int,
      interpretation: json['interpretation'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata: json['metadata'] != null 
          ? Map<String, dynamic>.from(json['metadata'] as Map) 
          : null,
      imagePath: json['imagePath'] as String?,
    );
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.write(description);
    buffer.write(': ${diceResults.join(', ')} = $total');
    if (interpretation != null) {
      buffer.write(' ($interpretation)');
    }
    return buffer.toString();
  }
}

/// Represents a Fate dice result with symbolic representation.
class FateRollResult extends RollResult {
  FateRollResult({
    required super.description,
    required super.diceResults,
    required super.total,
    super.interpretation,
    super.timestamp,
    super.metadata,
  }) : super(type: RollType.fate);

  @override
  String get className => 'FateRollResult';

  /// Get symbolic representation of Fate dice.
  /// Uses Unicode minus (−), circle (○), and plus (+) for consistency.
  String get symbols {
    return diceResults.map((d) {
      switch (d) {
        case -1:
          return '−';  // Unicode minus sign (U+2212)
        case 0:
          return '○';  // White circle (U+25CB)
        case 1:
          return '+';
        default:
          return '?';
      }
    }).join(' ');
  }

  factory FateRollResult.fromJson(Map<String, dynamic> json) {
    return FateRollResult(
      description: json['description'] as String,
      diceResults: (json['diceResults'] as List<dynamic>).cast<int>(),
      total: json['total'] as int,
      interpretation: json['interpretation'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata: json['metadata'] != null 
          ? Map<String, dynamic>.from(json['metadata'] as Map) 
          : null,
    );
  }

  @override
  String toString() {
    return '$description: [$symbols] = $total${interpretation != null ? ' ($interpretation)' : ''}';
  }
}

/// A roll from the dice roller: NdX plus a modifier, rolled straight, with
/// advantage, with disadvantage, or skewed (d6 only).
///
/// [type] is one of [RollType.standard], [RollType.advantage],
/// [RollType.disadvantage] or [RollType.skewed].
class DiceRollResult extends RollResult {
  final int diceCount;
  final int diceSides;
  final int modifier;

  /// Skew of a [RollType.skewed] roll, -3 to +3.
  final int skew;

  /// Dice of the other roll for advantage and disadvantage.
  final List<int>? discardedRoll;

  DiceRollResult({
    required super.type,
    required this.diceCount,
    required this.diceSides,
    required List<int> dice,
    this.modifier = 0,
    this.skew = 0,
    this.discardedRoll,
    super.timestamp,
  }) : super(
          description: _titleFor(AppLocale.en.translations, type, diceCount,
              diceSides, modifier, skew),
          diceResults: dice,
          total: _sum(dice) + modifier,
          interpretation:
              _summaryFor(AppLocale.en.translations, dice, discardedRoll),
          metadata: {
            'diceCount': diceCount,
            'diceSides': diceSides,
            'modifier': modifier,
            if (type == RollType.skewed) 'skew': skew,
            if (discardedRoll != null) ...{
              'discarded': discardedRoll,
              'discardedSum': _sum(discardedRoll),
            },
          },
        );

  static int _sum(List<int> dice) => dice.fold(0, (a, b) => a + b);

  static String _signed(int value) => value >= 0 ? '+$value' : '$value';

  static String _titleFor(Translations t, RollType type, int count, int sides,
      int modifier, int skew) {
    final dice = '${count}d$sides';
    final r = t.dice.results;
    return switch (type) {
      RollType.advantage => r.advantage(dice: dice),
      RollType.disadvantage => r.disadvantage(dice: dice),
      RollType.skewed => r.skewed(dice: dice, skew: _signed(skew)),
      _ => modifier == 0 ? dice : '$dice${_signed(modifier)}',
    };
  }

  static String? _summaryFor(
      Translations t, List<int> dice, List<int>? discardedRoll) {
    if (discardedRoll == null) return null;
    return t.dice.results
        .chose(chosen: _sum(dice), discarded: _sum(discardedRoll));
  }

  @override
  String get className => 'DiceRollResult';

  @override
  String title(Translations t) =>
      _titleFor(t, type, diceCount, diceSides, modifier, skew);

  @override
  String? summary(Translations t) => _summaryFor(t, diceResults, discardedRoll);

  factory DiceRollResult.fromJson(Map<String, dynamic> json) {
    final meta = Map<String, dynamic>.from(json['metadata'] as Map);
    final dice = (json['diceResults'] as List<dynamic>).cast<int>();
    return DiceRollResult(
      type: RollType.values.byName(json['type'] as String),
      diceCount: meta['diceCount'] as int? ?? dice.length,
      diceSides: meta['diceSides'] as int? ?? 6,
      dice: dice,
      modifier: meta['modifier'] as int? ?? 0,
      skew: meta['skew'] as int? ?? 0,
      discardedRoll: (meta['discarded'] as List<dynamic>?)?.cast<int>(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
