/// Static table data for Details generator.
/// Extracted from details.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/details.i18n.json.
/// This file keeps the emoji and English getters under the old names.
///
/// Reference: details.md tables
library;

import '../i18n/strings.g.dart';
import 'detail_guidance_data.dart';

/// Color emoji (for display), by color row.
const List<String> colorEmoji = [
  '⬛', // Black
  '🟫', // Brown
  '🟨', // Yellow
  '🟩', // Green
  '🟦', // Blue
  '🟥', // Red
  '🟪', // Violet
  '⬜', // Silver
  '🟨', // Gold
  '⬜', // White
];

// English until the quest generator is localized: it reads `Details.colors`.
List<String> get colors =>
    [for (final c in AppLocale.en.translations.details.colors) c.full];

// English tables below keep the old public names. Nothing outside the
// Details slice reads them today.
List<String> get properties => AppLocale.en.translations.details.properties;

List<String> get detailModifiers => [
      for (final m in DetailModifier.values) m.label(AppLocale.en.translations)
    ];

List<String> get histories => AppLocale.en.translations.details.histories;
