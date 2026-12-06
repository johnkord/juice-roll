import '../roll_result.dart';
import '../../core/fate_dice_formatter.dart';
import '../../i18n/strings.g.dart';
import 'discover_meaning_result.dart';
import 'json_utils.dart';

/// Possible outcomes from an Expectation Check.
/// Based on the Expectation table from Juice instructions (page 55).
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum ExpectationOutcome {
  expectedIntensified, // ++
  expected, // +0
  nextMostExpected, // +- or -+
  favorable, // 0+
  modifiedIdea, // 00
  unfavorable, // 0-
  opposite, // -0
  oppositeIntensified, // --
}

extension ExpectationOutcomeDisplay on ExpectationOutcome {
  String label(Translations t) {
    final l = t.expectationCheck.outcomes.labels;
    return switch (this) {
      ExpectationOutcome.expectedIntensified => l.expectedIntensified,
      ExpectationOutcome.expected => l.expected,
      ExpectationOutcome.nextMostExpected => l.nextMostExpected,
      ExpectationOutcome.favorable => l.favorable,
      ExpectationOutcome.modifiedIdea => l.modifiedIdea,
      ExpectationOutcome.unfavorable => l.unfavorable,
      ExpectationOutcome.opposite => l.opposite,
      ExpectationOutcome.oppositeIntensified => l.oppositeIntensified,
    };
  }

  String description(Translations t) {
    final d = t.expectationCheck.outcomes.descriptions;
    return switch (this) {
      ExpectationOutcome.expectedIntensified => d.expectedIntensified,
      ExpectationOutcome.expected => d.expected,
      ExpectationOutcome.nextMostExpected => d.nextMostExpected,
      ExpectationOutcome.favorable => d.favorable,
      ExpectationOutcome.modifiedIdea => d.modifiedIdea,
      ExpectationOutcome.unfavorable => d.unfavorable,
      ExpectationOutcome.opposite => d.opposite,
      ExpectationOutcome.oppositeIntensified => d.oppositeIntensified,
    };
  }

  /// For NPC behavior interpretation
  String npcBehavior(Translations t) {
    final n = t.expectationCheck.outcomes.npcBehavior;
    return switch (this) {
      ExpectationOutcome.expectedIntensified => n.expectedIntensified,
      ExpectationOutcome.expected => n.expected,
      ExpectationOutcome.nextMostExpected => n.nextMostExpected,
      ExpectationOutcome.favorable => n.favorable,
      ExpectationOutcome.modifiedIdea => n.modifiedIdea,
      ExpectationOutcome.unfavorable => n.unfavorable,
      ExpectationOutcome.opposite => n.opposite,
      ExpectationOutcome.oppositeIntensified => n.oppositeIntensified,
    };
  }

  /// Whether this is context-dependent (favorable/unfavorable).
  bool get isContextual {
    return this == ExpectationOutcome.favorable ||
           this == ExpectationOutcome.unfavorable;
  }

  /// Whether this is the Modified Idea outcome.
  bool get isModifiedIdea {
    return this == ExpectationOutcome.modifiedIdea;
  }

  /// Get contextual guidance for outcomes that need player interpretation.
  String? guidance(Translations t) {
    final g = t.expectationCheck.outcomes.guidance;
    return switch (this) {
      ExpectationOutcome.favorable => g.favorable,
      ExpectationOutcome.unfavorable => g.unfavorable,
      ExpectationOutcome.modifiedIdea => g.modifiedIdea,
      _ => null,
    };
  }

  /// Get interpretation prompts for Modified Idea.
  List<String>? modifiedIdeaPrompts(Translations t) =>
      isModifiedIdea ? t.expectationCheck.outcomes.modifiedIdeaPrompts : null;
}

/// Result of an Expectation Check.
class ExpectationCheckResult extends RollResult {
  final List<int> fateDice;
  final int fateSum;
  final ExpectationOutcome outcome;

  /// Auto-rolled Modifier + Idea result when outcome is Modified Idea (O O)
  final DiscoverMeaningResult? meaningResult;

  /// Modifier + Idea text from sessions saved before the meaning roll was
  /// stored as a result. Shown as-is.
  final String? legacyMeaning;

