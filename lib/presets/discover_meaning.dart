import '../core/roll_engine.dart';
import '../data/meaning_data.dart';

// Re-export result class for backward compatibility
export '../models/results/discover_meaning_result.dart';

import '../models/results/discover_meaning_result.dart';
import '../models/results/random_event_result.dart' show TableWord;

/// Discover Meaning preset for the Juice Oracle.
/// Generates two-word prompts for open interpretation.
/// Uses the Meaning Tables from meaning-name-generator.md.
class DiscoverMeaning {
  final RollEngine _rollEngine;

  DiscoverMeaning([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine();

  /// Generate a meaning phrase (Adjective + Noun).
  DiscoverMeaningResult generate() {
    final adjRoll = _rollEngine.rollDie(meaningRowCount);
    final nounRoll = _rollEngine.rollDie(meaningRowCount);

    return DiscoverMeaningResult(
      adjectiveRoll: adjRoll,
      adjectiveWord: TableWord(adjRoll),
      nounRoll: nounRoll,
      nounWord: TableWord(nounRoll),
    );
  }
}
