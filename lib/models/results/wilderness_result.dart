import '../../data/wilderness_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import '../roll_result_factory.dart';
import 'challenge_result.dart';
import 'json_utils.dart';
import 'monster_encounter_result.dart';

String _environment(Translations t, int row) => t.wilderness.environments[row - 1];
String _type(Translations t, int row) => t.wilderness.types[row - 1];
String _area(Translations t, int environmentRow, int typeRow) =>
    t.wilderness.area(type: _type(t, typeRow), environment: _environment(t, environmentRow));

/// Persistent state for wilderness exploration.
/// This is an immutable value object.
class WildernessState {
  final int environmentRow;  // 1-10
  final int typeRow;         // 1-10
  final bool isLost;         // Use d6 instead of d10 for encounters

  const WildernessState({
    required this.environmentRow,
    required this.typeRow,
    required this.isLost,
  });

  /// Create a copy with updated fields
  WildernessState copyWith({
    int? environmentRow,
    int? typeRow,
    bool? isLost,
  }) {
    return WildernessState(
      environmentRow: environmentRow ?? this.environmentRow,
      typeRow: typeRow ?? this.typeRow,
      isLost: isLost ?? this.isLost,
    );
  }

  String environmentName(Translations t) => _environment(t, environmentRow);
  String typeName(Translations t) => _type(t, typeRow);
  int get typeModifier => wildernessTypes[typeRow - 1].modifier;
  String get environmentSkew => wildernessTypes[environmentRow - 1].skew;

  String fullDescription(Translations t) => _area(t, environmentRow, typeRow);

  @override
  String toString() =>
      'WildernessState(env: $environmentRow, type: $typeRow, lost: $isLost)';
}

/// Result of generating a wilderness area.
/// Now includes the new state that should be stored.
class WildernessAreaResult extends RollResult {
  final List<int> envFateDice;

  /// Environment row (1-10) of the new area.
  final int envRoll;
  final int typeFateDie;

  /// Type row (1-10) of the new area.
  final int typeRoll;
  final int typeModifier;
  final bool isTransition;
  final int? previousEnvironmentRow;
  final bool isManualSet;

  /// The new wilderness state after this roll.
  /// Caller should update their state storage with this.
  final WildernessState? newState;

  WildernessAreaResult({
    required this.envFateDice,
    required this.envRoll,
    required this.typeFateDie,
    required this.typeRoll,
    required this.typeModifier,
    this.isTransition = false,
    this.previousEnvironmentRow,
    this.isManualSet = false,
    this.newState,
    DateTime? timestamp,
  }) : super(
          type: RollType.weather, // Using weather as closest match
          description: _titleFor(AppLocale.en.translations, isManualSet, isTransition),
          diceResults: isManualSet ? [envRoll, typeRoll] : [...envFateDice, envRoll, typeFateDie, typeRoll],
          total: envRoll + typeRoll,
          interpretation: _area(AppLocale.en.translations, envRoll, typeRoll),
          timestamp: timestamp,
          metadata: {
            // English names are kept for older app versions reading this data.
            'environment': _environment(AppLocale.en.translations, envRoll),
            'envRoll': envRoll,
            'envFateDice': envFateDice,
            'typeName': _type(AppLocale.en.translations, typeRoll),
            'typeRoll': typeRoll,
            'typeFateDie': typeFateDie,
            'typeModifier': typeModifier,
            'isTransition': isTransition,
            'isManualSet': isManualSet,
            if (previousEnvironmentRow != null) ...{
              'previousEnvironmentRow': previousEnvironmentRow,
              'previousEnvironment':
                  _environment(AppLocale.en.translations, previousEnvironmentRow),
            },
            if (newState != null) 'newState': {
              'environmentRow': newState.environmentRow,
              'typeRow': newState.typeRow,
              'isLost': newState.isLost,
            },
          },
        );

