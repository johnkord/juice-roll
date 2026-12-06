import '../../data/dialog_generator_data.dart';
import '../../i18n/strings.g.dart';
import '../roll_result.dart';

/// Result of a dialog generation.
/// Part of the 5x5 Dialog Grid mini-game for NPC conversations.
class DialogResult extends RollResult {
  final int directionRoll;
  final int subjectRoll;
  final DialogDirection direction;
  final DialogTone tone;
  final DialogSubject subject;
  final int oldRow;
  final int oldCol;
  final DialogFragment oldFragment;
  final int newRow;
  final int newCol;
  final DialogFragment newFragment;
  final bool isPast;
  final bool isDoubles;

  DialogResult({
    required this.directionRoll,
    required this.subjectRoll,
    required this.direction,
    required this.tone,
    required this.subject,
    required this.oldRow,
    required this.oldCol,
    required this.oldFragment,
    required this.newRow,
    required this.newCol,
    required this.newFragment,
    required this.isPast,
    required this.isDoubles,
    DateTime? timestamp,
  }) : super(
          type: RollType.dialog,
          description: AppLocale.en.translations.dialogGenerator.results.title,
          diceResults: [directionRoll, subjectRoll],
          total: directionRoll + subjectRoll,
          interpretation: _buildInterpretation(
            AppLocale.en.translations,
            tone,
            subject,
            newFragment,
            isPast,
            isDoubles,
          ),
          timestamp: timestamp,
          metadata: {
            'direction': direction.name,
            'directionRoll': directionRoll,
            'toneId': tone.name,
            'subjectId': subject.name,
            'subjectRoll': subjectRoll,
            'oldFragmentId': oldFragment.name,
            'oldRow': oldRow,
            'oldCol': oldCol,
            'newFragmentId': newFragment.name,
            'isPast': isPast,
            'isDoubles': isDoubles,
            'row': newRow,
            'col': newCol,
            // English text is kept for older app versions reading this data.
            'tone': tone.label(AppLocale.en.translations),
            'subject': subject.label(AppLocale.en.translations),
            'oldFragment': oldFragment.label(AppLocale.en.translations),
            'newFragment': newFragment.label(AppLocale.en.translations),
            'fragmentDescription':
                newFragment.description(AppLocale.en.translations),
          },
        );

  @override
  String get className => 'DialogResult';

  @override
  String title(Translations t) => t.dialogGenerator.results.title;

  @override
  String summary(Translations t) =>
      _buildInterpretation(t, tone, subject, newFragment, isPast, isDoubles);

  factory DialogResult.fromJson(Map<String, dynamic> json) {
    final meta = json['metadata'] as Map<String, dynamic>;
    final diceResults = (json['diceResults'] as List).cast<int>();
    final directionRoll = meta['directionRoll'] as int? ?? diceResults[0];
    final subjectRoll = meta['subjectRoll'] as int? ?? diceResults[1];
    final oldRow = meta['oldRow'] as int? ?? 2;
    final oldCol = meta['oldCol'] as int? ?? 2;
    final newRow = meta['row'] as int;
    final newCol = meta['col'] as int;
    return DialogResult(
      directionRoll: directionRoll,
      subjectRoll: subjectRoll,
      direction: DialogDirection.parse(meta['direction'] as String?) ??
          DialogDirection.fromRoll(directionRoll),
      tone: DialogTone.parse(
            name: meta['toneId'] as String?,
            legacyLabel: meta['tone'] as String?,
          ) ??
          DialogTone.fromRoll(directionRoll),
      subject: DialogSubject.parse(
            name: meta['subjectId'] as String?,
            legacyLabel: meta['subject'] as String?,
          ) ??
          DialogSubject.fromRoll(subjectRoll),
      oldRow: oldRow,
      oldCol: oldCol,
      oldFragment: DialogFragment.parse(
            name: meta['oldFragmentId'] as String?,
            legacyLabel: meta['oldFragment'] as String?,
          ) ??
          grid[oldRow][oldCol],
      newRow: newRow,
      newCol: newCol,
      newFragment: DialogFragment.parse(
            name: meta['newFragmentId'] as String?,
            legacyLabel: meta['newFragment'] as String?,
          ) ??
          grid[newRow][newCol],
      isPast: meta['isPast'] as bool,
      isDoubles: meta['isDoubles'] as bool,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  static String _buildInterpretation(
    Translations t,
    DialogTone tone,
    DialogSubject subject,
    DialogFragment fragment,
    bool isPast,
    bool isDoubles,
  ) {
    final r = t.dialogGenerator.results;
    if (isDoubles) {
      return r.doubles(tone: tone.label(t), subject: subject.label(t));
    }
    return r.move(
      fragment: fragment.label(t),
      tense: tenseLabel(t, isPast),
      tone: tone.label(t),
      subject: subject.label(t),
    );
  }

  static String tenseLabel(Translations t, bool isPast) =>
      isPast ? t.dialogGenerator.tenses.past : t.dialogGenerator.tenses.present;

  /// Explains the fragment the conversation moved to.
  String fragmentDescription(Translations t) => newFragment.description(t);

  /// Whether the conversation should end.
  bool get conversationEnds => isDoubles;

  /// Get a movement description
  String movementDescription(Translations t) {
    final r = t.dialogGenerator.results;
    if (isDoubles) return r.movementEnds;
    return r.movement(
      from: oldFragment.label(t),
      arrow: direction.arrow,
      to: newFragment.label(t),
    );
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.write('Dialog ($directionRoll,$subjectRoll): ');
    if (isDoubles) {
      buffer.write('DOUBLES - Conversation Ends');
    } else {
      buffer.write('${oldFragment.name} → ${newFragment.name}');
      buffer.write(' [${tone.name}/${subject.name}]');
      if (isPast) buffer.write(' (Past)');
    }
    return buffer.toString();
  }
}
