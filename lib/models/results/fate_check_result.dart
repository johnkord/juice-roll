import '../../core/fate_dice_formatter.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';
import 'random_event_result.dart';

/// Fate Check columns: how likely the player thinks a Yes is.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum Likelihood {
  unlikely,
  evenOdds,
  likely;

  String label(Translations t) {
    final l = t.fateCheck.likelihoods;
    return switch (this) {
      unlikely => l.unlikely,
      evenOdds => l.evenOdds,
      likely => l.likely,
    };
  }

  /// Reads a value saved by name, or by English label in sessions saved
  /// before likelihoods were stored by name.
  static Likelihood? parse({String? name, String? legacyLabel}) {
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

/// Special triggers from double blanks on Fate dice.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum SpecialTrigger {
  /// Something unexpected happens - roll on Random Event tables.
  /// Triggered when primary die is on the LEFT.
  /// Answer is "Yes But".
  randomEvent,

  /// Your assumption about the situation was wrong.
  /// Triggered when primary die is on the RIGHT.
  /// Re-examine what you thought was true.
  invalidAssumption,
}

extension SpecialTriggerDisplay on SpecialTrigger {
  String label(Translations t) {
    final l = t.fateCheck.triggers.labels;
    return switch (this) {
      SpecialTrigger.randomEvent => l.randomEvent,
      SpecialTrigger.invalidAssumption => l.invalidAssumption,
    };
  }

  String description(Translations t) {
    final d = t.fateCheck.triggers.descriptions;
    return switch (this) {
      SpecialTrigger.randomEvent => d.randomEvent,
      SpecialTrigger.invalidAssumption => d.invalidAssumption,
    };
  }

  /// Get contextual guidance for special triggers.
  String? guidance(Translations t) => switch (this) {
        SpecialTrigger.invalidAssumption =>
          t.fateCheck.triggers.invalidAssumptionGuidance,
        // Random Event has its own display with rolled results
        SpecialTrigger.randomEvent => null,
      };

  /// Get example interpretations for Invalid Assumption.
  /// Based on examples from Juice instructions.
  List<String>? examples(Translations t) => switch (this) {
        SpecialTrigger.invalidAssumption =>
          t.fateCheck.triggers.invalidAssumptionExamples,
        SpecialTrigger.randomEvent => null,
      };
}

/// Possible outcomes from a Fate Check.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum FateCheckOutcome {
  noAnd,
  noBecause,    // -0 result - "No" with a reason to discover
  no,           // Plain "No" (used in Likely/Unlikely columns)
  noBut,
  unfavorable,  // 0- result
  favorable,    // 0+ result
  yesBut,
  yes,          // Plain "Yes" (used in Likely/Unlikely columns)
  yesBecause,   // +0 result - "Yes" with a reason to discover
  yesAnd,
}

/// Extension to provide display text for outcomes.
extension FateCheckOutcomeDisplay on FateCheckOutcome {
  String label(Translations t) {
    final l = t.fateCheck.outcomes.labels;
    return switch (this) {
      FateCheckOutcome.noAnd => l.noAnd,
      FateCheckOutcome.noBecause => l.noBecause,
      FateCheckOutcome.no => l.no,
      FateCheckOutcome.noBut => l.noBut,
      FateCheckOutcome.unfavorable => l.unfavorable,
      FateCheckOutcome.favorable => l.favorable,
      FateCheckOutcome.yesBut => l.yesBut,
      FateCheckOutcome.yes => l.yes,
      FateCheckOutcome.yesBecause => l.yesBecause,
      FateCheckOutcome.yesAnd => l.yesAnd,
    };
  }

  String description(Translations t) {
    final d = t.fateCheck.outcomes.descriptions;
    return switch (this) {
      FateCheckOutcome.noAnd => d.noAnd,
      FateCheckOutcome.noBecause => d.noBecause,
      FateCheckOutcome.no => d.no,
      FateCheckOutcome.noBut => d.noBut,
      FateCheckOutcome.unfavorable => d.unfavorable,
      FateCheckOutcome.favorable => d.favorable,
      FateCheckOutcome.yesBut => d.yesBut,
      FateCheckOutcome.yes => d.yes,
      FateCheckOutcome.yesBecause => d.yesBecause,
      FateCheckOutcome.yesAnd => d.yesAnd,
    };
  }