  static String _titleFor(Translations t, bool isManualSet, bool isTransition) {
    final r = t.wilderness.results;
    if (isManualSet) return r.positionSetTitle;
    return isTransition ? r.transitionTitle : r.areaTitle;
  }

  @override
  String get className => 'WildernessAreaResult';

  @override
  String title(Translations t) => _titleFor(t, isManualSet, isTransition);

  @override
  String summary(Translations t) => _area(t, envRoll, typeRoll);

  String environmentName(Translations t) => _environment(t, envRoll);
  String typeName(Translations t) => _type(t, typeRoll);

  String? previousEnvironmentName(Translations t) {
    final row = previousEnvironmentRow;
    return row == null ? null : _environment(t, row);
  }

  factory WildernessAreaResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations.wilderness;
    WildernessState? state;
    if (meta['newState'] != null) {
      final stateJson = requireMap(meta['newState'], 'newState');
      state = WildernessState(
        environmentRow: stateJson['environmentRow'] as int,
        typeRow: stateJson['typeRow'] as int,
        isLost: stateJson['isLost'] as bool? ?? false,
      );
    }
    return WildernessAreaResult(
      envFateDice: (meta['envFateDice'] as List<dynamic>?)?.cast<int>() ?? [],
      envRoll: meta['envRoll'] as int? ??
          legacyRow(en.environments, meta['environment']) ??
          1,
      typeFateDie: meta['typeFateDie'] as int? ?? 0,
      typeRoll: meta['typeRoll'] as int? ?? legacyRow(en.types, meta['typeName']) ?? 1,
      typeModifier: meta['typeModifier'] as int,
      isTransition: meta['isTransition'] as bool? ?? false,
      previousEnvironmentRow: meta['previousEnvironmentRow'] as int? ??
          legacyRow(en.environments, meta['previousEnvironment']),
      isManualSet: meta['isManualSet'] as bool? ?? false,
      newState: state,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  String fullDescription(Translations t) =>
      t.wilderness.results.areaWithModifier(area: summary(t), modifier: typeModifier);

  @override
  String toString() {
    if (isTransition && previousEnvironmentRow != null) {
      return 'Transition: env $previousEnvironmentRow → env $envRoll, type $typeRoll';
    }
    return 'Wilderness: env $envRoll, type $typeRoll';
  }
}

/// Result of a wilderness encounter roll.
/// Now includes the new state that should be stored.
class WildernessEncounterResult extends RollResult {
  final int roll;
  final int? secondRoll;
  final WildernessEncounter encounter;
  final int dieSize;
  final String skewUsed;
  final bool wasLost;
  final bool becameLost;
  final bool becameFound;

  /// Die value of the embedded follow-up roll.
  final int? followUpRoll;

  /// The follow-up roll for encounters that need one (hazard, monster,
  /// weather, challenge, dungeon, feature).
  ///
  /// Stored as a result rather than text, so it renders in the current
  /// language.
  final RollResult? followUp;

  /// Follow-up text from sessions saved before follow-ups were stored as
  /// results. Shown as-is.
  final String? legacyFollowUpText;

  /// Follow-up details from sessions saved before follow-ups were stored as
  /// results.
  final Map<String, dynamic>? legacyFollowUpData;

  /// The new wilderness state after this roll.
  /// Caller should update their state storage with this.
  final WildernessState? newState;

