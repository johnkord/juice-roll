import '../../data/name_generator_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';

/// Name style/tendency.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum NameStyle {
  neutral,
  masculine,
  feminine;

  String label(Translations t) => switch (this) {
        neutral => t.names.styles.neutral,
        masculine => t.names.styles.masculine,
        feminine => t.names.styles.feminine,
      };
}

/// The method used to generate the name.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum NameMethod {
  simple, // 3d20 on columns 1, 2, 3
  column1, // 3d20 on column 1 only
  pattern; // Roll pattern, then follow it

  String label(Translations t) => switch (this) {
        simple => t.names.methods.simple,
        column1 => t.names.methods.column1,
        pattern => t.names.methods.pattern,
      };
}

/// Result of name generation.
class NameResult extends RollResult {
  final List<int> rolls;

  /// Syllables in English, or as stored by sessions saved before names were
  /// built from table rows.
  final List<String> syllables;

  /// The name in English, or as stored by sessions saved before names were
  /// built from table rows.
  final String name;
  final NameStyle style;
  final NameMethod method;
  final String? pattern;

  /// Table rows the name is built from. Null when only the text is known,
  /// e.g. names kept as text by other results.
  final List<NameSyllable>? parts;

  NameResult({
    required this.rolls,
    required this.syllables,
    required this.name,
    required this.style,
    required this.method,
    this.pattern,
    this.parts,
    List<int>? syllableRolls,
    DateTime? timestamp,
  }) : super(
          type: RollType.nameGenerator,
          description: _titleFor(AppLocale.en.translations, style, method, pattern),
          diceResults: syllableRolls ?? rolls,
          total: rolls.reduce((a, b) => a + b),
          interpretation: name,
          timestamp: timestamp,
          metadata: {
            if (parts != null)
              'parts': [
                for (final part in parts)
                  {'column': part.column, 'row': part.row},
              ],
            'style': style.name,
            'method': method.name,
            if (pattern != null) 'pattern': pattern,
            // English text is kept for older app versions reading this data.
            'syllables': syllables,
            'name': name,
          },
        );

  /// Builds a name from table rows. The text follows the current language.
  factory NameResult.fromParts({
    required List<int> rolls,
    required List<NameSyllable> parts,
    required NameStyle style,
    required NameMethod method,
    String? pattern,
    DateTime? timestamp,
  }) {
    final en = AppLocale.en.translations;
    return NameResult(
      rolls: rolls,
      syllables: _syllableTexts(en, parts),
      name: _nameText(en, parts, pattern),
      style: style,
      method: method,
      pattern: pattern,
      parts: parts,
      timestamp: timestamp,
    );
  }

  factory NameResult.fromLegacySimple({
    required List<int> rolls,
    required String name,
    required DateTime timestamp,
  }) {
    final parts = _legacyParts(NameMethod.simple, null, rolls, name);
    return NameResult(
      rolls: rolls,
      syllables: parts == null
          ? [name]
          : _syllableTexts(AppLocale.en.translations, parts),
      name: name,
      style: NameStyle.neutral,
      method: NameMethod.simple,
      parts: parts,
      timestamp: timestamp,
    );
  }

  @override
  String get className => 'NameResult';

  @override
  String title(Translations t) => _titleFor(t, style, method, pattern);

  @override
  String summary(Translations t) => nameText(t);

  /// The name in the current language's syllables.
  String nameText(Translations t) {
    final p = parts;
    return p == null ? name : _nameText(t, p, pattern);
  }

  /// Syllables in the current language.
  List<String> syllableTexts(Translations t) {
    final p = parts;
    return p == null ? syllables : _syllableTexts(t, p);
  }

  /// Suffix in the current language, or null.
  String? suffixText(Translations t) {
    final suffix = pattern == null ? null : patternSuffix(pattern!);
    return suffix == null ? null : nameSuffixText(t, suffix);
  }

  static List<String> _syllableTexts(Translations t, List<NameSyllable> parts) => [
        for (var i = 0; i < parts.length; i++)
          nameSyllableText(t, parts[i], isFirst: i == 0),
      ];

  static String _nameText(
      Translations t, List<NameSyllable> parts, String? pattern) {
    final suffix = pattern == null ? null : patternSuffix(pattern);
    final name = _syllableTexts(t, parts).join() +
        (suffix == null ? '' : nameSuffixText(t, suffix));
    if (name.isEmpty) return name;
    return name[0].toUpperCase() + name.substring(1).toLowerCase();
  }

  factory NameResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final syllables = (meta['syllables'] as List).cast<String>();
    final name = meta['name'] as String;
    final method = NameMethod.values.firstWhere(
      (m) => m.name == meta['method'],
      orElse: () => NameMethod.simple,
    );
    final pattern = meta['pattern'] as String?;
    return NameResult(
      rolls: diceResults,
      syllables: syllables,
      name: name,
      style: NameStyle.values.firstWhere(
        (s) => s.name == meta['style'],
        orElse: () => NameStyle.neutral,
      ),
      method: method,
      pattern: pattern,
      parts: _readParts(meta['parts']) ??
          _legacyParts(method, pattern, diceResults, name),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static List<NameSyllable>? _readParts(Object? json) {
    if (json is! List) return null;
    return [
      for (final part in json.whereType<Map>())
        (column: part['column'] as int, row: part['row'] as int),
    ];
  }

  /// Recovers the rows of a name saved before rows were stored, from its
  /// dice. Returns null unless they rebuild the saved English name.
  static List<NameSyllable>? _legacyParts(
    NameMethod method,
    String? pattern,
    List<int> dice,
    String name,
  ) {
    final (columns, rows) = switch (method) {
      NameMethod.simple => ([1, 2, 3], dice),
      NameMethod.column1 => ([1, 1, 1], dice),
      NameMethod.pattern => pattern == null
          ? (const <int>[], const <int>[])
          : (patternColumns(pattern), dice.skip(1).toList()),
    };
    if (columns.isEmpty || columns.length != rows.length) return null;
    if (rows.any((row) => row < 1 || row > 20)) return null;
    final parts = [
      for (var i = 0; i < columns.length; i++)
        (column: columns[i], row: rows[i]),
    ];
    final en = AppLocale.en.translations;
    return _nameText(en, parts, pattern) == name ? parts : null;
  }

  static String _titleFor(
      Translations t, NameStyle style, NameMethod method, String? pattern) {
    if (method == NameMethod.pattern && pattern != null) {
      return t.names.results.patternTitle(style: style.label(t), pattern: pattern);
    }
    return t.names.results.title(method: method.label(t));
  }

  @override
  String toString() =>
      'Name: $name (${method.name}${style != NameStyle.neutral ? ', ${style.name}' : ''})';
}
