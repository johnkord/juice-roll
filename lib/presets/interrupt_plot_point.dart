import '../core/roll_engine.dart';

// Re-export result class for backward compatibility
export '../models/results/interrupt_plot_point_result.dart';

import '../models/results/interrupt_plot_point_result.dart';

/// Interrupt / Plot Point preset for the Juice Oracle.
/// Uses interrupt-plot-point.md for story interruptions.
class InterruptPlotPoint {
  final RollEngine _rollEngine;

  InterruptPlotPoint([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine();

  /// Generate an interrupt/plot point (2d10).
  /// The first die picks the category column, the second the event row.
  InterruptPlotPointResult generate() {
    final categoryRoll = _rollEngine.rollDie(10);
    final eventRoll = _rollEngine.rollDie(10);

    return InterruptPlotPointResult(
      categoryRoll: categoryRoll,
      eventRoll: eventRoll,
    );
  }
}
