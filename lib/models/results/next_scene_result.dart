import '../../core/fate_dice_formatter.dart';
import '../../data/next_scene_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import '../roll_result_factory.dart';
import 'interrupt_plot_point_result.dart';
import 'json_utils.dart';
import 'random_event_result.dart';

export '../../data/next_scene_data.dart' show SceneType, SceneFocus;

/// Result of a Next Scene roll.
class NextSceneResult extends RollResult {
  final List<int> fateDice;
  final int fateSum;
  final SceneType sceneType;

  NextSceneResult({
    required this.fateDice,
    required this.fateSum,
    required this.sceneType,
    DateTime? timestamp,
  }) : super(
          type: RollType.nextScene,
          description: AppLocale.en.translations.nextScene.results.title,
          diceResults: fateDice,
          total: fateSum,
          interpretation: sceneType.label(AppLocale.en.translations),
          timestamp: timestamp,
          metadata: {
            'fateDice': fateDice,
            'fateSum': fateSum,
            'sceneType': sceneType.name,
            'requiresFollowUp': sceneType.requiresFollowUp,
            // English text is kept for older app versions reading this data.
            'followUpRoll': sceneType.followUpRoll(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'NextSceneResult';

  @override
  String title(Translations t) => t.nextScene.results.title;

  @override
  String summary(Translations t) => sceneType.label(t);

  factory NextSceneResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final fateDice = (meta['fateDice'] as List?)?.cast<int>() ??
                     (json['diceResults'] as List).cast<int>();
    return NextSceneResult(
      fateDice: fateDice,
      fateSum: meta['fateSum'] as int? ?? json['total'] as int,
      sceneType: SceneType.values.firstWhere(
        (e) => e.name == (meta['sceneType'] as String),
        orElse: () => SceneType.normal,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Get symbolic representation of the Fate dice.
  String get fateSymbols => FateDiceFormatter.diceToSymbols(fateDice);

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('Next Scene: [$fateSymbols]');
    buffer.write('  Result: ${sceneType.name}');
    return buffer.toString();
  }
}

/// Result of a Focus table roll (1d10).
class FocusResult extends RollResult {
  final int roll;
  final TableWord focusWord;

  FocusResult({
    required this.roll,
    required this.focusWord,
    DateTime? timestamp,
  }) : super(
          type: RollType.nextScene,
          description: AppLocale.en.translations.nextScene.results.focusTitle,
          diceResults: [roll],
          total: roll,
          interpretation:
              focusWord.text(AppLocale.en.translations.nextScene.focuses),
          timestamp: timestamp,
          metadata: {
            if (focusWord.row != null) 'focusRow': focusWord.row,
            'roll': roll,
            // English text is kept for older app versions reading this data.
            'focus': focusWord.text(AppLocale.en.translations.nextScene.focuses),
          },
        );

  @override
  String get className => 'FocusResult';

  @override
  String title(Translations t) => t.nextScene.results.focusTitle;

  @override
  String summary(Translations t) => focusText(t);

  String focusText(Translations t) => focusWord.text(t.nextScene.focuses);

  /// The rolled focus, or null for an old session whose text matched no row.
  SceneFocus? get sceneFocus {
    final row = focusWord.row;
    return row == null ? null : SceneFocus.fromRoll(row);
  }

  // English until NPC Action is localized: it expands the focus by name.
  String get focus => focusText(AppLocale.en.translations);

  factory FocusResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final roll = meta['roll'] as int? ?? (json['diceResults'] as List).first as int;
    return FocusResult(
      roll: roll,
      focusWord: TableWord.read(meta,
          rowKey: 'focusRow',
          textKey: 'focus',
          english: AppLocale.en.translations.nextScene.focuses,
          roll: roll),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Focus: row ${focusWord.row}';
}

/// Result of a Next Scene roll with automatic follow-up.
class NextSceneWithFollowUpResult extends RollResult {
  final NextSceneResult sceneResult;
  final FocusResult? focusResult;
  final IdeaResult? ideaResult;
  final InterruptPlotPointResult? plotPointResult;

  /// Follow-up text from sessions saved before follow-ups were stored as
  /// results. Shown as-is.
  final String? legacyFollowUpText;

  NextSceneWithFollowUpResult({
    required this.sceneResult,
    this.focusResult,
    this.ideaResult,
    this.plotPointResult,
    this.legacyFollowUpText,
    List<int> legacyFollowUpDice = const [],
    DateTime? timestamp,
  }) : super(
          type: RollType.nextScene,
          description: AppLocale.en.translations.nextScene.results.title,
          diceResults: [
            ...sceneResult.fateDice,
            if (focusResult != null) focusResult.roll,
            if (ideaResult != null) ...[ideaResult.modifierRoll, ideaResult.ideaRoll],
            if (plotPointResult != null) ...[plotPointResult.categoryRoll, plotPointResult.eventRoll],
            ...legacyFollowUpDice,
          ],
          total: sceneResult.fateSum,
          interpretation: _buildInterpretation(AppLocale.en.translations,
              sceneResult, focusResult, ideaResult, plotPointResult,
              legacyFollowUpText),
          timestamp: timestamp,
          metadata: {
            'sceneType': sceneResult.sceneType.name,
            'fateDice': sceneResult.fateDice,
            'fateSum': sceneResult.fateSum,
            if (focusResult != null) 'focusResult': focusResult.toJson(),
            if (ideaResult != null) 'ideaResult': ideaResult.toJson(),
            if (plotPointResult != null)
              'plotPointResult': plotPointResult.toJson(),
            if (legacyFollowUpText != null)
              'legacyFollowUp': legacyFollowUpText,
            // English text is kept for older app versions reading this data.
            if (focusResult != null) 'focus': focusResult.focus,
            if (ideaResult != null)
              'idea': ideaResult.phrase(AppLocale.en.translations),
            if (plotPointResult != null)
              'plotPoint': plotPointResult.summary(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'NextSceneWithFollowUpResult';

  @override
  String title(Translations t) => t.nextScene.results.title;

  @override
  String summary(Translations t) => _buildInterpretation(t, sceneResult,
      focusResult, ideaResult, plotPointResult, legacyFollowUpText);

  factory NextSceneWithFollowUpResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final fateDice = (meta['fateDice'] as List?)?.cast<int>() ??
                     diceResults.take(2).toList();
    final timestamp = DateTime.parse(json['timestamp'] as String);

    RollResult? child(String key) {
      final childJson = safeMap(meta[key]);
      return childJson == null ? null : RollResultFactory.fromJson(childJson);
    }

    var focus = child('focusResult');
    final idea = child('ideaResult');
    final plotPoint = child('plotPointResult');
    String? legacyText;
    var legacyDice = const <int>[];
    if (focus == null && idea == null && plotPoint == null) {
      // Saved before follow-ups were stored as results: only text is left.
      final focusRow =
          legacyRow(AppLocale.en.translations.nextScene.focuses, meta['focus']);
      if (focusRow != null) {
        focus = FocusResult(
            roll: focusRow, focusWord: TableWord(focusRow), timestamp: timestamp);
      } else {
        legacyText = (meta['legacyFollowUp'] ??
            meta['focus'] ??
            meta['idea'] ??
            meta['plotPoint']) as String?;
        legacyDice = diceResults.skip(fateDice.length).toList();
      }
    }

    return NextSceneWithFollowUpResult(
      sceneResult: NextSceneResult(
        fateDice: fateDice,
        fateSum: meta['fateSum'] as int? ?? fateDice.fold(0, (a, b) => a + b),
        sceneType: SceneType.values.firstWhere(
          (e) => e.name == (meta['sceneType'] as String),
          orElse: () => SceneType.normal,
        ),
        timestamp: timestamp,
      ),
      focusResult: focus is FocusResult ? focus : null,
      ideaResult: idea is IdeaResult ? idea : null,
      plotPointResult: plotPoint is InterruptPlotPointResult ? plotPoint : null,
      legacyFollowUpText: legacyText,
      legacyFollowUpDice: legacyDice,
      timestamp: timestamp,
    );
  }

  static String _buildInterpretation(
    Translations t,
    NextSceneResult scene,
    FocusResult? focus,
    IdeaResult? idea,
    InterruptPlotPointResult? plotPoint,
    String? legacyFollowUpText,
  ) {
    var text = scene.sceneType.label(t);
    for (final followUp in [
      focus?.focusText(t),
      idea?.phrase(t),
      plotPoint?.summary(t),
      legacyFollowUpText,
    ]) {
      if (followUp != null) {
        text = t.nextScene.results.withFollowUp(scene: text, followUp: followUp);
      }
    }
    return text;
  }

  /// Get the follow-up text for display.
  String? followUpText(Translations t) {
    if (focusResult != null) {
      return focusResult!.focusText(t);
    }
    if (ideaResult != null) {
      return ideaResult!.phrase(t);
    }
    if (plotPointResult != null) {
      return plotPointResult!.summary(t);
    }
    return legacyFollowUpText;
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('Next Scene: [${sceneResult.fateSymbols}]');
    buffer.writeln('  Result: ${sceneResult.sceneType.name}');
    if (focusResult != null) {
      buffer.writeln('  Focus: row ${focusResult!.focusWord.row}');
    }
    if (ideaResult != null) {
      buffer.writeln('  Idea: $ideaResult');
    }
    if (plotPointResult != null) {
      buffer.write('  Plot Point: ${plotPointResult!.category} - ${plotPointResult!.event}');
    }
    return buffer.toString();
  }
}
