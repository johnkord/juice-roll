import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:juice_roll/i18n/strings.g.dart';

/// A seeded random for reproducible tests.
class SeededRandom implements Random {
  int _seed;

  SeededRandom(this._seed);

  @override
  int nextInt(int max) {
    _seed = (_seed * 1103515245 + 12345) & 0x7fffffff;
    return _seed % max;
  }

  @override
  double nextDouble() => nextInt(1 << 32) / (1 << 32);

  @override
  bool nextBool() => nextInt(2) == 1;
}

/// Wraps a test app so widgets can read translations via `context.t`.
///
/// In the app, Flutter's localization delegates load date formats.
/// Test apps skip them, so load them here.
Widget withTranslations(Widget app) {
  initializeDateFormatting();
  return TranslationProvider(child: app);
}