  WildernessEncounterResult({
    required this.roll,
    this.secondRoll,
    required this.encounter,
    this.dieSize = 10,
    this.skewUsed = 'straight',
    this.wasLost = false,
    this.becameLost = false,
    this.becameFound = false,
    this.followUpRoll,
    this.followUp,
    this.legacyFollowUpText,
    this.legacyFollowUpData,
    this.newState,
    DateTime? timestamp,
  }) : super(
          type: RollType.encounter,
          description: AppLocale.en.translations.wilderness.results.encounterTitle,
          diceResults: secondRoll != null ? [roll, secondRoll] : [roll],
          total: roll,
          interpretation: encounter.label(AppLocale.en.translations),
          timestamp: timestamp,
          metadata: {
            'roll': roll,
            'secondRoll': secondRoll,
            'encounterId': encounter.name,
            'requiresFollowUp': encounter.requiresFollowUp,
            'dieSize': dieSize,
            'skewUsed': skewUsed,
            'wasLost': wasLost,
            'becameLost': becameLost,
            'becameFound': becameFound,
            // English text and italics are kept for older app versions.
            'encounter': encounter.label(AppLocale.en.translations),
            'isItalic': encounter.isItalic,
            if (encounter == WildernessEncounter.settlementCamp)
              'partialItalic': 'Settlement',
            if (followUpRoll != null) 'followUpRoll': followUpRoll,
            if (followUp != null) 'followUp': followUp.toJson(),
            if (_followUpText(AppLocale.en.translations, followUp, legacyFollowUpText)
                case final text?)
              'followUpResult': text,
            if (_followUpData(followUp, legacyFollowUpData) case final data?)
              'followUpData': data,
            if (newState != null) 'newState': {
              'environmentRow': newState.environmentRow,
              'typeRow': newState.typeRow,
              'isLost': newState.isLost,
            },
          },
        );

  bool get requiresFollowUp => encounter.requiresFollowUp;

  /// Create a copy with follow-up data added
  WildernessEncounterResult withFollowUp({
    required int followUpRoll,
    required RollResult followUp,
  }) {
    return WildernessEncounterResult(
      roll: roll,
      secondRoll: secondRoll,
      encounter: encounter,
      dieSize: dieSize,
      skewUsed: skewUsed,
      wasLost: wasLost,
      becameLost: becameLost,
      becameFound: becameFound,
      followUpRoll: followUpRoll,
      followUp: followUp,
      newState: newState,
      timestamp: timestamp,
    );
  }

  @override
  String get className => 'WildernessEncounterResult';

  @override
  String title(Translations t) => t.wilderness.results.encounterTitle;

  @override
  String summary(Translations t) => encounter.label(t);

  /// Text of the follow-up roll, or null when there is none.
  String? followUpText(Translations t) =>
      _followUpText(t, followUp, legacyFollowUpText);

  /// Boss monster of a monster follow-up, or null.
  String? bossName(Translations t) {
    final child = followUp;
    if (child is FullMonsterEncounterResult) {
      return child.bossName(t);
    }
    final legacy = legacyFollowUpData;
    if (legacy != null && legacy['hasBoss'] == true) {
      return legacy['bossMonster'] as String?;
    }
    return null;
  }

  static String? _followUpText(
    Translations t,
    RollResult? followUp,
    String? legacyText,
  ) {
    return switch (followUp) {
      null => legacyText,
      WildernessDetailResult() => followUp.resultName(t),
      WildernessWeatherResult() => followUp.weatherName(t),
      FullMonsterEncounterResult() => followUp.summaryText(t),
      FullChallengeResult() => t.wilderness.followUp.challenge(
          physical: followUp.physicalSkillName(t),
          physicalDc: followUp.physicalDc,
          mental: followUp.mentalSkillName(t),
          mentalDc: followUp.mentalDc,
        ),
      _ => followUp.summary(t),
    };
  }

  static Map<String, dynamic>? _followUpData(
    RollResult? followUp,
    Map<String, dynamic>? legacyData,
  ) {
    if (followUp is FullMonsterEncounterResult) {
      return {
        'hasBoss': followUp.hasBoss,
        'bossMonster': followUp.bossName(AppLocale.en.translations),
      };
    }
    return legacyData;
  }

