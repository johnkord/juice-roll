import '../../i18n/strings.g.dart';
import '../roll_result.dart';

/// Possible outcomes for Ironsworn action and progress rolls.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum IronswornOutcome {
  /// Action score beats both challenge dice
  strongHit,

  /// Action score beats one challenge die
  weakHit,

  /// Action score beats neither challenge die
  miss;

  /// Outcome of [score] against two challenge dice.
  static IronswornOutcome against(int score, List<int> challengeDice) {
    final beatsFirst = score > challengeDice[0];
    final beatsSecond = score > challengeDice[1];
    if (beatsFirst && beatsSecond) return strongHit;
    if (beatsFirst || beatsSecond) return weakHit;
    return miss;
  }

  String label(Translations t) {
    final o = t.ironsworn.outcomes;
    return switch (this) {
      strongHit => o.strongHit,
      weakHit => o.weakHit,
      miss => o.miss,
    };
  }

  String description(Translations t) {
    final o = t.ironsworn.outcomeDescriptions;
    return switch (this) {
      strongHit => o.strongHit,
      weakHit => o.weakHit,
      miss => o.miss,
    };
  }

  bool get isSuccess => this == strongHit || this == weakHit;

  int get _rank => switch (this) {
        strongHit => 2,
        weakHit => 1,
        miss => 0,
      };
}

/// Roll types of the Ironsworn mode in the dice roller.
///
/// Sessions store the selected type by [name]: renaming a value breaks them.
enum IronswornRollKind {
  action,
  progress,
  oracle,
  yesno,
  cursed;

  /// Reads a stored name. Unknown names fall back to [action].
  static IronswornRollKind parse(String? name) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return action;
  }

  String label(Translations t) {
    final k = t.ironsworn.dialog.rollKinds;
    return switch (this) {
      action => k.action,
      progress => k.progress,
      oracle => k.oracle,
      yesno => k.yesNo,
      cursed => k.cursed,
    };
  }

  String hint(Translations t) {
    final h = t.ironsworn.dialog.rollKindHints;
    return switch (this) {
      action => h.action,
      progress => h.progress,
      oracle => h.oracle,
      yesno => h.yesNo,
      cursed => h.cursed,
    };
  }
}

/// Doubles on d100: 11, 22, ... 99, and 100 (00).
bool _isDoubles(int roll) {
  if (roll == 100) return true;
  if (roll < 11) return false;
  return roll ~/ 10 == roll % 10;
}

String _signed(int value) => value >= 0 ? '+$value' : '$value';

String _withMatch(Translations t, String outcome, bool isMatch) =>
    isMatch ? t.ironsworn.results.withMatch(outcome: outcome) : outcome;

/// Result of an Ironsworn/Starforged action roll.
///
/// Action Roll: 1d6 (action die) + stat + adds vs 2d10 (challenge dice)
/// Compare action score to each challenge die:
/// - Strong Hit: beats both
/// - Weak Hit: beats one
/// - Miss: beats neither
///
/// Match: both challenge dice show the same value (notable opportunity or complication)
class IronswornActionResult extends RollResult {
  /// The action die result (1d6)
  final int actionDie;

  /// The two challenge dice results (2d10)
  final List<int> challengeDice;

  /// Stat bonus added to action die
  final int statBonus;

  /// Additional modifiers (from assets, etc.)
  final int adds;

  /// The calculated action score (actionDie + statBonus + adds)
  final int actionScore;

  /// The determined outcome
  final IronswornOutcome outcome;

  /// Whether the challenge dice matched (both same value)
  final bool isMatch;

  IronswornActionResult({
    required this.actionDie,
    required this.challengeDice,
    this.statBonus = 0,
    this.adds = 0,
    DateTime? timestamp,
  }) : actionScore = actionDie + statBonus + adds,
       outcome = IronswornOutcome.against(actionDie + statBonus + adds, challengeDice),
       isMatch = challengeDice[0] == challengeDice[1],
       super(
         type: RollType.ironswornAction,
         description: _titleFor(AppLocale.en.translations, statBonus, adds),
         diceResults: [actionDie, ...challengeDice],
         total: actionDie + statBonus + adds,
         interpretation: _withMatch(
           AppLocale.en.translations,
           IronswornOutcome.against(actionDie + statBonus + adds, challengeDice)
               .label(AppLocale.en.translations),
           challengeDice[0] == challengeDice[1],
         ),
         timestamp: timestamp,
         metadata: {
           'actionDie': actionDie,
           'challengeDice': challengeDice,
           'statBonus': statBonus,
           'adds': adds,
           'actionScore': actionDie + statBonus + adds,
           'outcome': IronswornOutcome.against(actionDie + statBonus + adds, challengeDice).name,
           'isMatch': challengeDice[0] == challengeDice[1],
         },
       );