  ExpectationCheckResult({
    required this.fateDice,
    required this.fateSum,
    required this.outcome,
    this.meaningResult,
    this.legacyMeaning,
    List<int> legacyMeaningDice = const [],
    DateTime? timestamp,
  }) : super(
          type: RollType.expectationCheck,
          description: AppLocale.en.translations.expectationCheck.results.title,
          diceResults: [
            ...fateDice,
            if (meaningResult != null) ...[
              meaningResult.adjectiveRoll,
              meaningResult.nounRoll
            ] else ...legacyMeaningDice,
          ],
          total: fateSum,
          interpretation: _summary(
              AppLocale.en.translations, outcome, meaningResult, legacyMeaning),
          timestamp: timestamp,
          metadata: {
            'fateDice': fateDice,
            'fateSum': fateSum,
            'outcome': outcome.name,
            if (meaningResult != null) 'meaningResult': meaningResult.toJson(),
            // English text is kept for older app versions reading this data.
            if (_meaningText(AppLocale.en.translations, meaningResult, legacyMeaning)
                case final meaning?)
              'meaning': meaning,
          },
        );

  @override
  String get className => 'ExpectationCheckResult';

  @override
  String title(Translations t) => t.expectationCheck.results.title;

  @override
  String summary(Translations t) =>
      _summary(t, outcome, meaningResult, legacyMeaning);

  static String? _meaningText(
    Translations t,
    DiscoverMeaningResult? meaningResult,
    String? legacyMeaning,
  ) =>
      meaningResult != null ? meaningResult.summary(t) : legacyMeaning;

  static String _summary(
    Translations t,
    ExpectationOutcome outcome,
    DiscoverMeaningResult? meaningResult,
    String? legacyMeaning,
  ) {
    final meaning = _meaningText(t, meaningResult, legacyMeaning);
    return meaning != null
        ? t.expectationCheck.results
            .withMeaning(outcome: outcome.label(t), meaning: meaning)
        : outcome.label(t);
  }

  factory ExpectationCheckResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final dice = (json['diceResults'] as List).cast<int>();
    final fateDice = (meta['fateDice'] as List?)?.cast<int>() ??
        dice.take(2).toList();
    final timestamp = DateTime.parse(json['timestamp'] as String);
    final outcome = ExpectationOutcome.values.firstWhere(
      (e) => e.name == meta['outcome'],
      orElse: () => ExpectationOutcome.expected,
    );
    final meaningJson = safeMap(meta['meaningResult']);
    final savedMeaning = meta['meaning'] as String?;
    DiscoverMeaningResult? meaning;
    if (meaningJson != null) {
      meaning = DiscoverMeaningResult.fromJson(meaningJson);
    } else if (dice case [0, 0, final adjective, final noun]
        when outcome.isModifiedIdea && savedMeaning != null) {
      final en = AppLocale.en.translations;
      if (adjective >= 1 &&
          adjective <= en.meaning.adjectives.length &&
          noun >= 1 &&
          noun <= en.meaning.nouns.length) {
        final candidate = DiscoverMeaningResult.fromRolls(adjective, noun,
            timestamp: timestamp);
        if (candidate.meaningText(en) == savedMeaning) meaning = candidate;
      }
    }
    return ExpectationCheckResult(
      fateDice: fateDice,
      fateSum: meta['fateSum'] as int? ?? json['total'] as int,
      outcome: outcome,
      meaningResult: meaning,
      legacyMeaning: meaning == null ? savedMeaning : null,
      legacyMeaningDice:
          meaning == null ? dice.skip(fateDice.length).toList() : const [],
      timestamp: timestamp,
    );
  }

  /// Get symbolic representation of the Fate dice.
  String get fateSymbols => FateDiceFormatter.diceToSymbols(fateDice);

  /// Whether this result has an auto-rolled meaning (for Modified Idea outcome)
  bool get hasMeaning => meaningResult != null;

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('Expectation Check:');
    buffer.writeln('  Dice: [$fateSymbols]');
    buffer.write('  Result: ${outcome.label(AppLocale.en.translations)}');
    if (meaningResult != null) {
      buffer.write('\n  Modifier + Idea: ${meaningResult!.meaningText(AppLocale.en.translations)}');
    }
    return buffer.toString();
  }
}
