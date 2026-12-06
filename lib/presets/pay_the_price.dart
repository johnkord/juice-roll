import '../core/roll_engine.dart';

// Re-export result class for backward compatibility
export '../models/results/pay_the_price_result.dart';

import '../models/results/pay_the_price_result.dart';

/// Pay the Price preset for the Juice Oracle.
/// Determines consequences on failure using pay-the-price.md.
class PayThePrice {
  final RollEngine _rollEngine;

  PayThePrice([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine();

  /// Roll for a standard consequence.
  PayThePriceResult rollConsequence() {
    return PayThePriceResult(
      isMajorTwist: false,
      roll: _rollEngine.rollDie(10),
    );
  }

  /// Roll for a major plot twist (critical failure).
  PayThePriceResult rollMajorTwist() {
    return PayThePriceResult(
      isMajorTwist: true,
      roll: _rollEngine.rollDie(10),
    );
  }

  /// Roll with automatic major twist on doubles or critical.
  /// Pass the skill check dice to determine if it was a critical fail.
  PayThePriceResult rollWithCriticalCheck({bool isCriticalFail = false}) {
    if (isCriticalFail) {
      return rollMajorTwist();
    }
    return rollConsequence();
  }
}