  @override
  String get className => 'IronswornActionResult';

  static String _titleFor(Translations t, int statBonus, int adds) {
    final r = t.ironsworn.results;
    if (statBonus == 0 && adds == 0) return r.actionTitle;
    return r.actionTitleWithBonus(bonus: _signed(statBonus + adds));
  }

  @override
  String title(Translations t) => _titleFor(t, statBonus, adds);

  @override
  String summary(Translations t) => _withMatch(t, outcome.label(t), isMatch);

  factory IronswornActionResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return IronswornActionResult(
      actionDie: meta['actionDie'] as int,
      challengeDice: (meta['challengeDice'] as List<dynamic>).cast<int>(),
      statBonus: meta['statBonus'] as int? ?? 0,
      adds: meta['adds'] as int? ?? 0,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('Ironsworn Action Roll:');
    buffer.writeln('  Action Die: $actionDie + $statBonus (stat) + $adds (adds) = $actionScore');
    buffer.writeln('  Challenge: ${challengeDice[0]}, ${challengeDice[1]}${isMatch ? ' (Match!)' : ''}');
    buffer.write('  Result: ${outcome.label(AppLocale.en.translations)}');
    return buffer.toString();
  }
}

/// Result of an Ironsworn/Starforged progress roll.
///
/// Progress Roll: Progress score (0-10, no dice) vs 2d10 challenge dice
/// Used for completing vows, journeys, combat, etc.
class IronswornProgressResult extends RollResult {
  /// The progress score (0-10 based on progress track boxes)
  final int progressScore;

  /// The two challenge dice results (2d10)
  final List<int> challengeDice;

  /// The determined outcome
  final IronswornOutcome outcome;

  /// Whether the challenge dice matched
  final bool isMatch;

  IronswornProgressResult({
    required this.progressScore,
    required this.challengeDice,
    DateTime? timestamp,
  }) : outcome = IronswornOutcome.against(progressScore, challengeDice),
       isMatch = challengeDice[0] == challengeDice[1],
       super(
         type: RollType.ironswornProgress,
         description: AppLocale.en.translations.ironsworn.results.progressTitle,
         diceResults: challengeDice,
         total: progressScore,
         interpretation: _withMatch(
           AppLocale.en.translations,
           IronswornOutcome.against(progressScore, challengeDice)
               .label(AppLocale.en.translations),
           challengeDice[0] == challengeDice[1],
         ),
         timestamp: timestamp,
         metadata: {
           'progressScore': progressScore,
           'challengeDice': challengeDice,
           'outcome': IronswornOutcome.against(progressScore, challengeDice).name,
           'isMatch': challengeDice[0] == challengeDice[1],
         },
       );

  @override
  String get className => 'IronswornProgressResult';

  @override
  String title(Translations t) => t.ironsworn.results.progressTitle;

  @override
  String summary(Translations t) => _withMatch(t, outcome.label(t), isMatch);

  factory IronswornProgressResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return IronswornProgressResult(
      progressScore: meta['progressScore'] as int,
      challengeDice: (meta['challengeDice'] as List<dynamic>).cast<int>(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('Ironsworn Progress Roll:');
    buffer.writeln('  Progress Score: $progressScore');
    buffer.writeln('  Challenge: ${challengeDice[0]}, ${challengeDice[1]}${isMatch ? ' (Match!)' : ''}');
    buffer.write('  Result: ${outcome.label(AppLocale.en.translations)}');
    return buffer.toString();
  }
}

/// Result of an Ironsworn oracle roll (1d100 or other percentile lookups).
class IronswornOracleResult extends RollResult {
  /// The oracle roll (typically 1-100)
  final int oracleRoll;

  /// Name of the oracle table that was used. Free text, shown as-is.
  final String? oracleTable;

  /// The die type used (6, 20, or 100)
  final int dieType;

  /// Whether the oracle dice show a match (doubles on d100)
  final bool isMatch;