  /// Get contextual guidance for outcomes that need player interpretation.
  /// Returns null for straightforward outcomes.
  String? guidance(Translations t) {
    final g = t.fateCheck.outcomes.guidance;
    return switch (this) {
      FateCheckOutcome.favorable => g.favorable,
      FateCheckOutcome.unfavorable => g.unfavorable,
      FateCheckOutcome.yesBecause => g.yesBecause,
      FateCheckOutcome.noBecause => g.noBecause,
      _ => null,
    };
  }

  /// Get example interpretations for outcomes that need interpretation.
  /// Based on examples from Juice instructions.
  List<String>? examples(Translations t) {
    final e = t.fateCheck.outcomes.examples;
    return switch (this) {
      FateCheckOutcome.favorable => e.favorable,
      FateCheckOutcome.unfavorable => e.unfavorable,
      FateCheckOutcome.yesBecause => e.yesBecause,
      FateCheckOutcome.noBecause => e.noBecause,
      _ => null,
    };
  }

  /// Whether this is fundamentally a "yes" answer.
  bool get isYes {
    return this == FateCheckOutcome.yesBut ||
           this == FateCheckOutcome.yes ||
           this == FateCheckOutcome.yesBecause ||
           this == FateCheckOutcome.yesAnd;
  }

  /// Whether this is fundamentally a "no" answer.
  bool get isNo {
    return this == FateCheckOutcome.noBut ||
           this == FateCheckOutcome.no ||
           this == FateCheckOutcome.noBecause ||
           this == FateCheckOutcome.noAnd;
  }

  /// Whether this is context-dependent (favorable/unfavorable).
  bool get isContextual {
    return this == FateCheckOutcome.favorable ||
           this == FateCheckOutcome.unfavorable;
  }

  /// Whether this is a "because" result requiring Intensity interpretation.
  bool get isBecause {
    return this == FateCheckOutcome.yesBecause ||
           this == FateCheckOutcome.noBecause;
  }

  /// Whether this outcome needs additional guidance (contextual or because).
  bool get needsGuidance {
    return isContextual || isBecause;
  }
}

/// Result of a Fate Check.
class FateCheckResult extends RollResult {
  final Likelihood likelihood;
  final List<int> fateDice;
  final int fateSum;
  final int intensity;
  final FateCheckOutcome outcome;
  final SpecialTrigger? specialTrigger;
  final bool primaryOnLeft;
  /// Auto-rolled Random Event result when Random Event is triggered (O O with primary on left)
  final RandomEventResult? randomEventResult;

  FateCheckResult({
    required this.likelihood,
    required this.fateDice,
    required this.fateSum,
    required this.intensity,
    required this.outcome,
    this.specialTrigger,
    this.primaryOnLeft = true,
    this.randomEventResult,
    DateTime? timestamp,
  }) : super(
          type: RollType.fateCheck,
          description: _title(AppLocale.en.translations, likelihood),
          diceResults: [
            ...fateDice,
            intensity,
            if (randomEventResult != null) ...[
              randomEventResult.focusRoll,
              randomEventResult.modifierRoll,
              randomEventResult.ideaRoll,
            ],
          ],
          total: fateSum,
          interpretation: _summary(AppLocale.en.translations, outcome,
              specialTrigger, randomEventResult),
          timestamp: timestamp,
          metadata: {
            'likelihoodId': likelihood.name,
            // English text is kept for older app versions reading this data.
            'likelihood': likelihood.label(AppLocale.en.translations),
            'fateDice': fateDice,
            'fateSum': fateSum,
            'intensity': intensity,
            'outcome': outcome.name,
            'specialTrigger': specialTrigger?.name,
            'primaryOnLeft': primaryOnLeft,
            if (randomEventResult != null) ...{
              'randomEventResult': randomEventResult.toJson(),
              'randomEvent': {
                'focus': randomEventResult.eventFocus
                    .label(AppLocale.en.translations),
                'focusRoll': randomEventResult.focusRoll,
                'modifier':
                    randomEventResult.modifierText(AppLocale.en.translations),
                'modifierRoll': randomEventResult.modifierRoll,
                'idea': randomEventResult.ideaText(AppLocale.en.translations),
                'ideaRoll': randomEventResult.ideaRoll,
                'ideaCategory':
                    randomEventResult.category.label(AppLocale.en.translations),
              },
            },
          },
        );

