/// Static table data for Name Generator.
/// Extracted from name_generator.dart to separate data from logic.
///
/// Syllables live in lib/i18n/<locale>/names.i18n.json, so a locale can
/// transliterate them. This file keeps the patterns that drive the rolls.
///
/// Reference: meaning-name-generator.md tables (pages 61-64)
library;

import '../i18n/strings.g.dart';

/// One syllable of a generated name: syllable table column (1-3) and
/// row (1-20).
typedef NameSyllable = ({int column, int row});

/// Text of a syllable.
///
/// Column 1 rows 1-5 are vowels at the start of a name, and consonant pairs
/// ((f)a, (p)e, (v)i, (n)o, (s)u) anywhere else.
String nameSyllableText(Translations t, NameSyllable syllable,
    {required bool isFirst}) {
  final s = t.names.syllables;
  final index = syllable.row - 1;
  return switch (syllable.column) {
    1 when !isFirst && syllable.row <= 5 => s.column1Alt[index],
    1 => s.column1[index],
    2 => s.column2[index],
    _ => s.column3[index],
  };
}

/// Text of a pattern suffix ('o', 'a' or 'i').
String nameSuffixText(Translations t, String suffix) => switch (suffix) {
      'o' => t.names.suffixes.o,
      'a' => t.names.suffixes.a,
      'i' => t.names.suffixes.i,
      _ => suffix,
    };

/// Pattern definitions from the instructions.
/// Digits are syllable columns, '-'/'+' limit column 3 to rows 1-10 / 11-20,
/// and a trailing 'o', 'a' or 'i' is a suffix.
const List<String> patterns = [
  '12o',    // 1
  '12',     // 2
  '12',     // 3
  '23-o',   // 4
  '23-',    // 5
  '23-',    // 6
  '123-o',  // 7
  '123-',   // 8
  '123-',   // 9
  '111',    // 10
  '111',    // 11
  '123',    // 12
  '12a',    // 13
  '12i',    // 14
  '23-a',   // 15
  '23-i',   // 16
  '23+',    // 17
  '123-a',  // 18
  '123-i',  // 19
  '123+',   // 20
];

/// Syllable columns of a pattern, in order.
List<int> patternColumns(String pattern) => [
      for (final char in pattern.split(''))
        if (char == '1' || char == '2' || char == '3') int.parse(char),
    ];

/// Suffix of a pattern, or null.
String? patternSuffix(String pattern) {
  for (final char in ['o', 'a', 'i']) {
    if (pattern.contains(char)) return char;
  }
  return null;
}