  factory WildernessEncounterResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    WildernessState? state;
    if (meta['newState'] != null) {
      final stateJson = requireMap(meta['newState'], 'newState');
      state = WildernessState(
        environmentRow: stateJson['environmentRow'] as int,
        typeRow: stateJson['typeRow'] as int,
        isLost: stateJson['isLost'] as bool? ?? false,
      );
    }
    final roll = meta['roll'] as int? ?? (json['diceResults'] as List).first as int;
    final followUpJson = safeMap(meta['followUp']);
    final followUp =
        followUpJson == null ? null : RollResultFactory.fromJson(followUpJson);
    return WildernessEncounterResult(
      roll: roll,
      secondRoll: meta['secondRoll'] as int?,
      encounter: WildernessEncounter.parse(
            name: meta['encounterId'] as String?,
            legacyLabel: meta['encounter'] as String?,
          ) ??
          WildernessEncounter.fromRoll(roll.clamp(1, 10)),
      dieSize: meta['dieSize'] as int? ?? 10,
      skewUsed: meta['skewUsed'] as String? ?? 'straight',
      wasLost: meta['wasLost'] as bool? ?? false,
      becameLost: meta['becameLost'] as bool? ?? false,
      becameFound: meta['becameFound'] as bool? ?? false,
      followUpRoll: meta['followUpRoll'] as int?,
      followUp: followUp,
      legacyFollowUpText:
          followUp == null ? meta['followUpResult'] as String? : null,
      legacyFollowUpData:
          followUp == null ? safeMap(meta['followUpData']) : null,
      newState: state,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    var result = 'Encounter (d$dieSize';
    if (skewUsed != 'straight') result += '@$skewUsed';
    result += '): ${encounter.name}';
    if (becameLost) result += ' [LOST]';
    if (becameFound) result += ' [FOUND]';
    if (requiresFollowUp) result += ' (roll details)';
    return result;
  }
}

/// Result of weather roll using proper formula
class WildernessWeatherResult extends RollResult {
  final int baseRoll;
  final int? secondRoll;
  final String environmentSkew;
  final int typeModifier;
  final int weatherRow;

  /// Rows of the area the weather was rolled for. Null for sessions saved
  /// before rows were stored, when the saved names didn't match the table.
  final int? environmentRow;
  final int? typeRow;

  WildernessWeatherResult({
    required this.baseRoll,
    this.secondRoll,
    required this.environmentSkew,
    required this.typeModifier,
    required this.weatherRow,
    required this.environmentRow,
    required this.typeRow,
    DateTime? timestamp,
  }) : super(
          type: RollType.weather,
          description: AppLocale.en.translations.wilderness.results.weatherTitle,
          diceResults: secondRoll != null ? [baseRoll, secondRoll] : [baseRoll],
          total: weatherRow,
          interpretation: AppLocale.en.translations.wilderness.weather[weatherRow - 1],
          timestamp: timestamp,
          metadata: {
            'baseRoll': baseRoll,
            'secondRoll': secondRoll,
            'environmentSkew': environmentSkew,
            'typeModifier': typeModifier,
            'weatherRow': weatherRow,
            'environmentRow': environmentRow,
            'typeRow': typeRow,
            // English names are kept for older app versions reading this data.
            'weather': AppLocale.en.translations.wilderness.weather[weatherRow - 1],
            if (environmentRow != null)
              'environment': _environment(AppLocale.en.translations, environmentRow),
            if (typeRow != null) 'typeName': _type(AppLocale.en.translations, typeRow),
          },
        );

  @override
  String get className => 'WildernessWeatherResult';

  @override
  String title(Translations t) => t.wilderness.results.weatherTitle;

  @override
  String summary(Translations t) => weatherName(t);

  String weatherName(Translations t) => t.wilderness.weather[weatherRow - 1];

