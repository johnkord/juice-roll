import '../../data/dungeon_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'json_utils.dart';

Translations get _en => AppLocale.en.translations;

/// Advantage type for dungeon rolls
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum AdvantageType {
  none,
  advantage,
  disadvantage;

  /// Dice notation suffix: "@+", "@-" or nothing.
  String get symbol => switch (this) {
        none => '',
        advantage => '@+',
        disadvantage => '@-',
      };

  static AdvantageType parse(Object? name) =>
      values.firstWhere((v) => v.name == name, orElse: () => none);
}

/// Dungeon exploration phases.
///
/// Persisted by [name]: renaming a value breaks saved sessions.
enum DungeonPhase {
  entering,   // Roll with disadvantage until doubles
  exploring,  // Roll with advantage after doubles
}

extension DungeonPhaseDisplay on DungeonPhase {
  String get dice => switch (this) {
        DungeonPhase.entering => '1d10@-',
        DungeonPhase.exploring => '1d10@+',
      };

  String label(Translations t) => switch (this) {
        DungeonPhase.entering => t.dungeon.phases.entering,
        DungeonPhase.exploring => t.dungeon.phases.exploring,
      };

  String displayText(Translations t) =>
      t.dungeon.results.phaseWithDice(phase: label(t), dice: dice);
}

/// Result of dungeon name generation.
/// Format: "[Dungeon] of the [Description] [Subject]"
class DungeonNameResult extends RollResult {
  final int typeRoll;
  final int descriptionRoll;
  final int subjectRoll;

  DungeonNameResult({
    required this.typeRoll,
    required this.descriptionRoll,
    required this.subjectRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.nameTitle,
          diceResults: [typeRoll, descriptionRoll, subjectRoll],
          total: typeRoll + descriptionRoll + subjectRoll,
          interpretation: _nameFor(_en, typeRoll, descriptionRoll, subjectRoll),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'dungeonType': _en.dungeon.names.types[typeRoll - 1],
            'description': _en.dungeon.names.descriptions[descriptionRoll - 1],
            'subject': _en.dungeon.names.subjects[subjectRoll - 1],
          },
        );

  static String _nameFor(Translations t, int type, int description, int subject) =>
      t.dungeon.names.full(
        type: t.dungeon.names.types[type - 1],
        description: t.dungeon.names.descriptions[description - 1],
        subject: t.dungeon.names.subjects[subject - 1],
      );

  @override
  String get className => 'DungeonNameResult';

  @override
  String title(Translations t) => t.dungeon.results.nameTitle;

  @override
  String summary(Translations t) => displayName(t);

  String typeName(Translations t) => t.dungeon.names.types[typeRoll - 1];
  String descriptionName(Translations t) =>
      t.dungeon.names.descriptions[descriptionRoll - 1];
  String subjectName(Translations t) => t.dungeon.names.subjects[subjectRoll - 1];

  String displayName(Translations t) =>
      _nameFor(t, typeRoll, descriptionRoll, subjectRoll);

