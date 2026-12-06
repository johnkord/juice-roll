import '../../data/extended_npc_conversation_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'details_result.dart' show SkewType;

String _informationLine(Translations t, int typeRoll, int topicRoll) =>
    t.conversation.informationLine(
      type: informationTypeForRoll(t, typeRoll),
      topic: informationTopicForRoll(t, topicRoll),
    );

/// Result of rolling Information (2d100: Type + Topic).
///
/// Stores only the rolls: sessions saved before localization have them too,
/// so the text is rebuilt from rolls in every language.
class InformationResult extends RollResult {
  final int typeRoll;
  final int topicRoll;

  InformationResult({
    required this.typeRoll,
    required this.topicRoll,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: AppLocale.en.translations.conversation.results.informationTitle,
          diceResults: [typeRoll, topicRoll],
          total: typeRoll + topicRoll,
          interpretation: _informationLine(AppLocale.en.translations, typeRoll, topicRoll),
          timestamp: timestamp,
          metadata: {
            'typeRoll': typeRoll,
            'topicRoll': topicRoll,
            // English text is kept for older app versions reading this data.
            'informationType': informationTypeForRoll(AppLocale.en.translations, typeRoll),
            'topic': informationTopicForRoll(AppLocale.en.translations, topicRoll),
          },
        );

  @override
  String get className => 'InformationResult';

  @override
  String title(Translations t) => t.conversation.results.informationTitle;

  @override
  String summary(Translations t) => _informationLine(t, typeRoll, topicRoll);

  String informationType(Translations t) => informationTypeForRoll(t, typeRoll);

  String topic(Translations t) => informationTopicForRoll(t, topicRoll);

  factory InformationResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return InformationResult(
      typeRoll: meta['typeRoll'] as int? ?? diceResults[0],
      topicRoll: meta['topicRoll'] as int? ?? diceResults[1],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Information: type $typeRoll, topic $topicRoll';
}

/// Result of rolling Companion Response (1d100).
class CompanionResponseResult extends RollResult {
  final int roll;
  final SkewType skew;
  final List<int> allRolls;

  CompanionResponseResult({
    required this.roll,
    required this.skew,
    required this.allRolls,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: _titleFor(AppLocale.en.translations, skew),
          diceResults: allRolls,
          total: roll,
          interpretation: companionResponseForRoll(AppLocale.en.translations, roll),
          timestamp: timestamp,
          metadata: {
            'roll': roll,
            'skew': skew.name,
            // English text is kept for older app versions reading this data.
            'response': companionResponseForRoll(AppLocale.en.translations, roll),
            'favor': CompanionFavor.fromRoll(roll).label(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'CompanionResponseResult';

  @override
  String title(Translations t) => _titleFor(t, skew);

  @override
  String summary(Translations t) => response(t);

  String response(Translations t) => companionResponseForRoll(t, roll);

  factory CompanionResponseResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return CompanionResponseResult(
      roll: meta['roll'] as int? ?? diceResults[0],
      skew: SkewType.values.firstWhere(
        (s) => s.name == meta['skew'],
        orElse: () => SkewType.none,
      ),
      allRolls: diceResults,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String _titleFor(Translations t, SkewType skew) {
    final r = t.conversation.results;
    return switch (skew) {
      SkewType.advantage => r.companionTitleInFavor,
      SkewType.disadvantage => r.companionTitleOpposed,
      SkewType.none => r.companionTitle,
    };
  }

  /// How much the response favors the plan.
  CompanionFavor get favor => CompanionFavor.fromRoll(roll);

  @override
  String toString() => 'Companion Response: $roll (${favor.name})';
}

/// Result of rolling Extended NPC Dialog Topic (1d100).
class DialogTopicResult extends RollResult {
  final int roll;

  DialogTopicResult({
    required this.roll,
    DateTime? timestamp,
  }) : super(
          type: RollType.npcAction,
          description: AppLocale.en.translations.conversation.results.dialogTopicTitle,
          diceResults: [roll],
          total: roll,
          interpretation: dialogTopicForRoll(AppLocale.en.translations, roll),
          timestamp: timestamp,
          metadata: {
            'roll': roll,
            // English text is kept for older app versions reading this data.
            'topic': dialogTopicForRoll(AppLocale.en.translations, roll),
          },
        );

  @override
  String get className => 'DialogTopicResult';

  @override
  String title(Translations t) => t.conversation.results.dialogTopicTitle;

  @override
  String summary(Translations t) => topic(t);

  String topic(Translations t) => dialogTopicForRoll(t, roll);

  factory DialogTopicResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    return DialogTopicResult(
      roll: meta['roll'] as int? ?? diceResults[0],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() => 'Dialog Topic: $roll';
}