  IronswornOracleResult({
    required this.oracleRoll,
    this.oracleTable,
    this.dieType = 100,
    DateTime? timestamp,
  }) : isMatch = dieType == 100 && _isDoubles(oracleRoll),
       super(
         type: RollType.ironswornOracle,
         description: _titleFor(AppLocale.en.translations, oracleTable),
         diceResults: [oracleRoll],
         total: oracleRoll,
         interpretation: _summaryFor(
           AppLocale.en.translations,
           oracleRoll,
           dieType == 100 && _isDoubles(oracleRoll),
         ),
         timestamp: timestamp,
         metadata: {
           'oracleRoll': oracleRoll,
           'dieType': dieType,
           'isMatch': dieType == 100 && _isDoubles(oracleRoll),
           if (oracleTable != null) 'oracleTable': oracleTable,
         },
       );

  @override
  String get className => 'IronswornOracleResult';

  static String _titleFor(Translations t, String? oracleTable) {
    final r = t.ironsworn.results;
    return oracleTable != null
        ? r.oracleTableTitle(table: oracleTable)
        : r.oracleTitle;
  }

  static String _summaryFor(Translations t, int roll, bool isMatch) =>
      isMatch ? t.ironsworn.results.oracleMatch(roll: roll) : '$roll';

  @override
  String title(Translations t) => _titleFor(t, oracleTable);

  @override
  String summary(Translations t) => _summaryFor(t, oracleRoll, isMatch);

  factory IronswornOracleResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return IronswornOracleResult(
      oracleRoll: meta['oracleRoll'] as int,
      oracleTable: meta['oracleTable'] as String?,
      dieType: meta['dieType'] as int? ?? 100,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Ironsworn Oracle (d$dieType): $oracleRoll${isMatch ? ' (Match!)' : ''}${oracleTable != null ? ' ($oracleTable)' : ''}';
}

/// Odds levels for Ironsworn Yes/No oracle.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum IronswornOdds {
  almostCertain(11),
  likely(26),
  fiftyFifty(51),
  unlikely(76),
  smallChance(91);

  const IronswornOdds(this.yesThreshold);

  /// Threshold: roll this or higher = Yes
  final int yesThreshold;

  String label(Translations t) {
    final o = t.ironsworn.odds;
    return switch (this) {
      almostCertain => o.almostCertain,
      likely => o.likely,
      fiftyFifty => o.fiftyFifty,
      unlikely => o.unlikely,
      smallChance => o.smallChance,
    };
  }

  /// Abbreviation for the roll preview.
  String shortLabel(Translations t) {
    final o = t.ironsworn.oddsShort;
    return switch (this) {
      almostCertain => o.almostCertain,
      likely => o.likely,
      fiftyFifty => o.fiftyFifty,
      unlikely => o.unlikely,
      smallChance => o.smallChance,
    };
  }

  String rangeDescription(Translations t) =>
      t.ironsworn.yesOnRange(from: yesThreshold);
}

/// Answer of the Ironsworn Yes/No oracle.
enum IronswornAnswer { yes, no }

/// Result of an Ironsworn Yes/No oracle (Ask the Oracle).
class IronswornYesNoResult extends RollResult {
  /// The d100 roll
  final int roll;

  /// The odds level chosen
  final IronswornOdds odds;

  /// Whether the answer is Yes
  final bool isYes;

  /// Whether the dice show doubles (extreme result / twist)
  final bool isMatch;

  IronswornYesNoResult({
    required this.roll,
    required this.odds,
    DateTime? timestamp,
  }) : isYes = roll >= odds.yesThreshold,
       isMatch = _isDoubles(roll),
       super(
         type: RollType.ironswornOracle,
         description: AppLocale.en.translations.ironsworn.results
             .yesNoTitle(odds: odds.label(AppLocale.en.translations)),
         diceResults: [roll],
         total: roll,
         interpretation: _summaryFor(
           AppLocale.en.translations,
           roll >= odds.yesThreshold ? IronswornAnswer.yes : IronswornAnswer.no,
           _isDoubles(roll),
         ),
         timestamp: timestamp,
         metadata: {
           'roll': roll,
           'odds': odds.name,
           'isYes': roll >= odds.yesThreshold,
           'isMatch': _isDoubles(roll),
         },
       );

  @override
  String get className => 'IronswornYesNoResult';

  IronswornAnswer get answer => isYes ? IronswornAnswer.yes : IronswornAnswer.no;

