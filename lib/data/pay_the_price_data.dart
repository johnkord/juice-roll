/// Static table data for Pay the Price generator.
/// Extracted from pay_the_price.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/payThePrice.i18n.json.
///
/// Reference: pay-the-price.md tables
library;

import '../i18n/strings.g.dart';

/// Consequences (d10) or, on a critical failure, major plot twists (d10).
List<String> payThePriceTable(Translations t, {required bool isMajorTwist}) =>
    isMajorTwist ? t.payThePrice.majorTwists : t.payThePrice.consequences;
