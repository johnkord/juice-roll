/// Static table data for Interrupt/Plot Point generator.
/// Extracted from interrupt_plot_point.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/plotPoint.i18n.json.
///
/// Reference: interrupt-plot-point.md tables
library;

import '../i18n/strings.g.dart';

/// Interrupt / Plot Point columns. The first d10 picks one:
/// 1-2 action, 3-4 tension, 5-6 mystery, 7-8 social, 9-0 personal.
enum InterruptCategory {
  action,
  tension,
  mystery,
  social,
  personal;

  /// Category for a d10 roll (1-10).
  static InterruptCategory fromRoll(int roll) => values[(roll - 1) ~/ 2];

  String label(Translations t) {
    final c = t.plotPoint.categories;
    return switch (this) {
      action => c.action,
      tension => c.tension,
      mystery => c.mystery,
      social => c.social,
      personal => c.personal,
    };
  }

  /// Events of this column, d10 rows 1-10.
  List<String> events(Translations t) {
    final e = t.plotPoint.events;
    return switch (this) {
      action => e.action,
      tension => e.tension,
      mystery => e.mystery,
      social => e.social,
      personal => e.personal,
    };
  }
}
