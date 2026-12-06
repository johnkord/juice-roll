import '../../data/monster_encounter_data.dart' as data;
import '../../i18n/strings.g.dart';
import '../roll_result.dart';

/// Difficulty levels for monster encounters
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum MonsterDifficulty {
  easy,    // 1-4 on d10
  medium,  // 5-8 on d10
  hard,    // 9-0 on d10
  boss;    // Doubles only

  /// Column of this difficulty in the monster table.
  int get column => switch (this) {
        easy => 1,
        medium => 2,
        hard => 3,
        boss => 4,
      };

  String label(Translations t) {
    final d = t.monster.difficulties;
    return switch (this) {
      easy => d.easy,
      medium => d.medium,
      hard => d.hard,
      boss => d.boss,
    };
  }
}

/// Represents a single monster type with its count in an encounter
class MonsterCount {
  /// Row (0-11) and column (1-3) of the monster table.
  final int row;

  /// Null for old sessions whose monster wasn't found in the table.
  final int? column;
  final int count;
  final String skewSymbol; // '+', '-', or ''

  /// Name from old sessions whose monster wasn't found in the table.
  /// Shown as-is.
  final String? legacyName;

  MonsterCount({
    required this.row,
    required this.column,
    required this.count,
    required this.skewSymbol,
    this.legacyName,
  });

  String get code {
    final c = column;
    return c == null ? '' : data.monsterTable[row][c];
  }

  String name(Translations t) {
    final c = column;
    return c == null ? legacyName ?? '' : data.monsterName(t, row, c);
  }

  Map<String, dynamic> toJson() => {
        // English name and code are kept for older app versions.
        'name': name(AppLocale.en.translations),
        'count': count,
        'code': code,
        'skewSymbol': skewSymbol,
        if (column != null) 'column': column,
      };

  factory MonsterCount.fromJson(Map<String, dynamic> json, int row) {
    final column = json['column'] as int? ??
        _legacyColumn(row, json['code'] as String?, json['name'] as String?);
    return MonsterCount(
      row: row,
      column: column,
      count: json['count'] as int,
      skewSymbol: json['skewSymbol'] as String? ?? '',
      legacyName: column == null ? json['name'] as String? : null,
    );
  }

  /// Finds the column of a monster saved by code or English name.
  static int? _legacyColumn(int row, String? code, String? name) {
    if (row < 0 || row >= data.monsterTable.length) return null;
    final codes = data.monsterTable[row];
    if (code != null && code.isNotEmpty) {
      final index = codes.indexOf(code);
      if (index >= 0) return index;
    }
    final en = AppLocale.en.translations;
    for (var column = 0; column < codes.length; column++) {
      if (data.monsterName(en, row, column) == name) return column;
    }
    return null;
  }

  @override
  String toString() {
    final englishName = name(AppLocale.en.translations);
    return count > 0 ? '$count× $englishName' : '0× $englishName (none)';
  }
}

/// Result of a full monster encounter with counts
class FullMonsterEncounterResult extends RollResult {
  final int row;
  final MonsterDifficulty difficulty;
  final bool hasBoss;
  final List<MonsterCount> monsters;
  final int environmentRow;
  final String environmentFormula;
  final bool wasDoubles;
  final bool isForest; // Special case: Forest uses Blights for row 6

  FullMonsterEncounterResult({
    required List<int> diceResults,
    required this.row,
    required this.difficulty,
    required this.hasBoss,
    required this.monsters,
    required this.environmentRow,
    required this.environmentFormula,
    required this.wasDoubles,
    this.isForest = false,
    DateTime? timestamp,
  }) : super(
          type: RollType.encounter,
          description: AppLocale.en.translations.monster.results.encounterTitle,
          diceResults: diceResults,
          total: row + 1,
          interpretation: _interpretation(
              AppLocale.en.translations, row, hasBoss, monsters),
          timestamp: timestamp,
          metadata: {
            'row': row,
            'difficulty': difficulty.name,
            'hasBoss': hasBoss,
            // English name is kept for older app versions reading this data.
            'bossMonster': _bossName(AppLocale.en.translations, row, hasBoss),
            'monsters': monsters.map((m) => m.toJson()).toList(),
            'environmentRow': environmentRow,
            'environmentFormula': environmentFormula,
            'wasDoubles': wasDoubles,
            'isForest': isForest,
          },
        );

  @override
  String get className => 'FullMonsterEncounterResult';

  @override
  String title(Translations t) => t.monster.results.encounterTitle;

  @override
  String summary(Translations t) => _interpretation(t, row, hasBoss, monsters);

  factory FullMonsterEncounterResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final row = meta['row'] as int;
    final monstersList = (meta['monsters'] as List<dynamic>)
        .map((m) => MonsterCount.fromJson(
            Map<String, dynamic>.from(m as Map), row))
        .toList();

