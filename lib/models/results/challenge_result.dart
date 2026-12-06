import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';

/// Advantage type for skewing rolls.
enum DcSkew {
  none,
  advantage,    // Easy - lower DC
  disadvantage, // Hard - higher DC
}

/// Type of challenge.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum ChallengeType {
  physical,
  mental;

  String label(Translations t) => switch (this) {
        physical => t.challenge.types.physical,
        mental => t.challenge.types.mental,
      };

  /// Skill column of this type, d10 rows in roll order.
  List<String> skills(Translations t) => switch (this) {
        physical => t.challenge.physicalSkills,
        mental => t.challenge.mentalSkills,
      };

  /// Skill on a 1-based [row] of this type's column.
  String skill(Translations t, int row) => skills(t)[row - 1];

  /// Title of a single-skill roll of this type.
  String title(Translations t) => switch (this) {
        physical => t.challenge.results.physicalTitle,
        mental => t.challenge.results.mentalTitle,
      };
}

/// How a DC was rolled.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DcMethod {
  random('1d10'),
  easy('1d10@+'),
  hard('1d10@-'),
  balanced('1d100');

  const DcMethod(this.dice);

  /// Dice notation, untranslated.
  final String dice;

  /// Method name without dice, e.g. "Easy".
  String shortLabel(Translations t) => switch (this) {
        random => t.challenge.dcMethods.random,
        easy => t.challenge.dcMethods.easy,
        hard => t.challenge.dcMethods.hard,
        balanced => t.challenge.dcMethods.balanced,
      };

  /// Method with its dice, e.g. "Easy (1d10@+)".
  String label(Translations t) =>
      t.challenge.results.dcMethod(method: shortLabel(t), dice: dice);

  /// Reads a value saved by name, or by English label in sessions saved
  /// before methods were stored by name.
  static DcMethod? parse({String? name, String? legacyLabel}) {
    for (final value in values) {
      if (value.name == name) return value;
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

String _fullSummary(Translations t, int physicalRoll, int physicalDc,
        int mentalRoll, int mentalDc) =>
    t.challenge.results.full(
      physical: ChallengeType.physical.skill(t, physicalRoll),
      physicalDc: physicalDc,
      mental: ChallengeType.mental.skill(t, mentalRoll),
      mentalDc: mentalDc,
    );

/// Result of a Full Challenge roll (both physical and mental with independent DCs).
/// Core challenge mechanic: PC must pass ONE of these, otherwise Pay The Price.
///
/// Per the Challenge Procedure:
/// - Each challenge has its own DC (not shared)
/// - One physical, one mental = two different paths forward
/// - Failing one may lock out the other option
/// - The difficulty of the challenge indicates the risk vs reward
class FullChallengeResult extends RollResult {
  /// d10 roll, also the row in the physical skill column.
  final int physicalRoll;
  final int physicalDc;

  /// d10 roll, also the row in the mental skill column.
  final int mentalRoll;
  final int mentalDc;
  final DcMethod dcMethod;

  FullChallengeResult({
    required this.physicalRoll,
    required this.physicalDc,
    required this.mentalRoll,
    required this.mentalDc,
    required this.dcMethod,
    DateTime? timestamp,
  }) : super(
          type: RollType.challenge,
          description: AppLocale.en.translations.challenge.results.fullTitle,
          diceResults: [physicalRoll, mentalRoll],
          total: physicalDc + mentalDc,
          interpretation: _fullSummary(AppLocale.en.translations, physicalRoll,
              physicalDc, mentalRoll, mentalDc),
          timestamp: timestamp,
          metadata: {
            'physicalRoll': physicalRoll,
            'physicalDc': physicalDc,
            'mentalRoll': mentalRoll,
            'mentalDc': mentalDc,
            'dcMethodId': dcMethod.name,
            // English text is kept for older app versions reading this data.
            'physicalSkill': ChallengeType.physical
                .skill(AppLocale.en.translations, physicalRoll),
            'mentalSkill':
                ChallengeType.mental.skill(AppLocale.en.translations, mentalRoll),
            'dcMethod': dcMethod.label(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'FullChallengeResult';

  @override
  String title(Translations t) => t.challenge.results.fullTitle;

  @override
  String summary(Translations t) =>
      _fullSummary(t, physicalRoll, physicalDc, mentalRoll, mentalDc);

  String physicalSkillName(Translations t) =>
      ChallengeType.physical.skill(t, physicalRoll);

  String mentalSkillName(Translations t) =>
      ChallengeType.mental.skill(t, mentalRoll);

  // English until the Wilderness follow-up switches to physicalSkillName(t).
  String get physicalSkill => physicalSkillName(AppLocale.en.translations);

  // English until the Wilderness follow-up switches to mentalSkillName(t).
  String get mentalSkill => mentalSkillName(AppLocale.en.translations);

  factory FullChallengeResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final en = AppLocale.en.translations.challenge;
    return FullChallengeResult(
      physicalRoll: meta['physicalRoll'] as int? ??
          legacyRow(en.physicalSkills, meta['physicalSkill']) ??
          diceResults[0],
      physicalDc: meta['physicalDc'] as int,
      mentalRoll: meta['mentalRoll'] as int? ??
          legacyRow(en.mentalSkills, meta['mentalSkill']) ??
          diceResults[1],
      mentalDc: meta['mentalDc'] as int,
      dcMethod: DcMethod.parse(
            name: meta['dcMethodId'] as String?,
            legacyLabel: meta['dcMethod'] as String?,
          ) ??
          DcMethod.random,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      'Challenge: $physicalSkill (DC $physicalDc) or $mentalSkill (DC $mentalDc) via ${dcMethod.label(AppLocale.en.translations)}';
}

/// Result of a DC roll.
class DcResult extends RollResult {
  final int roll;
  final int dc;
  final DcMethod method;

  DcResult({
    required this.roll,
    required this.dc,
    required this.method,
    DateTime? timestamp,
  }) : super(
          type: RollType.challenge,
          description: AppLocale.en.translations.challenge.results.dcTitle,
          diceResults: [roll],
          total: dc,
          interpretation: _summary(AppLocale.en.translations, dc, method),
          timestamp: timestamp,
          metadata: {
            'roll': roll,
            'dc': dc,
            'methodId': method.name,
            // English text is kept for older app versions reading this data.
            'method': method.label(AppLocale.en.translations),
          },
        );

  static String _summary(Translations t, int dc, DcMethod method) =>
      t.challenge.results.dcWithMethod(dc: dc, method: method.label(t));

  @override
  String get className => 'DcResult';

  @override
  String title(Translations t) => t.challenge.results.dcTitle;

  @override
  String summary(Translations t) => _summary(t, dc, method);

  factory DcResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return DcResult(
      roll: meta['roll'] as int,
      dc: meta['dc'] as int,
      method: DcMethod.parse(
            name: meta['methodId'] as String?,
            legacyLabel: meta['method'] as String?,
          ) ??
          DcMethod.random,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'DC $dc (${method.label(AppLocale.en.translations)})';
}

/// Result of a Quick DC roll.
class QuickDcResult extends RollResult {
  final List<int> dice;
  final int rawSum;
  final int dc;

  QuickDcResult({
    required this.dice,
    required this.rawSum,
    required this.dc,
    DateTime? timestamp,
  }) : super(
          type: RollType.challenge,
          description: AppLocale.en.translations.challenge.results.quickDcTitle,
          diceResults: dice,
          total: dc,
          interpretation: AppLocale.en.translations.challenge.results.dc(dc: dc),
          timestamp: timestamp,
          metadata: {
            'dice': dice,
            'rawSum': rawSum,
            'dc': dc,
          },
        );

  @override
  String get className => 'QuickDcResult';

  @override
  String title(Translations t) => t.challenge.results.quickDcTitle;

  @override
  String summary(Translations t) => t.challenge.results.dc(dc: dc);

  factory QuickDcResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return QuickDcResult(
      dice: (meta['dice'] as List?)?.cast<int>() ?? diceResults,
      rawSum: meta['rawSum'] as int,
      dc: meta['dc'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Quick DC: $dc (${dice.join('+')}+6)';
}

/// Result of a challenge skill roll.
class ChallengeSkillResult extends RollResult {
  final ChallengeType challengeType;

  /// d10 roll, also the row in the skill column of [challengeType].
  final int roll;
  final int suggestedDc;

  ChallengeSkillResult({
    required this.challengeType,
    required this.roll,
    required this.suggestedDc,
    DateTime? timestamp,
  }) : super(
          type: RollType.challenge,
          description: challengeType.title(AppLocale.en.translations),
          diceResults: [roll],
          total: roll,
          interpretation: AppLocale.en.translations.challenge.results.skill(
            skill: challengeType.skill(AppLocale.en.translations, roll),
            dc: suggestedDc,
          ),
          timestamp: timestamp,
          metadata: {
            'challengeType': challengeType.name,
            'roll': roll,
            // English text is kept for older app versions reading this data.
            'skill': challengeType.skill(AppLocale.en.translations, roll),
            'suggestedDc': suggestedDc,
          },
        );

  @override
  String get className => 'ChallengeSkillResult';

  @override
  String title(Translations t) => challengeType.title(t);

  @override
  String summary(Translations t) =>
      t.challenge.results.skill(skill: skillName(t), dc: suggestedDc);

  String skillName(Translations t) => challengeType.skill(t, roll);

  factory ChallengeSkillResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final challengeType = ChallengeType.values.firstWhere(
      (e) => e.name == (meta['challengeType'] as String),
      orElse: () => ChallengeType.physical,
    );
    return ChallengeSkillResult(
      challengeType: challengeType,
      roll: meta['roll'] as int? ??
          legacyRow(challengeType.skills(AppLocale.en.translations),
              meta['skill']) ??
          (json['diceResults'] as List).first as int,
      suggestedDc: meta['suggestedDc'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() =>
      '${challengeType.title(AppLocale.en.translations)}: ${skillName(AppLocale.en.translations)} (DC $suggestedDc)';
}

/// Result of a percentage chance roll.
class PercentageChanceResult extends RollResult {
  final int roll;
  final int minPercent;
  final int maxPercent;
  final int percent;

  PercentageChanceResult({
    required this.roll,
    required this.minPercent,
    required this.maxPercent,
    required this.percent,
  }) : super(
          type: RollType.challenge,
          description: AppLocale.en.translations.challenge.results.percentTitle,
          diceResults: [roll],
          total: percent,
          interpretation: AppLocale.en.translations.challenge.results
              .percentRange(min: minPercent, max: maxPercent),
          metadata: {
            'roll': roll,
            'minPercent': minPercent,
            'maxPercent': maxPercent,
            'percent': percent,
          },
        );

  @override
  String title(Translations t) => t.challenge.results.percentTitle;

  @override
  String summary(Translations t) =>
      t.challenge.results.percentRange(min: minPercent, max: maxPercent);

  /// Get a readable description of the chance.
  String chanceLabel(Translations t) {
    final c = t.challenge.chances;
    if (percent <= 5) return c.veryUnlikely;
    if (percent <= 20) return c.unlikely;
    if (percent <= 40) return c.possible;
    if (percent <= 60) return c.evenOdds;
    if (percent <= 80) return c.likely;
    if (percent <= 95) return c.veryLikely;
    return c.almostCertain;
  }

  @override
  String toString() =>
      '% Chance: $minPercent-$maxPercent% (${chanceLabel(AppLocale.en.translations)})';

  @override
  String get className => 'PercentageChanceResult';

  /// Serialization - keep in sync with fromJson below.
  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'metadata': {
      'roll': roll,
      'minPercent': minPercent,
      'maxPercent': maxPercent,
      'percent': percent,
    },
  };

  /// Deserialization - keep in sync with toJson above.
  factory PercentageChanceResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return PercentageChanceResult(
      roll: meta['roll'] as int,
      minPercent: meta['minPercent'] as int,
      maxPercent: meta['maxPercent'] as int,
      percent: meta['percent'] as int,
    );
  }
}