  @override
  String get className => 'FateCheckResult';

  @override
  String title(Translations t) => _title(t, likelihood);

  @override
  String summary(Translations t) =>
      _summary(t, outcome, specialTrigger, randomEventResult);

  factory FateCheckResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    RandomEventResult? randomEvent;
    final eventJson = safeMap(meta['randomEventResult']);
    if (eventJson != null) {
      randomEvent = RandomEventResult.fromJson(eventJson);
    } else if (meta['randomEvent'] != null) {
      final re = requireMap(meta['randomEvent'], 'randomEvent');
      randomEvent = RandomEventResult.fromEnglish(
        focus: re['focus'] as String,
        focusRoll: re['focusRoll'] as int? ?? 0,
        modifier: re['modifier'] as String,
        modifierRoll: re['modifierRoll'] as int? ?? 0,
        idea: re['idea'] as String,
        ideaRoll: re['ideaRoll'] as int? ?? 0,
        ideaCategory: re['ideaCategory'] as String?,
      );
    }

    return FateCheckResult(
      likelihood: Likelihood.parse(
            name: meta['likelihoodId'] as String?,
            legacyLabel: meta['likelihood'] as String?,
          ) ??
          Likelihood.evenOdds,
      fateDice: (meta['fateDice'] as List<dynamic>).cast<int>(),
      fateSum: meta['fateSum'] as int,
      intensity: meta['intensity'] as int,
      outcome: FateCheckOutcome.values.byName(meta['outcome'] as String),
      specialTrigger: meta['specialTrigger'] != null
          ? SpecialTrigger.values.byName(meta['specialTrigger'] as String)
          : null,
      primaryOnLeft: meta['primaryOnLeft'] as bool? ?? true,
      randomEventResult: randomEvent,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String _title(Translations t, Likelihood likelihood) =>
      t.fateCheck.results.title(likelihood: likelihood.label(t));

  static String _summary(
    Translations t,
    FateCheckOutcome outcome,
    SpecialTrigger? trigger,
    RandomEventResult? randomEvent,
  ) {
    final parts = <String>[
      outcome.label(t),
      if (trigger != null) trigger.label(t),
      if (randomEvent?.summary(t) case final event?) event,
    ];
    return parts.reduce(
        (first, second) => t.fateCheck.results.join(first: first, second: second));
  }

  /// Get symbolic representation of the Fate dice.
  String get fateSymbols => FateDiceFormatter.diceToSymbols(fateDice);

  /// Whether this result triggered a special event.
  bool get hasSpecialTrigger => specialTrigger != null;

  /// Whether this result has an auto-rolled random event.
  bool get hasRandomEvent => randomEventResult != null;

  /// Intensity description based on the d6 value.
  /// Uses the "six M's" from design doc: Minimal, Minor, Mundane, Moderate, Major, Maximum
  String intensityDescription(Translations t) {
    final intensities = t.fateCheck.intensities;
    if (intensity < 1 || intensity > intensities.length) {
      return t.fateCheck.intensityUnknown;
    }
    return intensities[intensity - 1];
  }

  /// Example reason for a "because" answer at this intensity, or null.
  String? becauseExample(Translations t) => _intensityRow(t.fateCheck.becauseExamples);

  /// Narrative prompt for a "because" answer at this intensity, or null.
  String? becausePrompt(Translations t) => _intensityRow(t.fateCheck.becausePrompts);

  String? _intensityRow(List<String> table) =>
      intensity >= 1 && intensity <= table.length ? table[intensity - 1] : null;

  @override
  String toString() {
    final en = AppLocale.en.translations;
    final buffer = StringBuffer();
    buffer.writeln('Fate Check (${likelihood.label(en)}):');
    buffer.writeln('  Fate: [$fateSymbols] = $fateSum');
    buffer.writeln('  Intensity: $intensity (${intensityDescription(en)})');
    buffer.write('  Result: ${outcome.label(en)}');
    if (specialTrigger != null) {
      buffer.write(' + ${specialTrigger!.label(en)}');
    }
    if (randomEventResult != null) {
      buffer.write('\n  Random Event: ${randomEventResult!.summary(en)}');
    }
    return buffer.toString();
  }
}