  static String _summaryFor(Translations t, IronswornAnswer answer, bool isMatch) {
    final a = t.ironsworn.results.answers;
    return switch ((answer, isMatch)) {
      (IronswornAnswer.yes, false) => a.yes,
      (IronswornAnswer.no, false) => a.no,
      (IronswornAnswer.yes, true) => a.extremeYes,
      (IronswornAnswer.no, true) => a.extremeNo,
    };
  }

  @override
  String title(Translations t) =>
      t.ironsworn.results.yesNoTitle(odds: odds.label(t));

  @override
  String summary(Translations t) => _summaryFor(t, answer, isMatch);

  factory IronswornYesNoResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return IronswornYesNoResult(
      roll: meta['roll'] as int,
      odds: IronswornOdds.values.byName(meta['odds'] as String),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    final answerText = '${isYes ? 'Yes' : 'No'}${isMatch ? '! (Extreme)' : ''}';
    return 'Ask the Oracle (${odds.label(AppLocale.en.translations)}): $roll → $answerText';
  }
}

/// Result of a Sundered Isles cursed oracle roll.
/// Rolls d100 + cursed d10; if cursed die shows 10, also consult cursed table.
class IronswornCursedOracleResult extends RollResult {
  /// The d100 oracle roll
  final int oracleRoll;

  /// The cursed d10 roll
  final int cursedDie;

  /// Name of the oracle table that was used. Free text, shown as-is.
  final String? oracleTable;

  /// Whether the cursed die triggered (rolled 10)
  final bool isCursed;

  /// Whether the oracle dice show doubles
  final bool isMatch;

  IronswornCursedOracleResult({
    required this.oracleRoll,
    required this.cursedDie,
    this.oracleTable,
    DateTime? timestamp,
  }) : isCursed = cursedDie == 10,
       isMatch = _isDoubles(oracleRoll),
       super(
         type: RollType.ironswornOracle,
         description: _titleFor(AppLocale.en.translations, oracleTable),
         diceResults: [oracleRoll, cursedDie],
         total: oracleRoll,
         interpretation: _summaryFor(
           AppLocale.en.translations,
           oracleRoll,
           isMatch: _isDoubles(oracleRoll),
           isCursed: cursedDie == 10,
         ),
         timestamp: timestamp,
         metadata: {
           'oracleRoll': oracleRoll,
           'cursedDie': cursedDie,
           'isCursed': cursedDie == 10,
           'isMatch': _isDoubles(oracleRoll),
           if (oracleTable != null) 'oracleTable': oracleTable,
         },
       );

  @override
  String get className => 'IronswornCursedOracleResult';

  static String _titleFor(Translations t, String? oracleTable) {
    final r = t.ironsworn.results;
    return oracleTable != null
        ? r.cursedTableTitle(table: oracleTable)
        : r.cursedTitle;
  }

  static String _summaryFor(
    Translations t,
    int roll, {
    required bool isMatch,
    required bool isCursed,
  }) {
    final r = t.ironsworn.results;
    return switch ((isMatch, isCursed)) {
      (false, false) => '$roll',
      (true, false) => r.cursedMatch(roll: roll),
      (false, true) => r.cursedTriggered(roll: roll),
      (true, true) => r.cursedMatchTriggered(roll: roll),
    };
  }

  @override
  String title(Translations t) => _titleFor(t, oracleTable);

  @override
  String summary(Translations t) =>
      _summaryFor(t, oracleRoll, isMatch: isMatch, isCursed: isCursed);

  factory IronswornCursedOracleResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return IronswornCursedOracleResult(
      oracleRoll: meta['oracleRoll'] as int,
      cursedDie: meta['cursedDie'] as int,
      oracleTable: meta['oracleTable'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    final buffer = StringBuffer('Sundered Isles Cursed Oracle: $oracleRoll');
    if (isMatch) buffer.write(' (Match)');
    buffer.write(' + Cursed: $cursedDie');
    if (isCursed) buffer.write(' (CURSED!)');
    if (oracleTable != null) buffer.write(' ($oracleTable)');
    return buffer.toString();
  }
}

/// Result of an Ironsworn action roll with momentum burn.
class IronswornMomentumBurnResult extends RollResult {
  /// The original action die result (1d6)
  final int actionDie;

  /// The two challenge dice results (2d10)
  final List<int> challengeDice;

  /// Stat bonus added to action die
  final int statBonus;