  factory DungeonNameResult.fromJson(Map<String, dynamic> json) {
    final diceResults = (json['diceResults'] as List).cast<int>();
    return DungeonNameResult(
      typeRoll: diceResults[0],
      descriptionRoll: diceResults[1],
      subjectRoll: diceResults[2],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Dungeon: $typeRoll/$descriptionRoll/$subjectRoll';
}

/// Result of dungeon detail generation.
class DungeonDetailResult extends RollResult {
  final DungeonDetailKind kind;

  /// Table row, 1-based.
  final int roll;

  /// Die shown in the title, as in "Passage (d6@+)". Null for titles
  /// without dice, like "Dungeon Feature".
  final int? dieSize;
  final AdvantageType skew;

  DungeonDetailResult({
    required this.kind,
    required this.roll,
    this.dieSize,
    this.skew = AdvantageType.none,
    List<int>? diceResultsList,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _titleFor(_en, kind, dieSize, skew),
          diceResults: diceResultsList ?? [roll],
          total: roll,
          interpretation: kind.table(_en)[roll - 1],
          timestamp: timestamp,
          metadata: {
            'kind': kind.name,
            'roll': roll,
            if (dieSize != null) 'dieSize': dieSize,
            'skew': skew.name,
            // English text is kept for older app versions reading this data.
            'detailType': kind.label(_en),
            'result': kind.table(_en)[roll - 1],
          },
        );

  static String _titleFor(
      Translations t, DungeonDetailKind kind, int? dieSize, AdvantageType skew) {
    if (dieSize == null) {
      return t.dungeon.results.detailTitle(kind: kind.label(t));
    }
    return t.dungeon.results
        .detailWithDice(kind: kind.label(t), dice: 'd$dieSize${skew.symbol}');
  }

  @override
  String get className => 'DungeonDetailResult';

  @override
  String title(Translations t) => _titleFor(t, kind, dieSize, skew);

  @override
  String summary(Translations t) => resultName(t);

  String resultName(Translations t) => kind.table(t)[roll - 1];

  /// Encounter type for [DungeonDetailKind.encounter] rolls, else null.
  DungeonEncounterType? get encounterType => kind == DungeonDetailKind.encounter
      ? DungeonEncounterType.fromRoll(roll)
      : null;

  /// This result as flat metadata keys of a parent result.
  ///
  /// Parents saved children this way before localization; the old keys
  /// keep English text for older app versions.
  Map<String, dynamic> flatMetadata(String prefix, {String? resultKey}) => {
        '${prefix}Kind': kind.name,
        '${prefix}DetailType': kind.label(_en),
        '${prefix}Roll': roll,
        resultKey ?? '${prefix}Result': kind.table(_en)[roll - 1],
        '${prefix}DiceResults': diceResults,
        if (dieSize != null) '${prefix}DieSize': dieSize,
        '${prefix}Skew': skew.name,
      };

  /// Reads a child saved by [flatMetadata].
  static DungeonDetailResult fromFlatMetadata(
    Map<String, dynamic> meta,
    String prefix,
    DungeonDetailKind fallbackKind, {
    String? resultKey,
  }) {
    final kind = DungeonDetailKind.parse(
          name: meta['${prefix}Kind'] as String?,
          legacyLabel: meta['${prefix}DetailType'] as String?,
        ) ??
        fallbackKind;
    final roll = meta['${prefix}Roll'] as int? ??
        legacyRow(kind.table(_en), meta[resultKey ?? '${prefix}Result']) ??
        1;
    return DungeonDetailResult(
      kind: kind,
      roll: roll,
      dieSize: meta['${prefix}DieSize'] as int?,
      skew: AdvantageType.parse(meta['${prefix}Skew']),
      diceResultsList:
          (meta['${prefix}DiceResults'] as List?)?.cast<int>() ?? [roll],
    );
  }

  factory DungeonDetailResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final kind = DungeonDetailKind.parse(
          name: meta['kind'] as String?,
          legacyLabel: meta['detailType'] as String?,
        ) ??
        DungeonDetailKind.feature;
    int? dieSize = meta['dieSize'] as int?;
    var skew = AdvantageType.parse(meta['skew']);
    if (meta['kind'] == null) {
      // Sessions saved before the die was stored have it only in the title.
      final match = RegExp(r'\(d(\d+)(@[+-])?\)$')
          .firstMatch(json['description'] as String? ?? '');
      if (match != null) {
        dieSize = int.parse(match.group(1)!);
        skew = switch (match.group(2)) {
          '@+' => AdvantageType.advantage,
          '@-' => AdvantageType.disadvantage,
          _ => AdvantageType.none,
        };
      }
    }
    return DungeonDetailResult(
      kind: kind,
      roll: meta['roll'] as int? ??
          legacyRow(kind.table(_en), meta['result']) ??
          diceResults[0],
      dieSize: dieSize,
      skew: skew,
      diceResultsList: diceResults,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => '${kind.name}: row $roll';
}

/// Result of dungeon area generation.
class DungeonAreaResult extends RollResult {
  final DungeonPhase phase;
  final int roll1;
  final int roll2;

  /// Next Area table row, 1-10.
  final int chosenRoll;
  final bool isDoubles;
  final bool phaseChange;
  final DungeonDetailResult? passage;

  DungeonAreaResult({
    required this.phase,
    required this.roll1,
    required this.roll2,
    required this.chosenRoll,
    required this.isDoubles,
    required this.phaseChange,
    this.passage,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.areaTitle(phase: phase.displayText(_en)),
          diceResults: [
            roll1,
            roll2,
            if (passage != null) ...passage.diceResults,
          ],
          total: chosenRoll,
          interpretation: _buildInterpretation(
              _en, DungeonAreaType.fromRoll(chosenRoll), isDoubles, phase, passage),
          timestamp: timestamp,
          metadata: {
            'phase': phase.name,
            // English text is kept for older app versions reading this data.
            'areaType': DungeonAreaType.fromRoll(chosenRoll).label(_en),
            'isDoubles': isDoubles,
            'phaseChange': phaseChange,
            if (passage != null) 'passage': passage.metadata,
          },
        );

  DungeonAreaType get areaType => DungeonAreaType.fromRoll(chosenRoll);

  String areaName(Translations t) => areaType.label(t);

  @override
  String get className => 'DungeonAreaResult';

  @override
  String title(Translations t) =>
      t.dungeon.results.areaTitle(phase: phase.displayText(t));

  @override
  String summary(Translations t) =>
      _buildInterpretation(t, areaType, isDoubles, phase, passage);

  factory DungeonAreaResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return DungeonAreaResult(
      phase: DungeonPhase.values.firstWhere(
        (p) => p.name == meta['phase'],
        orElse: () => DungeonPhase.entering,
      ),
      roll1: diceResults[0],
      roll2: diceResults.length > 1 ? diceResults[1] : diceResults[0],
      chosenRoll: json['total'] as int,
      isDoubles: meta['isDoubles'] as bool,
      phaseChange: meta['phaseChange'] as bool,
      passage: _passageFromJson(json),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Reads the passage kept in metadata. Its dice follow the two area dice.
  static DungeonDetailResult? _passageFromJson(Map<String, dynamic> json) {
    final passage = safeMap((json['metadata'] as Map)['passage']);
    final dice = (json['diceResults'] as List).cast<int>();
    if (passage == null || dice.length <= 2) return null;
    return DungeonDetailResult.fromJson({
      'metadata': passage,
      'diceResults': dice.sublist(2),
      'timestamp': json['timestamp'],
    });
  }

  static String _buildInterpretation(Translations t, DungeonAreaType area,
      bool isDoubles, DungeonPhase phase, DungeonDetailResult? passage) {
    final r = t.dungeon.results;
    var text = area.label(t);
    if (passage != null) {
      text = r.withPassage(area: text, passage: passage.resultName(t));
    }
    if (isDoubles) {
      text = phase == DungeonPhase.entering
          ? r.doublesSwitch(text: text)
          : r.doubles(text: text);
    }
    return text;
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.write('Dungeon Area: ${areaType.name}');
    if (passage != null) {
      buffer.write(' - passage row ${passage!.roll}');
    }
    if (isDoubles) {
      buffer.write(' [DOUBLES - Phase Change!]');
    }
    return buffer.toString();
  }
}

/// Result of full dungeon area generation.
class FullDungeonAreaResult extends RollResult {
  final DungeonAreaResult area;
  final DungeonDetailResult condition;

  FullDungeonAreaResult({
    required this.area,
    required this.condition,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.fullAreaTitle,
          diceResults: [...area.diceResults, ...condition.diceResults],
          total: area.total + condition.total,
          interpretation: _summaryFor(_en, area, condition),
          timestamp: timestamp,
          metadata: {
            // Store complete data for reconstruction
            'areaPhase': area.phase.name,
            'areaRoll1': area.roll1,
            'areaRoll2': area.roll2,
            'areaChosenRoll': area.chosenRoll,
            // English text is kept for older app versions reading this data.
            'areaType': area.areaName(_en),
            'areaIsDoubles': area.isDoubles,
            'areaPhaseChange': area.phaseChange,
            ...?area.passage?.flatMetadata('areaPassage'),
            ...condition.flatMetadata('condition'),
          },
        );

  static String _summaryFor(
          Translations t, DungeonAreaResult area, DungeonDetailResult condition) =>
      t.dungeon.results.withCondition(
          area: area.areaName(t), condition: condition.resultName(t));

  @override
  String get className => 'FullDungeonAreaResult';

  @override
  String title(Translations t) => t.dungeon.results.fullAreaTitle;

  @override
  String summary(Translations t) => _summaryFor(t, area, condition);

  factory FullDungeonAreaResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);

    // Reconstruct DungeonAreaResult
    final area = DungeonAreaResult(
      phase: DungeonPhase.values.firstWhere(
        (p) => p.name == meta['areaPhase'],
        orElse: () => DungeonPhase.entering,
      ),
      roll1: meta['areaRoll1'] as int,
      roll2: meta['areaRoll2'] as int,
      chosenRoll: meta['areaChosenRoll'] as int,
      isDoubles: meta['areaIsDoubles'] as bool,
      phaseChange: meta['areaPhaseChange'] as bool,
      passage: meta.containsKey('areaPassageRoll')
          ? DungeonDetailResult.fromFlatMetadata(
              meta, 'areaPassage', DungeonDetailKind.passage)
          : null,
    );

    return FullDungeonAreaResult(
      area: area,
      condition: DungeonDetailResult.fromFlatMetadata(
          meta, 'condition', DungeonDetailKind.condition),
      timestamp: timestamp,
    );
  }

  @override
  String toString() =>
      'Dungeon: ${area.areaType.name} - condition row ${condition.roll}${area.isDoubles ? ' [PHASE CHANGE]' : ''}';
}

/// Result of dungeon monster description generation (2d10)
class DungeonMonsterResult extends RollResult {
  final int descriptorRoll;
  final int abilityRoll;

  DungeonMonsterResult({
    required this.descriptorRoll,
    required this.abilityRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.monsterTitle,
          diceResults: [descriptorRoll, abilityRoll],
          total: descriptorRoll + abilityRoll,
          interpretation: _descriptionFor(_en, descriptorRoll, abilityRoll),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'descriptor': _en.dungeon.monster.descriptors[descriptorRoll - 1],
            'ability': _en.dungeon.monster.abilities[abilityRoll - 1],
          },
        );

  static String _descriptionFor(Translations t, int descriptor, int ability) =>
      t.dungeon.monster.full(
        descriptor: t.dungeon.monster.descriptors[descriptor - 1],
        ability: t.dungeon.monster.abilities[ability - 1],
      );

  @override
  String get className => 'DungeonMonsterResult';

  @override
  String title(Translations t) => t.dungeon.results.monsterTitle;

  @override
  String summary(Translations t) => monsterDescription(t);

  String descriptorName(Translations t) =>
      t.dungeon.monster.descriptors[descriptorRoll - 1];
  String abilityName(Translations t) =>
      t.dungeon.monster.abilities[abilityRoll - 1];

  String monsterDescription(Translations t) =>
      _descriptionFor(t, descriptorRoll, abilityRoll);

  factory DungeonMonsterResult.fromJson(Map<String, dynamic> json) {
    final diceResults = (json['diceResults'] as List).cast<int>();
    return DungeonMonsterResult(
      descriptorRoll: diceResults[0],
      abilityRoll: diceResults[1],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Monster: rows $descriptorRoll/$abilityRoll';
}

/// Result of dungeon trap generation (2d10)
class DungeonTrapResult extends RollResult {
  final int actionRoll;
  final int subjectRoll;

  DungeonTrapResult({
    required this.actionRoll,
    required this.subjectRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.trapTitle,
          diceResults: [actionRoll, subjectRoll],
          total: actionRoll + subjectRoll,
          interpretation: _descriptionFor(_en, actionRoll, subjectRoll),
          timestamp: timestamp,
          metadata: {
            // English text is kept for older app versions reading this data.
            'action': _en.dungeon.trap.actions[actionRoll - 1],
            'subject': _en.dungeon.trap.subjects[subjectRoll - 1],
          },
        );

  static String _descriptionFor(Translations t, int action, int subject) =>
      t.dungeon.trap.full(
        action: t.dungeon.trap.actions[action - 1],
        subject: t.dungeon.trap.subjects[subject - 1],
      );

  @override
  String get className => 'DungeonTrapResult';

  @override
  String title(Translations t) => t.dungeon.results.trapTitle;

  @override
  String summary(Translations t) => trapDescription(t);

  String actionName(Translations t) => t.dungeon.trap.actions[actionRoll - 1];
  String subjectName(Translations t) => t.dungeon.trap.subjects[subjectRoll - 1];

  String trapDescription(Translations t) =>
      _descriptionFor(t, actionRoll, subjectRoll);

  factory DungeonTrapResult.fromJson(Map<String, dynamic> json) {
    final diceResults = (json['diceResults'] as List).cast<int>();
    return DungeonTrapResult(
      actionRoll: diceResults[0],
      subjectRoll: diceResults[1],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Trap: rows $actionRoll/$subjectRoll';
}

/// Result of full dungeon encounter
class DungeonEncounterResult extends RollResult {
  final DungeonDetailResult encounterRoll;
  final DungeonMonsterResult? monster;
  final DungeonTrapResult? trap;
  final DungeonDetailResult? feature;
  final DungeonDetailResult? naturalHazard;

  DungeonEncounterResult({
    required this.encounterRoll,
    this.monster,
    this.trap,
    this.feature,
    this.naturalHazard,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.encounterTitle,
          diceResults: [
            ...encounterRoll.diceResults,
            if (monster != null) ...monster.diceResults,
            if (trap != null) ...trap.diceResults,
            if (feature != null) ...feature.diceResults,
            if (naturalHazard != null) ...naturalHazard.diceResults,
          ],
          total: encounterRoll.roll,
          interpretation: _buildInterpretation(
              _en, encounterRoll, monster, trap, feature, naturalHazard),
          timestamp: timestamp,
          metadata: {
            // Encounter roll data
            ...encounterRoll.flatMetadata('encounter', resultKey: 'encounterType'),
            // Monster data (if present). English text is kept for older
            // app versions reading this data.
            if (monster != null) 'monsterDescriptorRoll': monster.descriptorRoll,
            if (monster != null) 'monsterDescriptor': monster.descriptorName(_en),
            if (monster != null) 'monsterAbilityRoll': monster.abilityRoll,
            if (monster != null) 'monsterAbility': monster.abilityName(_en),
            // Trap data (if present)
            if (trap != null) 'trapActionRoll': trap.actionRoll,
            if (trap != null) 'trapAction': trap.actionName(_en),
            if (trap != null) 'trapSubjectRoll': trap.subjectRoll,
            if (trap != null) 'trapSubject': trap.subjectName(_en),
            // Feature data (if present)
            if (feature != null) ...feature.flatMetadata('feature'),
            // Natural Hazard data (if present)
            if (naturalHazard != null) ...naturalHazard.flatMetadata('hazard'),
          },
        );

  @override
  String get className => 'DungeonEncounterResult';

  @override
  String title(Translations t) => t.dungeon.results.encounterTitle;

  @override
  String summary(Translations t) =>
      _buildInterpretation(t, encounterRoll, monster, trap, feature, naturalHazard);

  factory DungeonEncounterResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);

    final encounterRoll = DungeonDetailResult.fromFlatMetadata(
      meta,
      'encounter',
      DungeonDetailKind.encounter,
      resultKey: 'encounterType',
    );

    // Reconstruct monster if present
    DungeonMonsterResult? monster;
    if (meta.containsKey('monsterDescriptorRoll')) {
      monster = DungeonMonsterResult(
        descriptorRoll: meta['monsterDescriptorRoll'] as int,
        abilityRoll: meta['monsterAbilityRoll'] as int,
      );
    }

    // Reconstruct trap if present
    DungeonTrapResult? trap;
    if (meta.containsKey('trapActionRoll')) {
      trap = DungeonTrapResult(
        actionRoll: meta['trapActionRoll'] as int,
        subjectRoll: meta['trapSubjectRoll'] as int,
      );
    }

    return DungeonEncounterResult(
      encounterRoll: encounterRoll,
      monster: monster,
      trap: trap,
      feature: meta.containsKey('featureRoll')
          ? DungeonDetailResult.fromFlatMetadata(
              meta, 'feature', DungeonDetailKind.feature)
          : null,
      naturalHazard: meta.containsKey('hazardRoll')
          ? DungeonDetailResult.fromFlatMetadata(
              meta, 'hazard', DungeonDetailKind.naturalHazard)
          : null,
      timestamp: timestamp,
    );
  }

  static String _buildInterpretation(
    Translations t,
    DungeonDetailResult encounter,
    DungeonMonsterResult? monster,
    DungeonTrapResult? trap,
    DungeonDetailResult? feature,
    DungeonDetailResult? naturalHazard,
  ) {
    var text = encounter.resultName(t);
    final details = [
      monster?.monsterDescription(t),
      trap?.trapDescription(t),
      feature?.resultName(t),
      naturalHazard?.resultName(t),
    ];
    for (final detail in details) {
      if (detail != null) {
        text = t.dungeon.results.withDetail(encounter: text, detail: detail);
      }
    }
    return text;
  }

  @override
  String toString() {
    final buffer = StringBuffer('Encounter: ${encounterRoll.encounterType?.name}');
    if (monster != null) buffer.write(' - $monster');
    if (trap != null) buffer.write(' - $trap');
    if (feature != null) buffer.write(' - $feature');
    if (naturalHazard != null) buffer.write(' - $naturalHazard');
    return buffer.toString();
  }
}

/// Result of Two-Pass dungeon area generation (for map pre-generation).
/// Does not include encounter rolls - only area, passage, and condition.
class TwoPassAreaResult extends RollResult {
  final int roll1;
  final int roll2;

  /// Next Area table row, 1-10.
  final int chosenRoll;
  final bool isDoubles;
  final bool hadFirstDoubles;
  final bool isSecondDoubles;
  final bool stopMapGeneration;
  final DungeonDetailResult condition;
  final DungeonDetailResult? passage;

  TwoPassAreaResult({
    required this.roll1,
    required this.roll2,
    required this.chosenRoll,
    required this.isDoubles,
    required this.hadFirstDoubles,
    required this.isSecondDoubles,
    required this.stopMapGeneration,
    required this.condition,
    this.passage,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _buildDescription(_en, hadFirstDoubles, isSecondDoubles),
          diceResults: [
            roll1,
            roll2,
            ...condition.diceResults,
            if (passage != null) ...passage.diceResults,
          ],
          total: chosenRoll,
          interpretation: _buildInterpretation(
            _en,
            DungeonAreaType.fromRoll(chosenRoll),
            condition,
            passage,
            isDoubles,
            hadFirstDoubles,
            isSecondDoubles,
          ),
          timestamp: timestamp,
          metadata: {
            // Store complete data for reconstruction
            'roll1': roll1,
            'roll2': roll2,
            'chosenRoll': chosenRoll,
            // English text is kept for older app versions reading this data.
            'areaType': DungeonAreaType.fromRoll(chosenRoll).label(_en),
            'isDoubles': isDoubles,
            'hadFirstDoubles': hadFirstDoubles,
            'isSecondDoubles': isSecondDoubles,
            'stopMapGeneration': stopMapGeneration,
            // Condition data
            ...condition.flatMetadata('condition'),
            // Passage data (if present)
            if (passage != null) ...passage.flatMetadata('passage'),
          },
        );

  DungeonAreaType get areaType => DungeonAreaType.fromRoll(chosenRoll);

  String areaName(Translations t) => areaType.label(t);

  @override
  String get className => 'TwoPassAreaResult';

  @override
  String title(Translations t) =>
      _buildDescription(t, hadFirstDoubles, isSecondDoubles);

  @override
  String summary(Translations t) => _buildInterpretation(t, areaType, condition,
      passage, isDoubles, hadFirstDoubles, isSecondDoubles);

  factory TwoPassAreaResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);

    return TwoPassAreaResult(
      roll1: meta['roll1'] as int,
      roll2: meta['roll2'] as int,
      chosenRoll: meta['chosenRoll'] as int,
      isDoubles: meta['isDoubles'] as bool,
      hadFirstDoubles: meta['hadFirstDoubles'] as bool,
      isSecondDoubles: meta['isSecondDoubles'] as bool,
      stopMapGeneration: meta['stopMapGeneration'] as bool,
      condition: DungeonDetailResult.fromFlatMetadata(
          meta, 'condition', DungeonDetailKind.condition),
      passage: meta.containsKey('passageRoll')
          ? DungeonDetailResult.fromFlatMetadata(
              meta, 'passage', DungeonDetailKind.passage)
          : null,
      timestamp: timestamp,
    );
  }

  static String _buildDescription(
      Translations t, bool hadFirstDoubles, bool isSecondDoubles) {
    final titles = t.dungeon.results.twoPassTitle;
    if (isSecondDoubles) {
      return titles.stop;
    } else if (hadFirstDoubles) {
      return titles.afterDoubles;
    } else {
      return titles.beforeDoubles;
    }
  }

  static String _buildInterpretation(
    Translations t,
    DungeonAreaType areaType,
    DungeonDetailResult condition,
    DungeonDetailResult? passage,
    bool isDoubles,
    bool hadFirstDoubles,
    bool isSecondDoubles,
  ) {
    final r = t.dungeon.results;
    var text = r.withCondition(
        area: areaType.label(t), condition: condition.resultName(t));
    if (passage != null) {
      text = r.via(text: text, passage: passage.resultName(t));
    }
    if (isSecondDoubles) {
      text = r.secondDoubles(
          text: text, deadEnd: DungeonAreaType.smallChamber1Door.label(t));
    } else if (isDoubles && !hadFirstDoubles) {
      text = r.firstDoubles(text: text);
    }
    return text;
  }

  @override
  String toString() {
    final buffer = StringBuffer('Two-Pass: ${areaType.name}');
    if (isSecondDoubles) {
      buffer.write(' [STOP MAP GENERATION]');
    } else if (isDoubles && !hadFirstDoubles) {
      buffer.write(' [1st DOUBLES - switch to @-]');
    }
    return buffer.toString();
  }
}

/// Result of the Trap Procedure.
///
/// Trap Procedure workflow (from Juice instructions):
/// 1. BEFORE rolling encounter: decide if searching (10 min) or not
/// 2. If searching: Active Perception @+ vs DC
///    - Pass: AVOID (find and completely bypass the trap)
///    - Fail: LOCATE (find the trap, must disarm/bypass)
/// 3. If NOT searching: Passive Perception vs DC
///    - Pass: LOCATE (find the trap, must disarm/bypass)
///    - Fail: TRIGGER (suffer the consequences)
///
/// Notes:
/// - Searching takes 10 minutes
/// - Any action in a room takes 10 minutes
/// - Lingering >10 min in non-Safety room = roll another encounter (d6)
/// - For parties: only one character needs to search
///   - If no one searches, randomly pick who triggers on fail
class TrapProcedureResult extends RollResult {
  final DungeonTrapResult trap;
  final bool isSearching;
  final int dcRoll;
  final List<int> dcRolls;
  final int dc;
  final AdvantageType dcSkew;

  TrapProcedureResult({
    required this.trap,
    required this.isSearching,
    required this.dcRoll,
    required this.dcRolls,
    required this.dc,
    required this.dcSkew,
    DateTime? timestamp,
  }) : super(
          type: RollType.dungeon,
          description: _en.dungeon.results.trapProcedureTitle,
          diceResults: [
            ...trap.diceResults,
            ...dcRolls,
          ],
          total: dc,
          interpretation: _buildInterpretation(_en, trap, isSearching, dc, dcSkew),
          timestamp: timestamp,
          metadata: {
            // Trap data for reconstruction. English text is kept for older
            // app versions reading this data.
            'trapActionRoll': trap.actionRoll,
            'trapAction': trap.actionName(_en),
            'trapSubjectRoll': trap.subjectRoll,
            'trapSubject': trap.subjectName(_en),
            // Procedure data
            'isSearching': isSearching,
            'dcRoll': dcRoll,
            'dcRolls': dcRolls,
            'dc': dc,
            'dcSkew': dcSkew.name,
            'passOutcome': _passOutcome(isSearching).label(_en),
            'failOutcome': _failOutcome(isSearching).label(_en),
          },
        );

  @override
  String get className => 'TrapProcedureResult';

  @override
  String title(Translations t) => t.dungeon.results.trapProcedureTitle;

  @override
  String summary(Translations t) =>
      _buildInterpretation(t, trap, isSearching, dc, dcSkew);

  factory TrapProcedureResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final timestamp = DateTime.parse(json['timestamp'] as String);

    // Reconstruct trap
    final trap = DungeonTrapResult(
      actionRoll: meta['trapActionRoll'] as int,
      subjectRoll: meta['trapSubjectRoll'] as int,
    );

    return TrapProcedureResult(
      trap: trap,
      isSearching: meta['isSearching'] as bool,
      dcRoll: meta['dcRoll'] as int,
      dcRolls: (meta['dcRolls'] as List).cast<int>(),
      dc: meta['dc'] as int,
      dcSkew: AdvantageType.parse(meta['dcSkew']),
      timestamp: timestamp,
    );
  }

  static String _buildInterpretation(
    Translations t,
    DungeonTrapResult trap,
    bool isSearching,
    int dc,
    AdvantageType dcSkew,
  ) {
    final r = t.dungeon.results;
    final pass = _passOutcome(isSearching).label(t);
    final fail = _failOutcome(isSearching).label(t);
    return [
      trap.trapDescription(t),
      switch (dcSkew) {
        AdvantageType.none => r.perceptionDc(dc: dc),
        AdvantageType.advantage => r.perceptionDcEasy(dc: dc),
        AdvantageType.disadvantage => r.perceptionDcHard(dc: dc),
      },
      isSearching
          ? r.searching(pass: pass, fail: fail)
          : r.passive(pass: pass, fail: fail),
    ].join('\n');
  }

  static TrapOutcome _passOutcome(bool isSearching) =>
      isSearching ? TrapOutcome.avoid : TrapOutcome.locate;

  static TrapOutcome _failOutcome(bool isSearching) =>
      isSearching ? TrapOutcome.locate : TrapOutcome.trigger;

  /// What happens on a passed perception check
  TrapOutcome get passOutcome => _passOutcome(isSearching);

  /// What happens on a failed perception check
  TrapOutcome get failOutcome => _failOutcome(isSearching);

  @override
  String toString() {
    final buffer = StringBuffer('Trap: $trap');
    buffer.write(' [DC $dc]');
    buffer.write(isSearching ? ' (Search: Avoid/Locate)' : ' (Passive: Locate/Trigger)');
    return buffer.toString();
  }
}
