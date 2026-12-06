import '../core/roll_engine.dart';
import '../data/name_generator_data.dart' as data;
import '../data/name_generator_data.dart' show NameSyllable;

// Re-export result class and enums for backward compatibility
export '../models/results/name_result.dart';
export '../data/name_generator_data.dart' show NameSyllable;

import '../models/results/name_result.dart';

/// Name Generator preset for the Juice Oracle.
/// Generates fantasy names using d20 syllable tables.
/// 
/// Based on Juice instructions (pages 61-64).
/// 
/// **Simple Method**: Roll 3d20 on columns 1, 2, 3 for a random name.
/// Alternatively, roll on column 1 three times for a similar effect.
/// 
/// **Pattern Method**: Roll 1d20 to select a pattern, then follow it.
/// - Roll with disadvantage (@-) on the pattern roll for masculine names
/// - Roll with advantage (@+) on the pattern roll for feminine names
/// - The pattern itself determines which columns/modifiers to use
/// 
/// Column 1, rows 1-5: Use vowels (a,e,i,o,u) at start, or consonant pairs mid/end.
/// Column 3, rows 1-10: Masculine endings; rows 11-20: Feminine endings.
class NameGenerator {
  final RollEngine _rollEngine;

  /// Pattern definitions from the instructions
  static List<String> get patterns => data.patterns;

  /// Syllable columns of a pattern, in order.
  static List<int> patternColumns(String pattern) =>
      data.patternColumns(pattern);

  NameGenerator([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine();

  // ============================================================
  // SIMPLE METHOD - Roll 3d20 on columns 1, 2, 3
  // ============================================================

  /// Generate a random name using the Simple Method (3d20).
  /// Rolls on columns 1, 2, and 3 for a straightforward random name.
  NameResult generate() {
    final roll1 = _rollEngine.rollDie(20);
    final roll2 = _rollEngine.rollDie(20);
    final roll3 = _rollEngine.rollDie(20);

    return _buildSimpleResult(roll1, roll2, roll3);
  }

  /// Generate a name using only Column 1 (3 times).
  /// Alternative simple method from the instructions.
  NameResult generateColumn1Only() {
    final roll1 = _rollEngine.rollDie(20);
    final roll2 = _rollEngine.rollDie(20);
    final roll3 = _rollEngine.rollDie(20);

    return _buildColumn1Result(roll1, roll2, roll3);
  }

  NameResult _buildSimpleResult(int roll1, int roll2, int roll3) {
    return NameResult.fromParts(
      rolls: [roll1, roll2, roll3],
      parts: [
        (column: 1, row: roll1),
        (column: 2, row: roll2),
        (column: 3, row: roll3),
      ],
      style: NameStyle.neutral,
      method: NameMethod.simple,
    );
  }

  NameResult _buildColumn1Result(int roll1, int roll2, int roll3) {
    // Second and third syllables use the consonant form of rows 1-5,
    // see nameSyllableText.
    return NameResult.fromParts(
      rolls: [roll1, roll2, roll3],
      parts: [
        (column: 1, row: roll1),
        (column: 1, row: roll2),
        (column: 1, row: roll3),
      ],
      style: NameStyle.neutral,
      method: NameMethod.column1,
    );
  }

  // ============================================================
  // PATTERN METHOD - Roll 1d20 for pattern, then follow it
  // ============================================================

  /// Generate a name using the Pattern Method (neutral).
  /// Rolls 1d20 to select a pattern, then follows it.
  NameResult generatePatternNeutral() {
    final patternRoll = _rollEngine.rollDie(20);
    return _generateFromPattern(patternRoll, NameStyle.neutral);
  }

  /// Generate a name with masculine tendency using Pattern Method.
  /// Uses disadvantage (@-) on the pattern roll, which skews toward
  /// patterns that produce more masculine-sounding names.
  NameResult generateMasculine() {
    final result = _rollEngine.rollWithDisadvantage(1, 20);
    return _generateFromPattern(result.chosenSum, NameStyle.masculine);
  }

  /// Generate a name with feminine tendency using Pattern Method.
  /// Uses advantage (@+) on the pattern roll, which skews toward
  /// patterns that produce more feminine-sounding names.
  NameResult generateFeminine() {
    final result = _rollEngine.rollWithAdvantage(1, 20);
    return _generateFromPattern(result.chosenSum, NameStyle.feminine);
  }

  /// Internal method to generate a name from a pattern roll.
  /// The pattern determines which columns to use and whether to add suffixes.
  /// Patterns: 12o, 12, 23-, 123-o, 123-, 111, 123, 12a, 12i, 23-a, 23-i, 23+, 123-a, 123-i, 123+
  NameResult _generateFromPattern(int patternRoll, NameStyle style) {
    final pattern = patterns[patternRoll.clamp(1, 20) - 1];
    final rolls = <int>[patternRoll]; // Include the pattern roll
    final parts = <NameSyllable>[];

    // Parse pattern and roll a syllable per column digit
    for (int i = 0; i < pattern.length; i++) {
      final char = pattern[i];
      if (char == '1' || char == '2') {
        final roll = _rollEngine.rollDie(20);
        rolls.add(roll);
        parts.add((column: int.parse(char), row: roll));
      } else if (char == '3') {
        // Check for +/- modifier
        final hasPlus = i + 1 < pattern.length && pattern[i + 1] == '+';
        final hasMinus = i + 1 < pattern.length && pattern[i + 1] == '-';
        int roll;
        if (hasPlus) {
          roll = _rollEngine.rollDie(10) + 10; // 11-20 (feminine)
          i++; // skip the +
        } else if (hasMinus) {
          roll = _rollEngine.rollDie(10); // 1-10 (masculine)
          i++; // skip the -
        } else {
          roll = _rollEngine.rollDie(20);
        }
        rolls.add(roll);
        parts.add((column: 3, row: roll));
      }
    }

    return NameResult.fromParts(
      rolls: rolls,
      parts: parts,
      style: style,
      method: NameMethod.pattern,
      pattern: pattern,
    );
  }
}
