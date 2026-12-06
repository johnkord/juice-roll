import '../../i18n/strings.g.dart';
import '../roll_result.dart';
import 'random_event_result.dart' show TableWord;

/// Result of a Discover Meaning roll.
/// Uses adjective + noun tables (d20 each) to generate evocative phrases.
class DiscoverMeaningResult extends RollResult {
  final int adjectiveRoll;
  final TableWord adjectiveWord;
  final int nounRoll;
  final TableWord nounWord;

  DiscoverMeaningResult({
    required this.adjectiveRoll,
    required this.adjectiveWord,
    required this.nounRoll,
    required this.nounWord,
    DateTime? timestamp,
  }) : super(
          type: RollType.discoverMeaning,
          description: AppLocale.en.translations.meaning.results.title,
          diceResults: [adjectiveRoll, nounRoll],
          total: adjectiveRoll + nounRoll,
          interpretation:
              _phrase(AppLocale.en.translations, adjectiveWord, nounWord),
          timestamp: timestamp,
          metadata: {
            if (adjectiveWord.row != null) 'adjectiveRow': adjectiveWord.row,
            'adjectiveRoll': adjectiveRoll,
            if (nounWord.row != null) 'nounRow': nounWord.row,
            'nounRoll': nounRoll,
            // English text is kept for older app versions reading this data.
            'adjective': adjectiveWord
                .text(AppLocale.en.translations.meaning.adjectives),
            'noun': nounWord.text(AppLocale.en.translations.meaning.nouns),
          },
        );

  static String _phrase(Translations t, TableWord adjective, TableWord noun) =>
      t.meaning.phrase(
        adjective: adjective.text(t.meaning.adjectives),
        noun: noun.text(t.meaning.nouns),
      );

  @override
  String get className => 'DiscoverMeaningResult';

  @override
  String title(Translations t) => t.meaning.results.title;

  @override
  String summary(Translations t) => meaningText(t);

  String adjectiveText(Translations t) =>
      adjectiveWord.text(t.meaning.adjectives);

  String nounText(Translations t) => nounWord.text(t.meaning.nouns);

  /// The full meaning phrase, e.g. "Ancient Shadow".
  String meaningText(Translations t) => _phrase(t, adjectiveWord, nounWord);

  factory DiscoverMeaningResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final en = AppLocale.en.translations.meaning;
    final adjectiveRoll = meta['adjectiveRoll'] as int? ?? diceResults[0];
    final nounRoll = meta['nounRoll'] as int? ?? diceResults[1];
    return DiscoverMeaningResult(
      adjectiveRoll: adjectiveRoll,
      adjectiveWord: TableWord.read(meta,
          rowKey: 'adjectiveRow',
          textKey: 'adjective',
          english: en.adjectives,
          roll: adjectiveRoll),
      nounRoll: nounRoll,
      nounWord: TableWord.read(meta,
          rowKey: 'nounRow',
          textKey: 'noun',
          english: en.nouns,
          roll: nounRoll),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  // English until Expectation Check is localized: it shows and saves these.
  String get adjective => adjectiveText(AppLocale.en.translations);
  String get noun => nounText(AppLocale.en.translations);
  String get phrase => meaningText(AppLocale.en.translations);
  String get meaning => meaningText(AppLocale.en.translations);

  @override
  String toString() =>
      'Meaning: adjective ${adjectiveWord.row}, noun ${nounWord.row}';
}