  /// Additional modifiers
  final int adds;

  /// The original action score (actionDie + statBonus + adds)
  final int originalActionScore;

  /// The momentum value used to replace the action score
  final int momentumValue;

  /// The original outcome (before burning momentum)
  final IronswornOutcome originalOutcome;

  /// The outcome after burning momentum
  final IronswornOutcome burnedOutcome;

  /// Whether the challenge dice matched
  final bool isMatch;

  /// Whether burning momentum improved the result
  final bool wasUpgraded;

  IronswornMomentumBurnResult({
    required this.actionDie,
    required this.challengeDice,
    required this.momentumValue,
    this.statBonus = 0,
    this.adds = 0,
    DateTime? timestamp,
  }) : originalActionScore = actionDie + statBonus + adds,
       originalOutcome = IronswornOutcome.against(actionDie + statBonus + adds, challengeDice),
       burnedOutcome = IronswornOutcome.against(momentumValue, challengeDice),
       isMatch = challengeDice[0] == challengeDice[1],
       wasUpgraded = _wasUpgraded(
         IronswornOutcome.against(actionDie + statBonus + adds, challengeDice),
         IronswornOutcome.against(momentumValue, challengeDice),
       ),
       super(
         type: RollType.ironswornAction,
         description: AppLocale.en.translations.ironsworn.results.momentumBurnTitle,
         diceResults: [actionDie, ...challengeDice],
         total: momentumValue,
         interpretation: _summaryFor(
           AppLocale.en.translations,
           original: IronswornOutcome.against(actionDie + statBonus + adds, challengeDice),
           burned: IronswornOutcome.against(momentumValue, challengeDice),
           momentum: momentumValue,
           isMatch: challengeDice[0] == challengeDice[1],
         ),
         timestamp: timestamp,
         metadata: {
           'actionDie': actionDie,
           'challengeDice': challengeDice,
           'statBonus': statBonus,
           'adds': adds,
           'originalActionScore': actionDie + statBonus + adds,
           'momentumValue': momentumValue,
           'originalOutcome': IronswornOutcome.against(actionDie + statBonus + adds, challengeDice).name,
           'burnedOutcome': IronswornOutcome.against(momentumValue, challengeDice).name,
           'isMatch': challengeDice[0] == challengeDice[1],
           'momentumBurned': true,
         },
       );

  @override
  String get className => 'IronswornMomentumBurnResult';

  static bool _wasUpgraded(IronswornOutcome original, IronswornOutcome burned) =>
      burned._rank > original._rank;

  static String _summaryFor(
    Translations t, {
    required IronswornOutcome original,
    required IronswornOutcome burned,
    required int momentum,
    required bool isMatch,
  }) {
    final r = t.ironsworn.results;
    final text = _wasUpgraded(original, burned)
        ? r.burnUpgraded(original: original.label(t), burned: burned.label(t))
        : r.burnKept(outcome: burned.label(t), momentum: momentum);
    return _withMatch(t, text, isMatch);
  }

  @override
  String title(Translations t) => t.ironsworn.results.momentumBurnTitle;

  @override
  String summary(Translations t) => _summaryFor(
        t,
        original: originalOutcome,
        burned: burnedOutcome,
        momentum: momentumValue,
        isMatch: isMatch,
      );

  factory IronswornMomentumBurnResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return IronswornMomentumBurnResult(
      actionDie: meta['actionDie'] as int,
      challengeDice: (meta['challengeDice'] as List<dynamic>).cast<int>(),
      momentumValue: meta['momentumValue'] as int,
      statBonus: meta['statBonus'] as int? ?? 0,
      adds: meta['adds'] as int? ?? 0,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    final en = AppLocale.en.translations;
    final buffer = StringBuffer();
    buffer.writeln('Ironsworn Action Roll (Momentum Burn):');
    buffer.writeln('  Original: $actionDie + $statBonus + $adds = $originalActionScore → ${originalOutcome.label(en)}');
    buffer.writeln('  Momentum: $momentumValue → ${burnedOutcome.label(en)}');
    buffer.writeln('  Challenge: ${challengeDice[0]}, ${challengeDice[1]}${isMatch ? ' (Match!)' : ''}');
    if (wasUpgraded) {
      buffer.write('  UPGRADED: ${originalOutcome.label(en)} → ${burnedOutcome.label(en)}');
    }
    return buffer.toString();
  }
}