  factory WildernessWeatherResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final en = AppLocale.en.translations.wilderness;
    return WildernessWeatherResult(
      baseRoll: meta['baseRoll'] as int? ?? (json['diceResults'] as List).first as int,
      secondRoll: meta['secondRoll'] as int?,
      environmentSkew: meta['environmentSkew'] as String? ?? '@',
      typeModifier: meta['typeModifier'] as int? ?? 0,
      weatherRow: meta['weatherRow'] as int? ??
          legacyRow(en.weather, meta['weather']) ??
          json['total'] as int,
      environmentRow: meta['environmentRow'] as int? ??
          legacyRow(en.environments, meta['environment']),
      typeRow: meta['typeRow'] as int? ?? legacyRow(en.types, meta['typeName']),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  String get formula => '1d6@$environmentSkew + $typeModifier';

  @override
  String toString() =>
      'Weather (env $environmentRow, type $typeRow): row $weatherRow ($formula)';
}

/// Result of a wilderness detail roll.
class WildernessDetailResult extends RollResult {
  final WildernessDetailKind kind;
  final int roll;

  WildernessDetailResult({
    required this.kind,
    required this.roll,
    DateTime? timestamp,
  }) : super(
          type: RollType.weather,
          description: kind.label(AppLocale.en.translations),
          diceResults: [roll],
          total: roll,
          interpretation: kind.table(AppLocale.en.translations)[roll - 1],
          timestamp: timestamp,
          metadata: {
            'kind': kind.name,
            'roll': roll,
            // English text is kept for older app versions reading this data.
            'detailType': kind.label(AppLocale.en.translations),
            'result': kind.table(AppLocale.en.translations)[roll - 1],
          },
        );

  @override
  String get className => 'WildernessDetailResult';

  @override
  String title(Translations t) => kind.label(t);

  @override
  String summary(Translations t) => resultName(t);

  String resultName(Translations t) => kind.table(t)[roll - 1];

  factory WildernessDetailResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final kind = WildernessDetailKind.parse(
          name: meta['kind'] as String?,
          legacyLabel: meta['detailType'] as String?,
        ) ??
        WildernessDetailKind.feature;
    final roll = meta['roll'] as int? ??
        legacyRow(kind.table(AppLocale.en.translations), meta['result']) ??
        (json['diceResults'] as List).first as int;
    return WildernessDetailResult(
      kind: kind,
      roll: roll,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => '${kind.name}: row $roll';
}

/// Result of monster level calculation.
class MonsterLevelResult extends RollResult {
  final int baseRoll;
  final int? secondRoll;
  final int modifier;
  final String advantageType;
  final int monsterLevel;

  MonsterLevelResult({
    required this.baseRoll,
    this.secondRoll,
    required this.modifier,
    required this.advantageType,
    required this.monsterLevel,
    DateTime? timestamp,
  }) : super(
          type: RollType.encounter,
          description: AppLocale.en.translations.wilderness.results.monsterLevelTitle,
          diceResults: secondRoll != null ? [baseRoll, secondRoll] : [baseRoll],
          total: monsterLevel,
          timestamp: timestamp,
          interpretation: AppLocale.en.translations.wilderness.results.monsterLevel(
            level: monsterLevel,
            modifier: modifier,
            advantage: advantageType,
          ),
          metadata: {
            'baseRoll': baseRoll,
            'secondRoll': secondRoll,
            'modifier': modifier,
            'advantageType': advantageType,
            'monsterLevel': monsterLevel,
          },
        );

  @override
  String get className => 'MonsterLevelResult';

  @override
  String title(Translations t) => t.wilderness.results.monsterLevelTitle;

  @override
  String summary(Translations t) => t.wilderness.results.monsterLevel(
        level: monsterLevel,
        modifier: modifier,
        advantage: advantageType,
      );

  factory MonsterLevelResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    return MonsterLevelResult(
      baseRoll: meta['baseRoll'] as int? ?? (json['diceResults'] as List).first as int,
      secondRoll: meta['secondRoll'] as int?,
      modifier: meta['modifier'] as int? ?? 0,
      advantageType: meta['advantageType'] as String? ?? '@',
      monsterLevel: meta['monsterLevel'] as int? ?? json['total'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Monster Level: $monsterLevel (1d6+$modifier@$advantageType)';
}