    return FullMonsterEncounterResult(
      diceResults: (json['diceResults'] as List<dynamic>).cast<int>(),
      row: row,
      difficulty: MonsterDifficulty.values.byName(meta['difficulty'] as String),
      hasBoss: meta['hasBoss'] as bool,
      monsters: monstersList,
      environmentRow: meta['environmentRow'] as int,
      environmentFormula: meta['environmentFormula'] as String,
      wasDoubles: meta['wasDoubles'] as bool,
      isForest: meta['isForest'] as bool? ?? false,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String? _bossName(Translations t, int row, bool hasBoss) =>
      hasBoss ? data.monsterName(t, row, MonsterDifficulty.boss.column) : null;

  static String _interpretation(
      Translations t, int row, bool hasBoss, List<MonsterCount> monsters) {
    final r = t.monster.results;
    final parts = <String>[];
    if (_bossName(t, row, hasBoss) case final boss?) {
      parts.add(r.boss(name: boss));
    }
    for (final m in monsters) {
      if (m.count > 0) {
        parts.add(r.count(count: m.count, name: m.name(t)));
      }
    }
    return parts.isEmpty ? r.noMonsters : parts.join(r.listSeparator);
  }

  /// Boss monster name, or null when there is no boss.
  String? bossName(Translations t) => _bossName(t, row, hasBoss);

  /// Boss monster name in English, or null when there is no boss.
  String? get bossMonster => bossName(AppLocale.en.translations);

  /// Multi-line summary of the encounter: one monster per line.
  String summaryText(Translations t) {
    final r = t.monster.results;
    final parts = <String>[];
    if (bossName(t) case final boss?) {
      parts.add(r.summaryBoss(name: boss));
    }
    for (final m in monsters.where((m) => m.count > 0)) {
      parts.add(r.summaryCount(count: m.count, name: m.name(t)));
    }
    return parts.isEmpty ? r.noMonstersAppeared : parts.join('\n');
  }

  /// [summaryText] in English.
  String get encounterSummary => summaryText(AppLocale.en.translations);

  @override
  String toString() => 'Encounter: $encounterSummary';
}

/// Result of a monster encounter roll
class MonsterEncounterResult extends RollResult {
  final int row;                    // 0-11 (0-9 plus * and **)
  final MonsterDifficulty difficulty;
  final bool isDeadly;              // 💀 indicator
  final int? difficultyRoll;        // The d10 roll that determined difficulty
  final bool wasDoubles;            // If doubles were rolled for boss

  MonsterEncounterResult({
    required List<int> diceResults,
    required this.row,
    required this.difficulty,
    required this.isDeadly,
    this.difficultyRoll,
    this.wasDoubles = false,
    DateTime? timestamp,
  }) : super(
          type: RollType.encounter,
          description: AppLocale.en.translations.monster.results.encounterTitle,
          diceResults: diceResults,
          total: row + 1,
          interpretation: _interpretation(
              AppLocale.en.translations, row, difficulty, isDeadly, wasDoubles),
          timestamp: timestamp,
          metadata: {
            'row': row,
            'difficulty': difficulty.name,
            // English name is kept for older app versions reading this data.
            'monster': data.monsterName(
                AppLocale.en.translations, row, difficulty.column),
            'isDeadly': isDeadly,
            'difficultyRoll': difficultyRoll,
            'wasDoubles': wasDoubles,
          },
        );

  @override
  String get className => 'MonsterEncounterResult';

  @override
  String title(Translations t) => t.monster.results.encounterTitle;

  @override
  String summary(Translations t) =>
      _interpretation(t, row, difficulty, isDeadly, wasDoubles);

  String monsterName(Translations t) =>
      data.monsterName(t, row, difficulty.column);

  factory MonsterEncounterResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return MonsterEncounterResult(
      diceResults: (json['diceResults'] as List<dynamic>).cast<int>(),
      row: meta['row'] as int,
      difficulty: MonsterDifficulty.values.byName(meta['difficulty'] as String),
      isDeadly: meta['isDeadly'] as bool,
      difficultyRoll: meta['difficultyRoll'] as int?,
      wasDoubles: meta['wasDoubles'] as bool? ?? false,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String _interpretation(Translations t, int row,
      MonsterDifficulty difficulty, bool isDeadly, bool wasDoubles) {
    final r = t.monster.results;
    var text = data.monsterName(t, row, difficulty.column);
    if (isDeadly) text = r.deadly(monster: text);
    if (wasDoubles) text = r.doubles(monster: text);
    return text;
  }

  @override
  String toString() => 'Monster: $interpretation';
}

/// Result of a monster tracks roll
class MonsterTracksResult extends RollResult {
  final int row;
  final int modifier;  // From the 1d6-1@ roll

  MonsterTracksResult({
    required List<int> diceResults,
    required this.row,
    required this.modifier,
    DateTime? timestamp,
  }) : super(
          type: RollType.encounter,
          description: AppLocale.en.translations.monster.results.tracksTitle,
          diceResults: diceResults,
          total: modifier,
          interpretation: AppLocale.en.translations.monster.results.tracks(
            tracks: data.monsterName(AppLocale.en.translations, row, 0),
            modifier: modifier,
          ),
          timestamp: timestamp,
          metadata: {
            'row': row,
            // English name is kept for older app versions reading this data.
            'tracks': data.monsterName(AppLocale.en.translations, row, 0),
            'modifier': modifier,
          },
        );

  @override
  String get className => 'MonsterTracksResult';

  @override
  String title(Translations t) => t.monster.results.tracksTitle;

  @override
  String summary(Translations t) =>
      t.monster.results.tracks(tracks: tracksName(t), modifier: modifier);

  /// Tracks column of the monster table.
  String tracksName(Translations t) => data.monsterName(t, row, 0);

  factory MonsterTracksResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return MonsterTracksResult(
      diceResults: (json['diceResults'] as List<dynamic>).cast<int>(),
      row: meta['row'] as int,
      modifier: meta['modifier'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Tracks: $interpretation';
}
