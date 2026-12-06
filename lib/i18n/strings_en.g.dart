///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$about$en about = Translations$about$en.internal(_root);
	late final Translations$challenge$en challenge = Translations$challenge$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$conversation$en conversation = Translations$conversation$en.internal(_root);
	late final Translations$details$en details = Translations$details$en.internal(_root);
	late final Translations$dialogGenerator$en dialogGenerator = Translations$dialogGenerator$en.internal(_root);
	late final Translations$dice$en dice = Translations$dice$en.internal(_root);
	late final Translations$dungeon$en dungeon = Translations$dungeon$en.internal(_root);
	late final Translations$expectationCheck$en expectationCheck = Translations$expectationCheck$en.internal(_root);
	late final Translations$fateCheck$en fateCheck = Translations$fateCheck$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$icons$en icons = Translations$icons$en.internal(_root);
	late final Translations$immersion$en immersion = Translations$immersion$en.internal(_root);
	late final Translations$ironsworn$en ironsworn = Translations$ironsworn$en.internal(_root);
	late final Translations$location$en location = Translations$location$en.internal(_root);
	late final Translations$meaning$en meaning = Translations$meaning$en.internal(_root);
	late final Translations$monster$en monster = Translations$monster$en.internal(_root);
	late final Translations$names$en names = Translations$names$en.internal(_root);
	late final Translations$nextScene$en nextScene = Translations$nextScene$en.internal(_root);
	late final Translations$npcAction$en npcAction = Translations$npcAction$en.internal(_root);
	late final Translations$payThePrice$en payThePrice = Translations$payThePrice$en.internal(_root);
	late final Translations$plotPoint$en plotPoint = Translations$plotPoint$en.internal(_root);
	late final Translations$quest$en quest = Translations$quest$en.internal(_root);
	late final Translations$randomEvent$en randomEvent = Translations$randomEvent$en.internal(_root);
	late final Translations$results$en results = Translations$results$en.internal(_root);
	late final Translations$scale$en scale = Translations$scale$en.internal(_root);
	late final Translations$sessions$en sessions = Translations$sessions$en.internal(_root);
	late final Translations$settlement$en settlement = Translations$settlement$en.internal(_root);
	late final Translations$treasure$en treasure = Translations$treasure$en.internal(_root);
	late final Translations$wilderness$en wilderness = Translations$wilderness$en.internal(_root);
}

// Path: about
class Translations$about$en {
	Translations$about$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// About dialog title. "Juice" is the oracle's brand name, usually not translated.
	///
	/// en: 'About Juice'
	String get title => 'About Juice';

	late final Translations$about$whatIsJuice$en whatIsJuice = Translations$about$whatIsJuice$en.internal(_root);
	late final Translations$about$creator$en creator = Translations$about$creator$en.internal(_root);
	late final Translations$about$developer$en developer = Translations$about$developer$en.internal(_root);

	/// en: 'Happy adventuring!'
	String get footer => 'Happy adventuring!';
}

// Path: challenge
class Translations$challenge$en {
	Translations$challenge$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Challenge table, physical column, d10 rows 1-10 in roll order (row 10 is the 0 face). Skill names as in D&D-style games. Stays in this order.
	List<String> get physicalSkills => [
		'Medicine',
		'Survival',
		'Animal Handling',
		'Performance',
		'Intimidation',
		'Perception',
		'Sleight of Hand',
		'Stealth',
		'Acrobatics',
		'Athletics',
	];

	/// Challenge table, mental column, d10 rows 1-10 in roll order (row 10 is the 0 face). Stays in this order.
	List<String> get mentalSkills => [
		'Tool',
		'Nature',
		'Investigate',
		'Persuasion',
		'Deception',
		'Language',
		'Religion',
		'Arcana',
		'History',
		'Insight',
	];

	/// Kind of challenge. Shown on dialog buttons.
	late final Translations$challenge$types$en types = Translations$challenge$types$en.internal(_root);

	/// How a DC was rolled. Joined with dice notation through results.dcMethod.
	late final Translations$challenge$dcMethods$en dcMethods = Translations$challenge$dcMethods$en.internal(_root);

	/// Plain-language band for a percentage chance, from lowest to highest.
	late final Translations$challenge$chances$en chances = Translations$challenge$chances$en.internal(_root);

	late final Translations$challenge$results$en results = Translations$challenge$results$en.internal(_root);
	late final Translations$challenge$display$en display = Translations$challenge$display$en.internal(_root);
	late final Translations$challenge$dialog$en dialog = Translations$challenge$dialog$en.internal(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Create'
	String get create => 'Create';

	/// Snackbar action: switch to the session that was just imported
	///
	/// en: 'Switch'
	String get switchTo => 'Switch';

	/// This language's own name, written in this language. Shown in the language picker.
	///
	/// en: 'English'
	String get languageName => 'English';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Language setting not saved. Please try again.'
	String get languageSaveFailed => 'Language setting not saved. Please try again.';

	/// Language picker option: follow the device language
	///
	/// en: 'System default'
	String get systemLanguage => 'System default';

	/// How long ago something happened. Shown in tight spaces: keep it short.
	late final Translations$common$relativeTime$en relativeTime = Translations$common$relativeTime$en.internal(_root);

	/// Full timestamp. {date} and {time} are already formatted for the current language.
	///
	/// en: '{date} at {time}'
	String dateAtTime({required Object date, required Object time}) => '${date} at ${time}';
}

// Path: conversation
class Translations$conversation$en {
	Translations$conversation$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Extended NPC Conversation, Type of Information, d100. Row 1 covers rolls 1-3, row 2 rolls 4-6, and so on; the last row is roll 100. Each row is the first half of a sentence. It is followed by a row of informationTopics through informationLine, e.g. "A connection between a PC and" + "a beloved NPC". Rows end with a word that needs a continuation (and, involving, of, about). Pick forms that read well before any topic, or change informationLine (e.g. to "{type}: {topic}") if they can't agree.
	List<String> get informationTypes => [
		'A connection between a PC and',
		'A connection between an antagonist and',
		'A connection between an NPC and',
		'A financial boon involving',
		'A financial loss involving',
		'A gain in influence involving',
		'A loss of influence involving',
		'A loss of opportunity involving',
		'A material boon involving',
		'A material loss involving',
		'A mental boon involving',
		'A mental loss involving',
		'A negative change in',
		'A physical boon involving',
		'A physical loss involving',
		'A positive change in',
		'A significant insight related to',
		'A spiritual boon involving',
		'A spiritual loss involving',
		'An additional opportunity involving',
		'An alteration of',
		'An ambush concerning',
		'An emotional boon involving',
		'An emotional loss involving',
		'Historical/background knowledge about',
		'Negative news about',
		'Positive news about',
		'The acquisition of an ability involving',
		'The acquisition of authority involving',
		'The identity of',
		'The location of',
		'The loss of an ability involving',
		'The loss of authority involving',
		'The truth is the exact opposite of what the PCs thought about',
	];

	/// Extended NPC Conversation, Topic of Information, d100, rows like informationTypes (3 rolls each, last row is roll 100). Second half of the sentence, shown after a row of informationTypes, e.g. "a beloved NPC" after "A connection between a PC and". Starts lowercase because it continues a sentence.
	List<String> get informationTopics => [
		'a beloved NPC',
		'a benefactor for the PCs',
		'a combative NPC',
		'a dangerous location for the PCs',
		'a despised NPC',
		'a distant location',
		'a group supportive to the PCs',
		'a main antagonist',
		'a necessary artifact for fulfilling a vow',
		'a necessary object to complete a vow',
		'a person with important information about a side quest',
		'a person with important information about an important thread',
		'a previously unknown character connected to the plot',
		'a safe location for the PCs',
		'a secret enemy hideout',
		'a single PC',
		'a special status for a main antagonist',
		'a special status for a PC',
		'a special status for an NPC',
		'a traitor to the PCs',
		'an enemy leader',
		'an enemy servant',
		'an enemy spy',
		'an enemy stronghold',
		'an enemy who is now an ally',
		'an enemy\'s current plan',
		'an enemy\'s future plan',
		'an important thread',
		'an oppositional group that is not a main antagonist',
		'the current setting',
		'the current short-term goal',
		'the PCs as a whole',
		'the road or passage to the next location',
		'a foundational truth of the world',
	];

	/// Joins a row of informationTypes with a row of informationTopics into one sentence. Change the order or add punctuation if your language needs it.
	///
	/// en: '{type} {topic}'
	String informationLine({required Object type, required Object topic}) => '${type} ${topic}';

	/// Extended NPC Conversation, Companion Response, d100. Row 1 covers rolls 1-2, row 2 rolls 3-4, and so on. A companion's reply to "the plan", ordered from opposed (first rows) to in favor (last rows). Shown alone. "..." marks a gap the player fills in.
	List<String> get companionResponses => [
		'You must be joking if you think I\'ll do that.',
		'I refuse to go along with that plan.',
		'That would never work because... There must be a better way.',
		'No way, that\'s too...',
		'What benefit could... possibly bring us?',
		'I\'m not comfortable with that idea.',
		'We need to spend more time here doing...',
		'Don\'t you think there\'s the risk of...?',
		'Do we have enough... to do that?',
		'It\'s one option, but I would prefer to...',
		'You go ahead. I\'ll join you later.',
		'I have my doubts, but maybe if we tweak it a bit...',
		'I don\'t think that is right...',
		'Yes, but first we have to...',
		'There are other priorities to take care of first.',
		'I\'m willing to give it a shot, but we need a backup plan.',
		'Okay, I\'ll go along with it, but only if we take precautions.',
		'I\'m in, but let\'s be careful not to overlook the consequences.',
		'I don\'t see this ending well.',
		'Can we also...?',
		'Wait, what if we do the exact opposite?',
		'What if we take a completely unexpected route to get to...?',
		'I\'ve got a wild plan that just might work...',
		'Yes, but how about we surprise them with...',
		'We can do that, but we have to tone down the...',
		'Who would that benefit?',
		'What is the next step?',
		'When should we...?',
		'Where should we...?',
		'How do you plan on...?',
		'What do you want?',
		'You just figured this out?',
		'Did you consider...?',
		'Ha!',
		'That\'s a bit unfair.',
		'That is a really bad idea!',
		'There is something I need to tell you...',
		'Why is this happening?',
		'This is all very overwhelming!',
		'Help!',
		'Watch out!',
		'Let\'s go!',
		'I want to go home!',
		'Now is not a good time!',
		'Sure, I\'m on board with that.',
		'Sounds good, I\'m in.',
		'I\'m willing to give it a try.',
		'Let\'s do it, no objections here.',
		'Okay, I\'m with you on this one.',
		'I\'m ready, let\'s go for it.',
	];

	/// Extended NPC Conversation, Dialog Topic, d100. Row 1 covers rolls 1-2, row 2 rolls 3-4, and so on. What NPCs are talking about. Shown alone, as a heading.
	List<String> get dialogTopics => [
		'A PC secret that has been made known',
		'A personal injury',
		'A recent change in the family of an NPC',
		'A recent change in their own family',
		'A recent inaction and the consequences',
		'A significant death',
		'A source of wealth',
		'A specific location',
		'An enemy secret that has been made known',
		'Common knowledge about an enemy',
		'Current events',
		'Famous people',
		'Famous places',
		'General knowledge of a region',
		'Important political connections',
		'Important social connections',
		'Information that has recently been discovered',
		'Ingenious or outlandish ideas',
		'Items of importance',
		'Legends of heroic deeds',
		'Legends of relics',
		'Local warbands',
		'Particular equipment of a trade, craft, or occupation',
		'Particular skills of a trade, craft, or occupation',
		'Powerful people',
		'Recent political changes',
		'Reported sightings of the First Born',
		'Rumors of a PC\'s past',
		'Rumors of an NPC\'s past',
		'Shifting political alliances',
		'Small jobs or side quests that need to be done',
		'The acquisition of knowledge',
		'The background of a PC',
		'The background of an NPC',
		'The background of the community',
		'The culture of the community',
		'The current leadership',
		'The distribution of wealth',
		'The failures of a PC',
		'The failures of an NPC',
		'The future of the community',
		'The most valuable experiences',
		'The quickest way to fame',
		'The value of experience',
		'Their own background',
		'Their own failures',
		'Upcoming events',
		'Useful contacts',
		'Where the power lies',
		'Why the leadership needs to change',
	];

	/// How much a companion response favors the plan. Rolls 1-20, 21-40, 41-60, 61-80, 81-100.
	late final Translations$conversation$favor$en favor = Translations$conversation$favor$en.internal(_root);

	late final Translations$conversation$results$en results = Translations$conversation$results$en.internal(_root);
	late final Translations$conversation$display$en display = Translations$conversation$display$en.internal(_root);
	late final Translations$conversation$dialog$en dialog = Translations$conversation$dialog$en.internal(_root);
}

// Path: details
class Translations$details$en {
	Translations$details$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Names of the Details tables. Shown as result titles in the history.
	late final Translations$details$types$en types = Translations$details$types$en.internal(_root);

	/// Details table, color column, d10 rows 1-10 in roll order (a 0 on the die is row 10). full is shown alone, e.g. "Crimson Red". short is the first word, used in names like "The Crimson Hourglass" (settlement establishments).
	List<DetailColor> get colors => [
		Translations$details$colors$0$en.internal(_root),
		Translations$details$colors$1$en.internal(_root),
		Translations$details$colors$2$en.internal(_root),
		Translations$details$colors$3$en.internal(_root),
		Translations$details$colors$4$en.internal(_root),
		Translations$details$colors$5$en.internal(_root),
		Translations$details$colors$6$en.internal(_root),
		Translations$details$colors$7$en.internal(_root),
		Translations$details$colors$8$en.internal(_root),
		Translations$details$colors$9$en.internal(_root),
	];

	/// Details table, property column, d10 rows 1-10. Shown with an intensity: "{property} ({intensity})", e.g. "Age (Major)".
	List<String> get properties => [
		'Age',
		'Durability',
		'Familiarity',
		'Power',
		'Quality',
		'Rarity',
		'Size',
		'Style',
		'Value',
		'Weight',
	];

	/// Property intensity, d6 rows 1-6 from weakest to strongest. Shown after a property: "Age (Major)".
	List<String> get intensities => [
		'Minimal',
		'Minor',
		'Mundane',
		'Moderate',
		'Major',
		'Maximum',
	];

	/// Shown for an intensity that is not on the d6 table (damaged saved data).
	///
	/// en: 'Unknown'
	String get unknownIntensity => 'Unknown';

	/// Details table, detail column, d10 rows 1-10. PC = player character, NPC = non-player character, Thread = an open plot line or quest.
	late final Translations$details$modifiers$en modifiers = Translations$details$modifiers$en.internal(_root);

	/// Details table, history column, d10 rows 1-10 from the distant past to the present moment.
	List<String> get histories => [
		'Backstory',
		'Past Thread',
		'Previous Thread',
		'Past Scene',
		'Previous Scene',
		'Current Thread',
		'Past Action',
		'Current Scene',
		'Previous Action',
		'Current Action',
	];

	late final Translations$details$guidance$en guidance = Translations$details$guidance$en.internal(_root);
	late final Translations$details$results$en results = Translations$details$results$en.internal(_root);
	late final Translations$details$dialog$en dialog = Translations$details$dialog$en.internal(_root);
}

// Path: dialogGenerator
class Translations$dialogGenerator$en {
	Translations$dialogGenerator$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Dialog Grid cells: the kind of thing the NPC says. Shown in a small grid cell, keep them to one short word.
	late final Translations$dialogGenerator$fragments$en fragments = Translations$dialogGenerator$fragments$en.internal(_root);

	/// One line under the fragment name, explaining it.
	late final Translations$dialogGenerator$fragmentDescriptions$en fragmentDescriptions = Translations$dialogGenerator$fragmentDescriptions$en.internal(_root);

	/// Tone of the NPC, from the first d10. Inserted into results.move and results.doubles as {tone}.
	late final Translations$dialogGenerator$tones$en tones = Translations$dialogGenerator$tones$en.internal(_root);

	/// Who the NPC talks about, from the second d10. You = the PC, Me = the NPC itself, Them = third parties, Us = both. Inserted into results.move and results.doubles as {subject}.
	late final Translations$dialogGenerator$subjects$en subjects = Translations$dialogGenerator$subjects$en.internal(_root);

	/// Whether the NPC talks about the past (top two grid rows) or the present.
	late final Translations$dialogGenerator$tenses$en tenses = Translations$dialogGenerator$tenses$en.internal(_root);

	late final Translations$dialogGenerator$results$en results = Translations$dialogGenerator$results$en.internal(_root);
	late final Translations$dialogGenerator$display$en display = Translations$dialogGenerator$display$en.internal(_root);
	late final Translations$dialogGenerator$dialog$en dialog = Translations$dialogGenerator$dialog$en.internal(_root);
}

// Path: dice
class Translations$dice$en {
	Translations$dice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$dice$results$en results = Translations$dice$results$en.internal(_root);
	late final Translations$dice$dialog$en dialog = Translations$dice$dialog$en.internal(_root);
}

// Path: dungeon
class Translations$dungeon$en {
	Translations$dungeon$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Dungeon Next Area table, d10. Passage is rolled on both 1 and 10. smallChamber1Door is also the dead end every unrevealed path becomes when a two-pass map stops.
	late final Translations$dungeon$areaTypes$en areaTypes = Translations$dungeon$areaTypes$en.internal(_root);

	/// Dungeon passage table, d10 (d6 for linear dungeons), rows in roll order. Shown after "Passage: ".
	List<String> get passages => [
		'Dead End',
		'Narrow Crawlspace',
		'Bridge',
		'Long',
		'Wide',
		'Expected',
		'Right Angle Turn',
		'Side Passage',
		'3-Way Intersection',
		'4-Way Intersection',
	];

	/// Dungeon room condition table, d10 (d6 for unoccupied rooms), from worst to best. Shown after "Condition: " and in parentheses after an area.
	List<String> get conditions => [
		'Partially Collapsed',
		'Holes in Floor',
		'Flooded',
		'Ashes / Burned',
		'Damaged',
		'Expected',
		'Stripped Bare',
		'Used as Campsite',
		'Converted to Other Use',
		'Pristine',
	];

	late final Translations$dungeon$names$en names = Translations$dungeon$names$en.internal(_root);

	/// Dungeon encounter table, d10 (d6 when lingering), in roll order.
	late final Translations$dungeon$encounters$en encounters = Translations$dungeon$encounters$en.internal(_root);

	late final Translations$dungeon$monster$en monster = Translations$dungeon$monster$en.internal(_root);
	late final Translations$dungeon$trap$en trap = Translations$dungeon$trap$en.internal(_root);

	/// Dungeon feature table, d10.
	List<String> get features => [
		'Library',
		'Mural',
		'Mushrooms',
		'Prison',
		'Runes',
		'Shrine',
		'Storage',
		'Vault',
		'Well',
		'Workshop',
	];

	/// Names of single dungeon tables. Used in result titles: results.detailTitle and results.detailWithDice.
	late final Translations$dungeon$detailKinds$en detailKinds = Translations$dungeon$detailKinds$en.internal(_root);

	/// One-pass map phases: entering rolls with disadvantage until doubles, then exploring rolls with advantage.
	late final Translations$dungeon$phases$en phases = Translations$dungeon$phases$en.internal(_root);

	/// Trap procedure outcomes. Uppercase in the reference rules: keep them short and emphatic.
	late final Translations$dungeon$trapOutcomes$en trapOutcomes = Translations$dungeon$trapOutcomes$en.internal(_root);

	late final Translations$dungeon$trapOutcomeDescriptions$en trapOutcomeDescriptions = Translations$dungeon$trapOutcomeDescriptions$en.internal(_root);
	late final Translations$dungeon$results$en results = Translations$dungeon$results$en.internal(_root);
	late final Translations$dungeon$display$en display = Translations$dungeon$display$en.internal(_root);
	late final Translations$dungeon$dialog$en dialog = Translations$dungeon$dialog$en.internal(_root);
}

// Path: expectationCheck
class Translations$expectationCheck$en {
	Translations$expectationCheck$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$expectationCheck$outcomes$en outcomes = Translations$expectationCheck$outcomes$en.internal(_root);
	late final Translations$expectationCheck$results$en results = Translations$expectationCheck$results$en.internal(_root);
	late final Translations$expectationCheck$display$en display = Translations$expectationCheck$display$en.internal(_root);
	late final Translations$expectationCheck$dialog$en dialog = Translations$expectationCheck$dialog$en.internal(_root);
}

// Path: fateCheck
class Translations$fateCheck$en {
	Translations$fateCheck$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Fate Check columns: how likely the player thinks the answer is Yes. Shown on dialog buttons and in the result title.
	late final Translations$fateCheck$likelihoods$en likelihoods = Translations$fateCheck$likelihoods$en.internal(_root);

	late final Translations$fateCheck$outcomes$en outcomes = Translations$fateCheck$outcomes$en.internal(_root);
	late final Translations$fateCheck$triggers$en triggers = Translations$fateCheck$triggers$en.internal(_root);

	/// Intensity die (d6), rows 1-6 from weakest to strongest. In English all six start with M.
	List<String> get intensities => [
		'Minimal',
		'Minor',
		'Mundane',
		'Moderate',
		'Major',
		'Maximum',
	];

	/// en: 'Unknown'
	String get intensityUnknown => 'Unknown';

	/// Intensity d6, rows 1-6. Shown under "Yes, because..." and "No, because..." answers. Starts with the matching intensities row.
	List<String> get becauseExamples => [
		'Minimal: The reason is barely relevant, a trivial detail or weak justification.',
		'Minor: The reason is small, a slight influence or minor factor.',
		'Mundane: The reason is ordinary, a typical or expected cause.',
		'Moderate: The reason is significant, a clear and meaningful cause.',
		'Major: The reason is dramatic, a strong and impactful justification.',
		'Maximum: The reason is overwhelming, a total or game-changing cause.',
	];

	/// Intensity d6, rows 1-6. Narrative prompt shown under becauseExamples.
	List<String> get becausePrompts => [
		'Because... it barely matters. (e.g. a passing comment, a weak wind, a minor distraction)',
		'Because... something small tipped the scales. (e.g. a subtle clue, a minor obstacle)',
		'Because... it was the expected outcome. (e.g. routine, average, what you thought would happen)',
		'Because... a clear reason stands out. (e.g. a strong clue, a direct cause, a meaningful event)',
		'Because... something dramatic happened. (e.g. a major twist, a powerful force, a big reveal)',
		'Because... the reason is overwhelming. (e.g. fate intervenes, a total reversal, a game-changer)',
	];

	late final Translations$fateCheck$results$en results = Translations$fateCheck$results$en.internal(_root);
	late final Translations$fateCheck$display$en display = Translations$fateCheck$display$en.internal(_root);

	/// Plain Fate dice roll (dice roller, not Fate Check): direction of the total.
	late final Translations$fateCheck$fateRoll$en fateRoll = Translations$fateCheck$fateRoll$en.internal(_root);

	late final Translations$fateCheck$dialog$en dialog = Translations$fateCheck$dialog$en.internal(_root);
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// App bar title while the session is loading. Brand name, usually not translated.
	///
	/// en: 'JuiceRoll'
	String get appTitle => 'JuiceRoll';

	/// Short brand label in the top-left corner. Brand name, usually not translated.
	///
	/// en: 'Juice'
	String get brandShort => 'Juice';

	/// Screen reader label for the brand button that opens the About dialog
	///
	/// en: 'About Juice Roll'
	String get aboutButton => 'About Juice Roll';

	/// en: 'Loading session...'
	String get loadingSession => 'Loading session...';

	/// en: 'Session data is unavailable'
	String get sessionUnavailable => 'Session data is unavailable';

	/// en: 'Session storage error'
	String get storageErrorTooltip => 'Session storage error';

	/// en: 'Session Not Saved'
	String get sessionNotSaved => 'Session Not Saved';

	late final Translations$home$clearHistory$en clearHistory = Translations$home$clearHistory$en.internal(_root);
	late final Translations$home$newSession$en newSession = Translations$home$newSession$en.internal(_root);
	late final Translations$home$snackbar$en snackbar = Translations$home$snackbar$en.internal(_root);

	/// Screen reader label for the session name in the app bar. Tapping it opens the session list.
	///
	/// en: 'Select session: {name}'
	String selectSession({required Object name}) => 'Select session: ${name}';

	late final Translations$home$buttons$en buttons = Translations$home$buttons$en.internal(_root);
	late final Translations$home$history$en history = Translations$home$history$en.internal(_root);
}

// Path: icons
class Translations$icons$en {
	Translations$icons$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$icons$results$en results = Translations$icons$results$en.internal(_root);
	late final Translations$icons$display$en display = Translations$icons$display$en.internal(_root);
	late final Translations$icons$dialog$en dialog = Translations$icons$dialog$en.internal(_root);
}

// Path: immersion
class Translations$immersion$en {
	Translations$immersion$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Immersion table, sense column (d10: 1-3 see, 4-6 hear, 7-8 smell, 9-0 feel). Used as a verb in "You {sense} something {detail} {where}".
	late final Translations$immersion$senses$en senses = Translations$immersion$senses$en.internal(_root);

	/// Immersion table, detail column for each sense, d10 rows 1-10. Goes after "something": "You hear something dripping".
	late final Translations$immersion$details$en details = Translations$immersion$details$en.internal(_root);

	/// Immersion table, where column, d10 rows 1-10 from closest to furthest. Ends the sentence "You see something shiny {where}".
	List<String> get where => [
		'Above',
		'Behind',
		'In Front',
		'In The Air',
		'In The Distance',
		'In The Next Room',
		'In The Shadows',
		'Next To You',
		'On The Ground',
		'Under',
	];

	/// Immersion table, negative emotions, d10 rows 1-10. Row N is the opposite of positiveEmotions row N. Rows 1-6 are the basic emotions (d6). Used in "It causes {emotion} because {cause}".
	List<String> get negativeEmotions => [
		'Despair',
		'Panic',
		'Fear',
		'Disgust',
		'Anger',
		'Sadness',
		'Arrogance',
		'Confusion',
		'Apathy',
		'Deja Vu',
	];

	/// Immersion table, positive emotions, d10 rows 1-10. Row N is the opposite of negativeEmotions row N.
	List<String> get positiveEmotions => [
		'Hope',
		'Relief',
		'Courage',
		'Desire',
		'Calm',
		'Joy',
		'Selflessness',
		'Clarity',
		'Nostalgia',
		'Awe',
	];

	/// Immersion table, cause column, d10 rows 1-10. Lower case: each finishes the sentence "... because {cause}".
	List<String> get causes => [
		'help is on the way',
		'it is getting closer',
		'it may be valuable',
		'of a childhood event',
		'of a recent memory',
		'the source is unknown',
		'then it is suddenly gone',
		'you recognize it',
		'you were warned about it',
		'you weren\'t expecting it',
	];

	late final Translations$immersion$results$en results = Translations$immersion$results$en.internal(_root);
	late final Translations$immersion$display$en display = Translations$immersion$display$en.internal(_root);
	late final Translations$immersion$dialog$en dialog = Translations$immersion$dialog$en.internal(_root);
}

// Path: ironsworn
class Translations$ironsworn$en {
	Translations$ironsworn$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Outcome of an Ironsworn/Starforged action or progress roll. Use the official translation of the game if there is one.
	late final Translations$ironsworn$outcomes$en outcomes = Translations$ironsworn$outcomes$en.internal(_root);

	late final Translations$ironsworn$outcomeDescriptions$en outcomeDescriptions = Translations$ironsworn$outcomeDescriptions$en.internal(_root);

	/// Odds for Ask the Oracle (yes/no question on d100).
	late final Translations$ironsworn$odds$en odds = Translations$ironsworn$odds$en.internal(_root);

	/// Abbreviations of the odds above, shown in the roll preview like "d100 AC". Keep them very short.
	late final Translations$ironsworn$oddsShort$en oddsShort = Translations$ironsworn$oddsShort$en.internal(_root);

	/// Range of d100 rolls that answer Yes. {from} is a number like 26.
	///
	/// en: 'Yes on {from}-100'
	String yesOnRange({required Object from}) => 'Yes on ${from}-100';

	late final Translations$ironsworn$results$en results = Translations$ironsworn$results$en.internal(_root);
	late final Translations$ironsworn$display$en display = Translations$ironsworn$display$en.internal(_root);
	late final Translations$ironsworn$dialog$en dialog = Translations$ironsworn$dialog$en.internal(_root);
}

// Path: location
class Translations$location$en {
	Translations$location$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Compass direction of a cell on the 5×5 location grid, seen from the center cell.
	late final Translations$location$directions$en directions = Translations$location$directions$en.internal(_root);

	/// Ring of the location grid: the center cell, the ring around it, the outer ring. Also the grid legend.
	late final Translations$location$distances$en distances = Translations$location$distances$en.internal(_root);

	/// One-letter compass labels around the grid picture.
	late final Translations$location$compassLetters$en compassLetters = Translations$location$compassLetters$en.internal(_root);

	/// Result when the roll lands on the center cell.
	///
	/// en: 'Here (Center)'
	String get here => 'Here (Center)';

	/// Compass method result, e.g. "North-East, Far".
	///
	/// en: '{direction}, {distance}'
	String compass({required Object direction, required Object distance}) => '${direction}, ${distance}';

	/// Zoom method result. {row} and {column} are numbers 1-5.
	///
	/// en: 'Grid position [{row},{column}]'
	String zoom({required Object row, required Object column}) => 'Grid position [${row},${column}]';

	late final Translations$location$results$en results = Translations$location$results$en.internal(_root);
	late final Translations$location$display$en display = Translations$location$display$en.internal(_root);
	late final Translations$location$dialog$en dialog = Translations$location$dialog$en.internal(_root);
}

// Path: meaning
class Translations$meaning$en {
	Translations$meaning$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Discover Meaning, column 1, d20, rows 1-20. Single words used as prompts; some are verbs. Shown before a noun: "{adjective} {noun}". Pick forms that read well alone.
	List<String> get adjectives => [
		'Ancient',
		'Betray',
		'Conceal',
		'Dangerous',
		'Helpful',
		'Loud',
		'Powerful',
		'Reveal',
		'Transform',
		'Unexpected',
		'Artificial',
		'Burning',
		'Communicate',
		'Deceive',
		'Dirty',
		'Disagreeable',
		'Oppose',
		'Peaceful',
		'Reassuring',
		'Specialized',
	];

	/// Discover Meaning, column 2, d20, rows 1-20. Single words used as prompts; some are verbs. Shown after an adjective: "{adjective} {noun}".
	List<String> get nouns => [
		'Burden',
		'Complexity',
		'Conflict',
		'Control',
		'Direction',
		'Happiness',
		'Memory',
		'Move',
		'Shadow',
		'Trust',
		'Assist',
		'Break',
		'Command',
		'Delay',
		'Duration',
		'Failure',
		'Fight',
		'Leave',
		'Sacrifice',
		'Threshold',
	];

	/// A Discover Meaning pair, e.g. "Ancient Shadow". Words are paired at random and may not agree grammatically.
	///
	/// en: '{adjective} {noun}'
	String phrase({required Object adjective, required Object noun}) => '${adjective} ${noun}';

	late final Translations$meaning$results$en results = Translations$meaning$results$en.internal(_root);
}

// Path: monster
class Translations$monster$en {
	Translations$monster$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Monster table: 12 rows (1-9, 0, then * nature/plants, then ** humanoids), 5 columns each: tracks, easy, medium, hard, boss. Names of D&D 5e monsters: use the official names of your language's edition if there is one. Shown alone or in halfCr/doubleCr, results.count and results.summaryCount.
	List<List<String>> get monsters => [
		[
			'Wolf',
			'Ice Mephit',
			'Winter Wolf',
			'Yeti',
			'Werebear',
		],
		[
			'Skeleton',
			'Warhorse Skeleton',
			'Wight',
			'Nightmare',
			'Wraith',
		],
		[
			'Drow',
			'Giant Spider',
			'Quaggoth',
			'Phase Spider',
			'Drider',
		],
		[
			'Goblin',
			'Worg',
			'Hobgoblin',
			'Bugbear',
			'Hobgoblin Captain',
		],
		[
			'Orc',
			'Orog',
			'Orc Eye of Gruumsh',
			'Troll',
			'Orc War Chief',
		],
		[
			'Kobold',
			'Giant Weasel',
			'Winged Kobold',
			'Stirge',
			'Young Dragon',
		],
		[
			'Lizardfolk',
			'Giant Lizard',
			'Lizardfolk Shaman',
			'Giant Crocodile',
			'Lizard King',
		],
		[
			'Zombie',
			'Ghoul',
			'Mummy',
			'Ogre Zombie',
			'Vampire Spawn',
		],
		[
			'Yuan-ti Pureblood',
			'Cockatrice',
			'Yuan-ti Malison',
			'Basilisk',
			'Medusa',
		],
		[
			'Gnoll',
			'Giant Hyena',
			'Gnoll Pack Lord',
			'Jackalwere',
			'Lamia',
		],
		[
			'Twig Blight',
			'Needle Blight',
			'Vine Blight',
			'Shambling Mound',
			'Green Hag',
		],
		[
			'Bandit',
			'Thug',
			'Scout',
			'Veteran',
			'Bandit Captain',
		],
	];

	/// A monster at half its challenge rating. Keep "CR" unless your language's D&D edition uses another abbreviation.
	///
	/// en: '{name} (½ CR)'
	String halfCr({required Object name}) => '${name} (½ CR)';

	/// A monster at double its challenge rating.
	///
	/// en: '{name} (2× CR)'
	String doubleCr({required Object name}) => '${name} (2× CR)';

	/// Encounter difficulty with the d10 faces that pick it. Keep the numbers. Boss comes from rolling doubles on 2d10.
	late final Translations$monster$difficulties$en difficulties = Translations$monster$difficulties$en.internal(_root);

	late final Translations$monster$results$en results = Translations$monster$results$en.internal(_root);
	late final Translations$monster$display$en display = Translations$monster$display$en.internal(_root);
	late final Translations$monster$dialog$en dialog = Translations$monster$dialog$en.internal(_root);
}

// Path: names
class Translations$names$en {
	Translations$names$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Syllables are glued together without spaces into one name, e.g. "ka" + "lim" + "elle" = "Kalimelle".
	late final Translations$names$syllables$en syllables = Translations$names$syllables$en.internal(_root);

	/// Vowel added at the end of a name by some patterns. Transliterate, don't translate; keeping the Latin letters is fine.
	late final Translations$names$suffixes$en suffixes = Translations$names$suffixes$en.internal(_root);

	late final Translations$names$styles$en styles = Translations$names$styles$en.internal(_root);
	late final Translations$names$methods$en methods = Translations$names$methods$en.internal(_root);
	late final Translations$names$results$en results = Translations$names$results$en.internal(_root);
	late final Translations$names$display$en display = Translations$names$display$en.internal(_root);
	late final Translations$names$dialog$en dialog = Translations$names$dialog$en.internal(_root);
}

// Path: nextScene
class Translations$nextScene$en {
	Translations$nextScene$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Next Scene outcomes from 2 Fate dice. Shown on a chip in the result card.
	late final Translations$nextScene$sceneTypes$en sceneTypes = Translations$nextScene$sceneTypes$en.internal(_root);

	late final Translations$nextScene$sceneDescriptions$en sceneDescriptions = Translations$nextScene$sceneDescriptions$en.internal(_root);

	/// Table to roll after an Alter (Focus) or Interrupt (Plot Point) scene.
	late final Translations$nextScene$followUps$en followUps = Translations$nextScene$followUps$en.internal(_root);

	/// Focus table, d10, rows 1-10 (0 is row 10). The element a scene adds or removes, e.g. Add "Ally" to the scene.
	List<String> get focuses => [
		'Enemy',
		'Monster',
		'Event',
		'Environment',
		'Community',
		'Person',
		'Information',
		'Location',
		'Object',
		'Ally',
	];

	late final Translations$nextScene$alterGuidance$en alterGuidance = Translations$nextScene$alterGuidance$en.internal(_root);

	/// Example readings of an Alter scene. focus is shown in bold before the text: "Ally: A friend unexpectedly shows up". Use the same words as the focuses table.
	late final Translations$nextScene$alterExamples$en alterExamples = Translations$nextScene$alterExamples$en.internal(_root);

	late final Translations$nextScene$results$en results = Translations$nextScene$results$en.internal(_root);
	late final Translations$nextScene$display$en display = Translations$nextScene$display$en.internal(_root);
	late final Translations$nextScene$dialog$en dialog = Translations$nextScene$dialog$en.internal(_root);
}

// Path: npcAction
class Translations$npcAction$en {
	Translations$npcAction$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// NPC table, personality column, d10, rows 1-10 in roll order. Shown alone or joined as results.dualPersonality and results.samePersonality.
	List<String> get personalities => [
		'Cautious',
		'Curious',
		'Careless',
		'Organized',
		'Reserved',
		'Outgoing',
		'Critical',
		'Compassionate',
		'Confident',
		'Sensitive',
	];

	/// NPC table, need column, d10. Rows go from basic to complex needs, so keep the order. Shown alone.
	List<String> get needs => [
		'Sustenance',
		'Shelter',
		'Recovery',
		'Security',
		'Stability',
		'Friendship',
		'Acceptance',
		'Status',
		'Recognition',
		'Fulfillment',
	];

	/// NPC table, motive/topic column, d10. History and Focus lead to another roll, shown with results.followUp, e.g. "History → Backstory".
	late final Translations$npcAction$motives$en motives = Translations$npcAction$motives$en.internal(_root);

	/// NPC action table. Active NPCs roll d10, passive NPCs roll d6 and only reach rows 1-6. Shown alone.
	List<String> get actions => [
		'Ambiguous Action',
		'Talks',
		'Continues',
		'Act: PC Interest',
		'Next Most Logical',
		'Gives Something',
		'End Encounter',
		'Act: Self Interest',
		'Takes Something',
		'Enters Combat',
	];

	/// NPC combat table. Active focus rolls d10, passive focus rolls d6 and only reaches rows 1-6. Shown alone.
	List<String> get combatActions => [
		'Defend',
		'Shift Focus',
		'Seize',
		'Intimidate',
		'Advantage',
		'Coordinate',
		'Lure',
		'Destroy',
		'Precision',
		'Power',
	];

	/// Names of the NPC table columns. Shown on result chips and in titles via results.columnTitle.
	late final Translations$npcAction$columns$en columns = Translations$npcAction$columns$en.internal(_root);

	/// How the need roll is skewed: disadvantage gives basic needs, advantage gives complex ones. Keep the @- and @+ dice symbols.
	late final Translations$npcAction$needSkews$en needSkews = Translations$npcAction$needSkews$en.internal(_root);

	late final Translations$npcAction$results$en results = Translations$npcAction$results$en.internal(_root);
	late final Translations$npcAction$display$en display = Translations$npcAction$display$en.internal(_root);
	late final Translations$npcAction$dialog$en dialog = Translations$npcAction$dialog$en.internal(_root);
}

// Path: payThePrice
class Translations$payThePrice$en {
	Translations$payThePrice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Pay the Price table, d10 rows 1-10 in roll order. The consequence of a failed check, shown alone on the result card.
	List<String> get consequences => [
		'Action has Unintended Effect',
		'Current Situation Worsens',
		'Delayed / Disadvantaged',
		'Forced to Act Against Intentions',
		'New Danger / Foe Revealed',
		'Person / Community Exposed to Danger',
		'Separated from Person / Thing',
		'Something of Value Lost / Destroyed',
		'Surprise Complication',
		'Trusted Person Betrays You',
	];

	/// Major Plot Twist table, d10 rows 1-10. Used instead of consequences on a critical failure. Shown alone on the result card.
	List<String> get majorTwists => [
		'Actions Benefit Enemy',
		'Assumption Is False',
		'Dark Secret Revealed',
		'Enemy Gains New Allies',
		'Enemy Shares a Common Goal',
		'It was all a Diversion',
		'Secret Alliance Revealed',
		'Someone Returns Unexpectedly',
		'Unrelated Situations Connected',
		'You are too late',
	];

	late final Translations$payThePrice$results$en results = Translations$payThePrice$results$en.internal(_root);
	late final Translations$payThePrice$display$en display = Translations$payThePrice$display$en.internal(_root);
	late final Translations$payThePrice$dialog$en dialog = Translations$payThePrice$dialog$en.internal(_root);
}

// Path: plotPoint
class Translations$plotPoint$en {
	Translations$plotPoint$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Interrupt / Plot Point table, column headers. The first d10 picks the column: 1-2 Action, 3-4 Tension, 5-6 Mystery, 7-8 Social, 9-0 Personal.
	late final Translations$plotPoint$categories$en categories = Translations$plotPoint$categories$en.internal(_root);

	/// Interrupt / Plot Point table, one column per category, d10 rows 1-10 in roll order. Single-word prompts, shown after the category, see results.summary.
	late final Translations$plotPoint$events$en events = Translations$plotPoint$events$en.internal(_root);

	late final Translations$plotPoint$results$en results = Translations$plotPoint$results$en.internal(_root);
}

// Path: quest
class Translations$quest$en {
	Translations$quest$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Quest table, objective column, d10 rows 1-10 in roll order. A verb that starts the quest sentence, see "sentence".
	List<String> get objectives => [
		'Attain',
		'Create',
		'Deliver',
		'Destroy',
		'Fetch',
		'Infiltrate',
		'Investigate',
		'Negotiate',
		'Protect',
		'Survive',
	];

	/// Quest table, description column, d10 rows 1-10. An adjective placed before the focus. Row 3 (Colorful) also rolls a color, shown as "expanded".
	List<String> get descriptions => [
		'Abandoned',
		'Cold',
		'Colorful',
		'Connected',
		'Dark',
		'Friendly',
		'Hidden',
		'Mystical',
		'Remote',
		'Wounded',
	];

	/// Quest table, focus column, d10. A noun after the description. Monster, Event, Environment, Person, Location and Object also roll a word on another table, shown as "expanded".
	late final Translations$quest$focuses$en focuses = Translations$quest$focuses$en.internal(_root);

	/// Quest table, preposition column, d10 rows 1-10. Joins the focus and the location in the quest sentence.
	List<String> get prepositions => [
		'Around',
		'Behind',
		'In Front Of',
		'Near',
		'On Top Of',
		'At',
		'From',
		'Inside Of',
		'Outside Of',
		'Under',
	];

	/// Quest table, location column, d10. Ends the quest sentence. All rows except Community, Outpost and Transportation also roll a word on another table, shown as "expanded".
	late final Translations$quest$locations$en locations = Translations$quest$locations$en.internal(_root);

	/// The quest hook, e.g. "Protect the Hidden Ally Near the Outpost". Each part may be an "expanded" entry. Reorder freely; the parts are single table entries.
	///
	/// en: '{objective} the {description} {focus} {preposition} the {location}'
	String sentence({required Object objective, required Object description, required Object focus, required Object preposition, required Object location}) => '${objective} the ${description} ${focus} ${preposition} the ${location}';

	/// A table entry with the word rolled for it on another table, e.g. "Crimson (Colorful)" or "Forest (Environment)".
	///
	/// en: '{value} ({entry})'
	String expanded({required Object value, required Object entry}) => '${value} (${entry})';

	late final Translations$quest$results$en results = Translations$quest$results$en.internal(_root);
	late final Translations$quest$display$en display = Translations$quest$display$en.internal(_root);
}

// Path: randomEvent
class Translations$randomEvent$en {
	Translations$randomEvent$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Random Event focus table, d10. Shown on a chip and before the event phrase: "{focus}: {phrase}".
	late final Translations$randomEvent$focuses$en focuses = Translations$randomEvent$focuses$en.internal(_root);

	/// How to use each Random Event focus. Shown under the focus chip (two lines at most) and in the dialog reference.
	late final Translations$randomEvent$focusDescriptions$en focusDescriptions = Translations$randomEvent$focusDescriptions$en.internal(_root);

	/// A question that helps interpret each focus. Shown at the bottom of the result card.
	late final Translations$randomEvent$focusPrompts$en focusPrompts = Translations$randomEvent$focusPrompts$en.internal(_root);

	/// Longer guidance for each focus, beyond the short description.
	late final Translations$randomEvent$focusGuidance$en focusGuidance = Translations$randomEvent$focusGuidance$en.internal(_root);

	/// Suggested follow-up actions after a Random Event focus.
	late final Translations$randomEvent$actions$en actions = Translations$randomEvent$actions$en.internal(_root);

	/// Short hint under each suggested action, grouped by focus. Plot Armor has no follow-up.
	late final Translations$randomEvent$actionHints$en actionHints = Translations$randomEvent$actionHints$en.internal(_root);

	/// Example keyed events from the Juice instructions, used as inspiration.
	List<String> get keyedEventExamples => [
		'Random Zombie Attack',
		'The BBEG appears',
		'Earthquake!',
		'The Ritual is Complete',
	];

	/// How to read a Modifier + Idea pair in Simple Mode.
	///
	/// en: 'Use this result to alter the current scene or determine what happens next. Interpret the pairing creatively based on your current context.'
	String get modifierIdeaGuidance => 'Use this result to alter the current scene or determine what happens next. Interpret the pairing creatively based on your current context.';

	/// Names of the Random Event word tables. Also the Idea categories: a Modifier + Idea pair draws its second word from Idea, Event, Person or Object.
	late final Translations$randomEvent$tables$en tables = Translations$randomEvent$tables$en.internal(_root);

	/// Modifier table, d10, rows 1-10 (0 is row 10). Shown before an idea word: "{modifier} {idea}", e.g. "Strange Resource".
	List<String> get modifiers => [
		'Change',
		'Continue',
		'Decrease',
		'Extra',
		'Increase',
		'Mundane',
		'Mysterious',
		'Start',
		'Stop',
		'Strange',
	];

	/// Idea table, d10. Abstract concepts. Shown after a modifier: "{modifier} {idea}".
	List<String> get ideas => [
		'Attention',
		'Communication',
		'Danger',
		'Element',
		'Food',
		'Home',
		'Resource',
		'Rumor',
		'Secret',
		'Vow',
	];

	/// Event table, d10. Things that happen. Shown after a modifier like ideas. Quest and NPC Action also roll on it.
	List<String> get events => [
		'Ambush',
		'Anomaly',
		'Blessing',
		'Caravan',
		'Curse',
		'Discovery',
		'Escape',
		'Journey',
		'Prophecy',
		'Ritual',
	];

	/// Person table, d10. NPC archetypes. Shown after a modifier like ideas. Quest and NPC Action also roll on it.
	List<String> get people => [
		'Criminal',
		'Entertainer',
		'Expert',
		'Mage',
		'Mercenary',
		'Noble',
		'Priest',
		'Ranger',
		'Soldier',
		'Transporter',
	];

	/// Object table, d10. Symbolic items. Shown after a modifier like ideas. Settlement uses it in establishment names ("The Crimson Candle"); Quest and NPC Action also roll on it.
	List<String> get objects => [
		'Arrow',
		'Candle',
		'Cauldron',
		'Chain',
		'Claw',
		'Hook',
		'Hourglass',
		'Quill',
		'Rose',
		'Skull',
	];

	/// What each Idea category means. Shown under a Modifier + Idea result.
	late final Translations$randomEvent$categoryDescriptions$en categoryDescriptions = Translations$randomEvent$categoryDescriptions$en.internal(_root);

	/// A Modifier + Idea pair, e.g. "Strange Resource". Words come from different tables at random and may not agree grammatically.
	///
	/// en: '{modifier} {idea}'
	String phrase({required Object modifier, required Object idea}) => '${modifier} ${idea}';

	late final Translations$randomEvent$results$en results = Translations$randomEvent$results$en.internal(_root);
	late final Translations$randomEvent$display$en display = Translations$randomEvent$display$en.internal(_root);
	late final Translations$randomEvent$dialog$en dialog = Translations$randomEvent$dialog$en.internal(_root);
}

// Path: results
class Translations$results$en {
	Translations$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$results$dice$en dice = Translations$results$dice$en.internal(_root);

	/// Small tag with a die roll and its label, like Type: 4
	///
	/// en: '{label}: {roll}'
	String rollTag({required Object label, required Object roll}) => '${label}: ${roll}';
}

// Path: scale
class Translations$scale$en {
	Translations$scale$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$scale$results$en results = Translations$scale$results$en.internal(_root);

	/// Shown next to the Scale result.
	late final Translations$scale$guidance$en guidance = Translations$scale$guidance$en.internal(_root);

	/// Example uses of each Scale result (plus10 = +10%, minus50 = -50%, ...). Three rows each: shop price, monster HP, travel time. Shown as a bulleted list.
	late final Translations$scale$examples$en examples = Translations$scale$examples$en.internal(_root);

	late final Translations$scale$display$en display = Translations$scale$display$en.internal(_root);
}

// Path: sessions
class Translations$sessions$en {
	Translations$sessions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Name of the session created on first launch. Stored once; the user can rename it.
	///
	/// en: 'Default Session'
	String get defaultName => 'Default Session';

	late final Translations$sessions$selector$en selector = Translations$sessions$selector$en.internal(_root);
	late final Translations$sessions$delete$en delete = Translations$sessions$delete$en.internal(_root);
	late final Translations$sessions$details$en details = Translations$sessions$details$en.internal(_root);
	late final Translations$sessions$settings$en settings = Translations$sessions$settings$en.internal(_root);
	late final Translations$sessions$persistenceError$en persistenceError = Translations$sessions$persistenceError$en.internal(_root);
}

// Path: settlement
class Translations$settlement$en {
	Translations$settlement$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Settlement name table, prefix column, d10 (0 = row 10). Joined with a suffix through "name", e.g. "Raven" + "Haven" = "RavenHaven". Also used for NPC last names.
	List<String> get namePrefixes => [
		'Frost',
		'High',
		'Long',
		'Lost',
		'Raven',
		'Shield',
		'Storm',
		'Sword',
		'Thorn',
		'Wolf',
	];

	/// Settlement name table, suffix column, d10 (0 = row 10). Comes after a prefix, see namePrefixes.
	List<String> get nameSuffixes => [
		'Barrow',
		'Brook',
		'Fall',
		'Haven',
		'Ridge',
		'River',
		'Rock',
		'Stead',
		'Stone',
		'Wood',
	];

	/// A settlement name glued from a prefix and a suffix with no space, e.g. "RavenHaven".
	///
	/// en: '{prefix}{suffix}'
	String name({required Object prefix, required Object suffix}) => '${prefix}${suffix}';

	/// Settlement establishment table in roll order. Villages roll d6 (first six), cities roll d10.
	late final Translations$settlement$establishments$en establishments = Translations$settlement$establishments$en.internal(_root);

	/// One-line explanation of each establishment, shown under a rolled establishment.
	late final Translations$settlement$establishmentDescriptions$en establishmentDescriptions = Translations$settlement$establishmentDescriptions$en.internal(_root);

	/// Settlement artisan table, d10 in roll order. Rolled when the establishment is an Artisan.
	late final Translations$settlement$artisans$en artisans = Translations$settlement$artisans$en.internal(_root);

	/// One-line explanation of each artisan, shown under a rolled artisan.
	late final Translations$settlement$artisanDescriptions$en artisanDescriptions = Translations$settlement$artisanDescriptions$en.internal(_root);

	/// Settlement news table, d10 in roll order.
	late final Translations$settlement$news$en news = Translations$settlement$news$en.internal(_root);

	/// One-line explanation of each news item, shown under rolled news.
	late final Translations$settlement$newsDescriptions$en newsDescriptions = Translations$settlement$newsDescriptions$en.internal(_root);

	/// An Artisan establishment with its rolled artisan, e.g. "Baker (Artisan)". {establishment} is establishments.artisan.
	///
	/// en: '{artisan} ({establishment})'
	String artisanEstablishment({required Object artisan, required Object establishment}) => '${artisan} (${establishment})';

	/// Establishment name from a color and an object, e.g. "The Crimson Hourglass". {color} is the first word of a Details color, {object} is a Random Event object word.
	///
	/// en: 'The {color} {object}'
	String establishmentName({required Object color, required Object object}) => 'The ${color} ${object}';

	/// Settlement size. Shown as a badge and in the result title.
	late final Translations$settlement$settlementTypes$en settlementTypes = Translations$settlement$settlementTypes$en.internal(_root);

	/// Which settlement table a single roll came from.
	late final Translations$settlement$detailKinds$en detailKinds = Translations$settlement$detailKinds$en.internal(_root);

	/// How the establishment count was rolled. Keep the @- / @+ dice notation.
	late final Translations$settlement$countSkews$en countSkews = Translations$settlement$countSkews$en.internal(_root);

	late final Translations$settlement$results$en results = Translations$settlement$results$en.internal(_root);
	late final Translations$settlement$display$en display = Translations$settlement$display$en.internal(_root);
	late final Translations$settlement$dialog$en dialog = Translations$settlement$dialog$en.internal(_root);
}

// Path: treasure
class Translations$treasure$en {
	Translations$treasure$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Object/Treasure table, first d6: the item category. Shown as the result title and on the dialog cards.
	late final Translations$treasure$categories$en categories = Translations$treasure$categories$en.internal(_root);

	/// Column names of the Object/Treasure table. Shown as small labels next to the rolled value.
	late final Translations$treasure$columns$en columns = Translations$treasure$columns$en.internal(_root);

	late final Translations$treasure$tables$en tables = Translations$treasure$tables$en.internal(_root);
	late final Translations$treasure$descriptions$en descriptions = Translations$treasure$descriptions$en.internal(_root);
	late final Translations$treasure$results$en results = Translations$treasure$results$en.internal(_root);
	late final Translations$treasure$display$en display = Translations$treasure$display$en.internal(_root);
	late final Translations$treasure$dialog$en dialog = Translations$treasure$dialog$en.internal(_root);
}

// Path: wilderness
class Translations$wilderness$en {
	Translations$wilderness$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Wilderness table, environment column, rows 1-10 in roll order. Stays in this order.
	List<String> get environments => [
		'Arctic',
		'Mountains',
		'Cavern',
		'Hills',
		'Grassland',
		'Forest',
		'Swamp',
		'Water',
		'Coast',
		'Desert',
	];

	/// Wilderness table, type column, rows 1-10. Shown before an environment: "{type} {environment}", e.g. "Tropical Grassland".
	List<String> get types => [
		'Snowy',
		'Rocky',
		'Expansive',
		'Windy',
		'Scrub',
		'Tropical',
		'Dark',
		'Exotic',
		'Sandy',
		'Arid',
	];

	/// Wilderness encounter table, d10.
	late final Translations$wilderness$encounters$en encounters = Translations$wilderness$encounters$en.internal(_root);

	/// Same as encounters.settlementCamp. The part inside italic(...) is shown in italics: the reference table italicizes only that word.
	///
	/// en: '{italic(Settlement)}/Camp'
	TextSpan settlementCampRich({required InlineSpanBuilder italic}) => TextSpan(children: [
		italic('Settlement'),
		const TextSpan(text: '/Camp'),
	]);

	/// Wilderness weather table, rows 1-10 from coldest to hottest.
	List<String> get weather => [
		'Blizzard',
		'Snow Flurries',
		'Freezing Cold',
		'Thunder Storm',
		'Heavy Rain',
		'Light Rain',
		'Heavy Clouds',
		'High Winds',
		'Clear Skies',
		'Scorching Heat',
	];

	/// Wilderness natural hazard table, d10.
	List<String> get naturalHazards => [
		'Creature Tracks',
		'Dust Storm',
		'Flood',
		'Fog',
		'Rockslide',
		'Unstable Ground',
		'Crevice',
		'Escarpment',
		'River Crossing',
		'Thick Plants',
	];

	/// Wilderness feature table, d10.
	List<String> get features => [
		'Bones',
		'Cairn',
		'Chasm',
		'Circle',
		'Spring',
		'Grave',
		'Monument',
		'Tower',
		'Tree',
		'Well',
	];

	/// A wilderness area, e.g. "Tropical Grassland". Reorder if your language puts adjectives after nouns.
	///
	/// en: '{type} {environment}'
	String area({required Object type, required Object environment}) => '${type} ${environment}';

	late final Translations$wilderness$results$en results = Translations$wilderness$results$en.internal(_root);
	late final Translations$wilderness$followUp$en followUp = Translations$wilderness$followUp$en.internal(_root);
	late final Translations$wilderness$display$en display = Translations$wilderness$display$en.internal(_root);
	late final Translations$wilderness$dialog$en dialog = Translations$wilderness$dialog$en.internal(_root);
}

// Path: about.whatIsJuice
class Translations$about$whatIsJuice$en {
	Translations$about$whatIsJuice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What is Juice?'
	String get title => 'What is Juice?';

	/// "Mythic" is another solo RPG system. Fate Checks, Meaning Tables, Random Events and Scene Transitions are its component names.
	///
	/// en: 'Juice is a solo roleplaying oracle designed to be travel-friendly and minimal, yet versatile and complete. It is a dense collection of generic tables that can be used to enhance your roleplaying experience. There is a large focus on immersion and NPC interaction, as these are often the most enjoyable parts of a solo session. If you are familiar with the Mythic system, this oracle will feel intuitive. It provides alternative variations of major Mythic components such as Fate Checks, Meaning Tables, Random Events, and Scene Transitions.'
	String get body => 'Juice is a solo roleplaying oracle designed to be travel-friendly and minimal, yet versatile and complete. It is a dense collection of generic tables that can be used to enhance your roleplaying experience.\n\nThere is a large focus on immersion and NPC interaction, as these are often the most enjoyable parts of a solo session.\n\nIf you are familiar with the Mythic system, this oracle will feel intuitive. It provides alternative variations of major Mythic components such as Fate Checks, Meaning Tables, Random Events, and Scene Transitions.';
}

// Path: about.creator
class Translations$about$creator$en {
	Translations$about$creator$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Juice Oracle Creator'
	String get title => 'Juice Oracle Creator';

	/// {name} is the creator's handle (thunder9861). Names are not translated.
	///
	/// en: 'The Juice Oracle was created by {name}, who has been iterating on this oracle for a long time to bring together the best concepts from various solo roleplaying systems.'
	String body({required Object name}) => 'The Juice Oracle was created by ${name}, who has been iterating on this oracle for a long time to bring together the best concepts from various solo roleplaying systems.';

	/// Button that opens the oracle's itch.io page in the browser
	///
	/// en: 'Get the Juice Oracle PDFs'
	String get getPdfs => 'Get the Juice Oracle PDFs';

	/// License line under the creator text. Keep "CC BY-NC-SA 4.0" as is. In a translation, say that this language's translation of the oracle tables uses the same license.
	///
	/// en: 'Juice Oracle is licensed under CC BY-NC-SA 4.0. Translations of the oracle tables use the same license.'
	String get license => 'Juice Oracle is licensed under CC BY-NC-SA 4.0. Translations of the oracle tables use the same license.';
}

// Path: about.developer
class Translations$about$developer$en {
	Translations$about$developer$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'App Developer'
	String get title => 'App Developer';

	/// {name} is the app developer's full name (John Kordich). Names are not translated.
	///
	/// en: 'This app was independently created by {name}, an artist and software engineer who loves all types of games. Built just for fun to make the Juice Oracle more accessible!'
	String body({required Object name}) => 'This app was independently created by ${name}, an artist and software engineer who loves all types of games. Built just for fun to make the Juice Oracle more accessible!';

	/// Button that opens the developer's GitHub profile. Brand name, usually not translated.
	///
	/// en: 'GitHub'
	String get github => 'GitHub';

	/// Button that opens the app's source code repository
	///
	/// en: 'Source'
	String get source => 'Source';
}

// Path: challenge.types
class Translations$challenge$types$en {
	Translations$challenge$types$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Physical'
	String get physical => 'Physical';

	/// en: 'Mental'
	String get mental => 'Mental';
}

// Path: challenge.dcMethods
class Translations$challenge$dcMethods$en {
	Translations$challenge$dcMethods$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Random'
	String get random => 'Random';

	/// en: 'Easy'
	String get easy => 'Easy';

	/// en: 'Hard'
	String get hard => 'Hard';

	/// en: 'Balanced'
	String get balanced => 'Balanced';
}

// Path: challenge.chances
class Translations$challenge$chances$en {
	Translations$challenge$chances$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Very Unlikely'
	String get veryUnlikely => 'Very Unlikely';

	/// en: 'Unlikely'
	String get unlikely => 'Unlikely';

	/// en: 'Possible'
	String get possible => 'Possible';

	/// en: 'Even Odds'
	String get evenOdds => 'Even Odds';

	/// en: 'Likely'
	String get likely => 'Likely';

	/// en: 'Very Likely'
	String get veryLikely => 'Very Likely';

	/// en: 'Almost Certain'
	String get almostCertain => 'Almost Certain';
}

// Path: challenge.results
class Translations$challenge$results$en {
	Translations$challenge$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Challenge'
	String get fullTitle => 'Challenge';

	/// en: 'DC'
	String get dcTitle => 'DC';

	/// en: 'Quick DC'
	String get quickDcTitle => 'Quick DC';

	/// en: 'Physical Challenge'
	String get physicalTitle => 'Physical Challenge';

	/// en: 'Mental Challenge'
	String get mentalTitle => 'Mental Challenge';

	/// en: '% Chance'
	String get percentTitle => '% Chance';

	/// Difficulty class with its number, e.g. "DC 12". Keep "DC" unless your language has a standard abbreviation.
	///
	/// en: 'DC {dc}'
	String dc({required Object dc}) => 'DC ${dc}';

	/// A DC method with its dice, e.g. "Easy (1d10@+)". {dice} is dice notation.
	///
	/// en: '{method} ({dice})'
	String dcMethod({required Object method, required Object dice}) => '${method} (${dice})';

	/// A rolled DC with its method, e.g. "DC 12 (Easy (1d10@+))".
	///
	/// en: 'DC {dc} ({method})'
	String dcWithMethod({required Object dc, required Object method}) => 'DC ${dc} (${method})';

	/// A skill with its DC, e.g. "Stealth (DC 12)".
	///
	/// en: '{skill} (DC {dc})'
	String skill({required Object skill, required Object dc}) => '${skill} (DC ${dc})';

	/// Physical skill or mental skill: the player passes one of them. e.g. "Stealth (DC 12) OR Nature (DC 9)".
	///
	/// en: '{physical} (DC {physicalDc}) OR {mental} (DC {mentalDc})'
	String full({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} (DC ${physicalDc}) OR ${mental} (DC ${mentalDc})';

	/// A range of percentages, e.g. "34-50%".
	///
	/// en: '{min}-{max}%'
	String percentRange({required Object min, required Object max}) => '${min}-${max}%';
}

// Path: challenge.display
class Translations$challenge$display$en {
	Translations$challenge$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Die roll under a skill on the result card.
	///
	/// en: 'Roll: {roll}'
	String roll({required Object roll}) => 'Roll: ${roll}';

	/// DC method under a result, in parentheses.
	///
	/// en: '({method})'
	String method({required Object method}) => '(${method})';
}

// Path: challenge.dialog
class Translations$challenge$dialog$en {
	Translations$challenge$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Challenge'
	String get title => 'Challenge';

	/// en: 'Challenge Procedure'
	String get procedureTitle => 'Challenge Procedure';

	/// Four numbered steps, one per line.
	///
	/// en: '1. Roll Physical + Mental challenge with DCs 2. Create a situation where both make sense 3. Choose ONE path - only need to pass one! 4. Fail = Pay The Price (may lock out other option)'
	String get procedure => '1. Roll Physical + Mental challenge with DCs\n2. Create a situation where both make sense\n3. Choose ONE path - only need to pass one!\n4. Fail = Pay The Price (may lock out other option)';

	/// en: 'Full Challenge'
	String get fullChallenge => 'Full Challenge';

	/// en: 'Rolls 1 Physical + 1 Mental with separate DCs for each:'
	String get fullChallengeHint => 'Rolls 1 Physical + 1 Mental with separate DCs for each:';

	/// Buttons that roll a full challenge. Hints are tiny: keep them short.
	///
	/// en: 'Random DCs'
	String get randomDcs => 'Random DCs';

	/// en: '1d10 each'
	String get randomDcsHint => '1d10 each';

	/// en: 'Easy DCs'
	String get easyDcs => 'Easy DCs';

	/// en: 'advantage'
	String get easyDcsHint => 'advantage';

	/// en: 'Hard DCs'
	String get hardDcs => 'Hard DCs';

	/// en: 'disadvantage'
	String get hardDcsHint => 'disadvantage';

	/// en: 'DC Methods'
	String get dcMethods => 'DC Methods';

	/// en: '5 ways to generate a DC:'
	String get dcMethodsHint => '5 ways to generate a DC:';

	/// en: 'Quick DC'
	String get quickDc => 'Quick DC';

	/// en: 'Random DC'
	String get randomDc => 'Random DC';

	/// en: 'Balanced DC'
	String get balancedDc => 'Balanced DC';

	/// 1d100 roll weighted like a bell curve. Keep it very short.
	///
	/// en: '1d100 bell'
	String get balancedDcHint => '1d100 bell';

	/// en: 'Easy DC'
	String get easyDc => 'Easy DC';

	/// en: 'Hard DC'
	String get hardDc => 'Hard DC';

	/// Tiny hints under DC buttons: the range of DCs a method gives.
	///
	/// en: 'middle DCs'
	String get middleDcs => 'middle DCs';

	/// en: 'lower DC'
	String get lowerDc => 'lower DC';

	/// en: 'higher DC'
	String get higherDc => 'higher DC';

	/// en: 'Individual Skills'
	String get individualSkills => 'Individual Skills';

	/// Three sample skills from the table, then an ellipsis.
	///
	/// en: '{first}, {second}, {third}...'
	String skillsHint({required Object first, required Object second, required Object third}) => '${first}, ${second}, ${third}...';

	/// en: 'Examples'
	String get examples => 'Examples';

	/// Example challenge: a physical skill, a mental skill and a scene that fits both.
	///
	/// en: '{physical} or {mental} - {scenario}'
	TextSpan example({required InlineSpan physical, required InlineSpan mental, required InlineSpan scenario}) => TextSpan(children: [
		physical,
		const TextSpan(text: ' or '),
		mental,
		const TextSpan(text: ' - '),
		scenario,
	]);

	/// Example scenes. elusiveCreature fits Stealth or Nature, natives fits Sleight of Hand or Language, martialArts fits Acrobatics or Religion.
	late final Translations$challenge$dialog$scenarios$en scenarios = Translations$challenge$dialog$scenarios$en.internal(_root);
}

// Path: common.relativeTime
class Translations$common$relativeTime$en {
	Translations$common$relativeTime$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get justNow => 'Just now';

	/// en: '(one) {{n}m ago} (other) {{n}m ago}'
	String minutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n}m ago',
		other: '${n}m ago',
	);

	/// en: '(one) {{n}h ago} (other) {{n}h ago}'
	String hoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n}h ago',
		other: '${n}h ago',
	);

	/// en: '(one) {{n}d ago} (other) {{n}d ago}'
	String daysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n}d ago',
		other: '${n}d ago',
	);
}

// Path: conversation.favor
class Translations$conversation$favor$en {
	Translations$conversation$favor$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Strongly Opposed'
	String get stronglyOpposed => 'Strongly Opposed';

	/// en: 'Hesitant'
	String get hesitant => 'Hesitant';

	/// en: 'Neutral/Questioning'
	String get neutralQuestioning => 'Neutral/Questioning';

	/// en: 'Cautious Support'
	String get cautiousSupport => 'Cautious Support';

	/// en: 'Strongly In Favor'
	String get stronglyInFavor => 'Strongly In Favor';
}

// Path: conversation.results
class Translations$conversation$results$en {
	Translations$conversation$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'NPC Information (2d100)'
	String get informationTitle => 'NPC Information (2d100)';

	/// en: 'Companion Response (1d100)'
	String get companionTitle => 'Companion Response (1d100)';

	/// Keep the dice notation 1d100@+ / 1d100@-.
	///
	/// en: 'Companion Response (1d100@+ In Favor)'
	String get companionTitleInFavor => 'Companion Response (1d100@+ In Favor)';

	/// en: 'Companion Response (1d100@- Opposed)'
	String get companionTitleOpposed => 'Companion Response (1d100@- Opposed)';

	/// en: 'Dialog Topic (1d100)'
	String get dialogTopicTitle => 'Dialog Topic (1d100)';
}

// Path: conversation.display
class Translations$conversation$display$en {
	Translations$conversation$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Uppercase badge on result cards. Keep it short.
	///
	/// en: 'DIALOG TOPIC'
	String get dialogTopic => 'DIALOG TOPIC';
}

// Path: conversation.dialog
class Translations$conversation$dialog$en {
	Translations$conversation$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Extended NPC Conversation'
	String get title => 'Extended NPC Conversation';

	/// en: 'Plot Knowledge • Companion Responses • Dialog Topics'
	String get sections => 'Plot Knowledge • Companion Responses • Dialog Topics';

	/// en: 'Alternative to the Dialog Grid mini-game. NPCs make the world feel alive!'
	String get intro => 'Alternative to the Dialog Grid mini-game. NPCs make the world feel alive!';

	/// en: 'Information'
	String get information => 'Information';

	/// en: 'Roll 2d100 to determine what an NPC is talking about. Could be a response to asking for info, or something overheard.'
	String get informationHint => 'Roll 2d100 to determine what an NPC is talking about. Could be a response to asking for info, or something overheard.';

	/// en: 'Roll Information'
	String get rollInformation => 'Roll Information';

	/// en: 'Type + Topic (2d100)'
	String get rollInformationHint => 'Type + Topic (2d100)';

	/// en: 'Companion Response'
	String get companionResponse => 'Companion Response';

	/// en: 'Responses to "the plan". Ordered such that bigger numbers are more in favor, smaller numbers are more opposed.'
	String get companionResponseHint => 'Responses to "the plan". Ordered such that bigger numbers are more in favor, smaller numbers are more opposed.';

	/// en: 'Attitude Bias'
	String get attitudeBias => 'Attitude Bias';

	/// en: 'None'
	String get skewNone => 'None';

	/// Roll with disadvantage (@-) or advantage (@+). Keep the @- / @+ notation.
	///
	/// en: '@- Opposed'
	String get skewOpposed => '@- Opposed';

	/// en: '@+ In Favor'
	String get skewInFavor => '@+ In Favor';

	/// en: 'Roll Companion Response'
	String get rollCompanionResponse => 'Roll Companion Response';

	/// en: '1d100'
	String get rollCompanionResponseHint => '1d100';

	/// en: '1d100 @- Opposed'
	String get rollCompanionResponseHintOpposed => '1d100 @- Opposed';

	/// en: '1d100 @+ In Favor'
	String get rollCompanionResponseHintInFavor => '1d100 @+ In Favor';

	/// en: 'Dialog Topic'
	String get dialogTopic => 'Dialog Topic';

	/// en: 'What are NPCs talking about? More topics than the standard table. Also usable for News, letters, books, writing on walls, etc.'
	String get dialogTopicHint => 'What are NPCs talking about? More topics than the standard table. Also usable for News, letters, books, writing on walls, etc.';

	/// en: 'Roll Dialog Topic'
	String get rollDialogTopic => 'Roll Dialog Topic';

	/// en: 'What NPCs are discussing (1d100)'
	String get rollDialogTopicHint => 'What NPCs are discussing (1d100)';

	/// en: 'Response Favor Levels'
	String get favorLevels => 'Response Favor Levels';

	/// Same levels as favor, in the dialog's reference table next to roll ranges.
	late final Translations$conversation$dialog$favor$en favor = Translations$conversation$dialog$favor$en.internal(_root);

	/// en: 'Tip: Use the Dialog Grid (Dialog button) for a more interactive mini-game experience with position tracking.'
	String get tip => 'Tip: Use the Dialog Grid (Dialog button) for a more interactive mini-game experience with position tracking.';
}

// Path: details.types
class Translations$details$types$en {
	Translations$details$types$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Color'
	String get color => 'Color';

	/// en: 'Property'
	String get property => 'Property';

	/// en: 'Detail'
	String get detail => 'Detail';

	/// en: 'History'
	String get history => 'History';
}

// Path: details.colors.0
class Translations$details$colors$0$en with DetailColor {
	Translations$details$colors$0$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Shade'
	@override String get short => 'Shade';

	/// en: 'Shade Black'
	@override String get full => 'Shade Black';
}

// Path: details.colors.1
class Translations$details$colors$1$en with DetailColor {
	Translations$details$colors$1$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leather'
	@override String get short => 'Leather';

	/// en: 'Leather Brown'
	@override String get full => 'Leather Brown';
}

// Path: details.colors.2
class Translations$details$colors$2$en with DetailColor {
	Translations$details$colors$2$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Highlight'
	@override String get short => 'Highlight';

	/// en: 'Highlight Yellow'
	@override String get full => 'Highlight Yellow';
}

// Path: details.colors.3
class Translations$details$colors$3$en with DetailColor {
	Translations$details$colors$3$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forest'
	@override String get short => 'Forest';

	/// en: 'Forest Green'
	@override String get full => 'Forest Green';
}

// Path: details.colors.4
class Translations$details$colors$4$en with DetailColor {
	Translations$details$colors$4$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cobalt'
	@override String get short => 'Cobalt';

	/// en: 'Cobalt Blue'
	@override String get full => 'Cobalt Blue';
}

// Path: details.colors.5
class Translations$details$colors$5$en with DetailColor {
	Translations$details$colors$5$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Crimson'
	@override String get short => 'Crimson';

	/// en: 'Crimson Red'
	@override String get full => 'Crimson Red';
}

// Path: details.colors.6
class Translations$details$colors$6$en with DetailColor {
	Translations$details$colors$6$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Royal'
	@override String get short => 'Royal';

	/// en: 'Royal Violet'
	@override String get full => 'Royal Violet';
}

// Path: details.colors.7
class Translations$details$colors$7$en with DetailColor {
	Translations$details$colors$7$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Metallic'
	@override String get short => 'Metallic';

	/// en: 'Metallic Silver'
	@override String get full => 'Metallic Silver';
}

// Path: details.colors.8
class Translations$details$colors$8$en with DetailColor {
	Translations$details$colors$8$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Midas'
	@override String get short => 'Midas';

	/// en: 'Midas Gold'
	@override String get full => 'Midas Gold';
}

// Path: details.colors.9
class Translations$details$colors$9$en with DetailColor {
	Translations$details$colors$9$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Holy'
	@override String get short => 'Holy';

	/// en: 'Holy White'
	@override String get full => 'Holy White';
}

// Path: details.modifiers
class Translations$details$modifiers$en {
	Translations$details$modifiers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Negative Emotion'
	String get negativeEmotion => 'Negative Emotion';

	/// en: 'Disfavors PC'
	String get disfavorsPc => 'Disfavors PC';

	/// en: 'Disfavors Thread'
	String get disfavorsThread => 'Disfavors Thread';

	/// en: 'Disfavors NPC'
	String get disfavorsNpc => 'Disfavors NPC';

	/// en: 'History'
	String get history => 'History';

	/// en: 'Property'
	String get property => 'Property';

	/// en: 'Favors NPC'
	String get favorsNpc => 'Favors NPC';

	/// en: 'Favors Thread'
	String get favorsThread => 'Favors Thread';

	/// en: 'Favors PC'
	String get favorsPc => 'Favors PC';

	/// en: 'Positive Emotion'
	String get positiveEmotion => 'Positive Emotion';
}

// Path: details.guidance
class Translations$details$guidance$en {
	Translations$details$guidance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// How to read each detail result, from the Juice Oracle instructions. prompt is shown under the result; description and examples explain it.
	late final Translations$details$guidance$texts$en texts = Translations$details$guidance$texts$en.internal(_root);

	/// Hint under a detail result: what to roll next. Thread list and Character list are the player's own lists.
	late final Translations$details$guidance$followUpRolls$en followUpRolls = Translations$details$guidance$followUpRolls$en.internal(_root);

	late final Translations$details$guidance$skewNotes$en skewNotes = Translations$details$guidance$skewNotes$en.internal(_root);
}

// Path: details.results
class Translations$details$results$en {
	Translations$details$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Properties'
	String get propertiesTitle => 'Properties';

	/// A property with its intensity, e.g. "Age (Major)".
	///
	/// en: '{property} ({intensity})'
	String property({required Object property, required Object intensity}) => '${property} (${intensity})';

	/// Two rolled properties, e.g. "Age (Major) + Weight (Minor)".
	///
	/// en: '{first} + {second}'
	String properties({required Object first, required Object second}) => '${first} + ${second}';

	/// A color with its emoji swatch, e.g. "🟥 Crimson Red".
	///
	/// en: '{emoji} {text}'
	String withEmoji({required Object emoji, required Object text}) => '${emoji} ${text}';

	/// A detail result and the follow-up roll it asked for, e.g. "History → Past Scene".
	///
	/// en: '{detail} → {followUp}'
	String followUp({required Object detail, required Object followUp}) => '${detail} → ${followUp}';
}

// Path: details.dialog
class Translations$details$dialog$en {
	Translations$details$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Details'
	String get title => 'Details';

	/// Where the tables are in the Juice Oracle booklet.
	///
	/// en: 'Front Page'
	String get subtitle => 'Front Page';

	/// en: 'Add flavor to NPCs, items, settlements, or interpret oracle results.'
	String get intro => 'Add flavor to NPCs, items, settlements, or interpret oracle results.';

	/// en: 'Color'
	String get colorTitle => 'Color';

	/// en: 'Eye/hair color, armor accents, banners, dragon species...'
	String get colorDescription => 'Eye/hair color, armor accents, banners, dragon species...';

	/// en: 'Roll Color'
	String get rollColor => 'Roll Color';

	/// en: 'Property'
	String get propertyTitle => 'Property';

	/// Uppercase badge. Keep it short.
	///
	/// en: 'ESSENTIAL'
	String get essential => 'ESSENTIAL';

	/// Quote from the Juice Oracle author.
	///
	/// en: '"If you only take one table from this whole thing, take this one."'
	String get propertyQuote => '"If you only take one table from this whole thing, take this one."';

	/// en: 'Property'
	String get property => 'Property';

	/// en: 'Age • Size • Value • Style • Power • Quality...'
	String get propertyExamples => 'Age • Size • Value • Style • Power • Quality...';

	/// en: 'Intensity'
	String get intensity => 'Intensity';

	/// en: 'Minimal → Minor → Mundane → Major → Max'
	String get intensityScale => 'Minimal → Minor → Mundane → Major → Max';

	/// en: 'Property ×2'
	String get twoProperties => 'Property ×2';

	/// en: 'Recommended'
	String get recommended => 'Recommended';

	/// en: '×1'
	String get oneProperty => '×1';

	/// en: 'Single'
	String get single => 'Single';

	/// en: 'Detail'
	String get detailTitle => 'Detail';

	/// en: 'Oracle threw a curveball? Ground meaning to a thread, character, or emotion.'
	String get detailDescription => 'Oracle threw a curveball? Ground meaning to a thread, character, or emotion.';

	/// en: 'Roll Detail'
	String get rollDetail => 'Roll Detail';

	/// en: 'Emotion / Favors / Disfavors (PC, Thread, NPC)'
	String get rollDetailHint => 'Emotion / Favors / Disfavors (PC, Thread, NPC)';

	/// en: 'Positive'
	String get positive => 'Positive';

	/// en: 'Favorable'
	String get favorable => 'Favorable';

	/// en: 'Negative'
	String get negative => 'Negative';

	/// en: 'Unfavorable'
	String get unfavorable => 'Unfavorable';

	/// en: 'History'
	String get historyTitle => 'History';

	/// en: 'Tie elements to the past: backstory, past scenes, previous actions, or threads.'
	String get historyDescription => 'Tie elements to the past: backstory, past scenes, previous actions, or threads.';

	/// en: 'Roll History'
	String get rollHistory => 'Roll History';

	/// en: 'Backstory → Past Thread → Current Action...'
	String get rollHistoryHint => 'Backstory → Past Thread → Current Action...';

	/// en: 'Recent'
	String get recent => 'Recent';

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Distant'
	String get distant => 'Distant';

	/// en: 'Past'
	String get past => 'Past';
}

// Path: dialogGenerator.fragments
class Translations$dialogGenerator$fragments$en {
	Translations$dialogGenerator$fragments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fact'
	String get fact => 'Fact';

	/// en: 'Query'
	String get query => 'Query';

	/// en: 'Need'
	String get need => 'Need';

	/// en: 'Want'
	String get want => 'Want';

	/// en: 'Action'
	String get action => 'Action';

	/// en: 'Denial'
	String get denial => 'Denial';

	/// en: 'Support'
	String get support => 'Support';
}

// Path: dialogGenerator.fragmentDescriptions
class Translations$dialogGenerator$fragmentDescriptions$en {
	Translations$dialogGenerator$fragmentDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'NPC states a fact or observation'
	String get fact => 'NPC states a fact or observation';

	/// en: 'NPC asks a question'
	String get query => 'NPC asks a question';

	/// en: 'NPC expresses a need or requirement'
	String get need => 'NPC expresses a need or requirement';

	/// en: 'NPC expresses a desire or wish'
	String get want => 'NPC expresses a desire or wish';

	/// en: 'NPC describes or suggests an action'
	String get action => 'NPC describes or suggests an action';

	/// en: 'NPC denies, refuses, or disagrees'
	String get denial => 'NPC denies, refuses, or disagrees';

	/// en: 'NPC offers support or agreement'
	String get support => 'NPC offers support or agreement';
}

// Path: dialogGenerator.tones
class Translations$dialogGenerator$tones$en {
	Translations$dialogGenerator$tones$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Neutral'
	String get neutral => 'Neutral';

	/// en: 'Defensive'
	String get defensive => 'Defensive';

	/// en: 'Aggressive'
	String get aggressive => 'Aggressive';

	/// en: 'Helpful'
	String get helpful => 'Helpful';
}

// Path: dialogGenerator.subjects
class Translations$dialogGenerator$subjects$en {
	Translations$dialogGenerator$subjects$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Them'
	String get them => 'Them';

	/// en: 'Me'
	String get me => 'Me';

	/// en: 'You'
	String get you => 'You';

	/// en: 'Us'
	String get us => 'Us';
}

// Path: dialogGenerator.tenses
class Translations$dialogGenerator$tenses$en {
	Translations$dialogGenerator$tenses$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Past'
	String get past => 'Past';

	/// en: 'Present'
	String get present => 'Present';
}

// Path: dialogGenerator.results
class Translations$dialogGenerator$results$en {
	Translations$dialogGenerator$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dialog'
	String get title => 'Dialog';

	/// History line for a move on the grid, e.g. "→ Query (Past) [Helpful tone about Them]".
	///
	/// en: '→ {fragment} ({tense}) [{tone} tone about {subject}]'
	String move({required Object fragment, required Object tense, required Object tone, required Object subject}) => '→ ${fragment} (${tense}) [${tone} tone about ${subject}]';

	/// en: '[{tone} tone about {subject}] DOUBLES - Conversation Ends'
	String doubles({required Object tone, required Object subject}) => '[${tone} tone about ${subject}] DOUBLES - Conversation Ends';

	/// Move from one grid cell to another. {arrow} is ↑, ↓, ← or →.
	///
	/// en: '{from} {arrow} {to}'
	String movement({required Object from, required Object arrow, required Object to}) => '${from} ${arrow} ${to}';

	/// en: 'Conversation ends (doubles)'
	String get movementEnds => 'Conversation ends (doubles)';
}

// Path: dialogGenerator.display
class Translations$dialogGenerator$display$en {
	Translations$dialogGenerator$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'DOUBLES!'
	String get doubles => 'DOUBLES!';

	/// en: 'Conversation Ends'
	String get conversationEnds => 'Conversation Ends';

	/// en: 'The NPC wants to stop. They might be done talking, walk away, or retreat.'
	String get conversationEndsHint => 'The NPC wants to stop. They might be done talking, walk away, or retreat.';

	/// en: '📜 About the Past'
	String get aboutPast => '📜 About the Past';

	/// en: '📍 About the Present'
	String get aboutPresent => '📍 About the Present';

	/// en: 'Tone'
	String get tone => 'Tone';

	/// en: 'Subject'
	String get subject => 'Subject';
}

// Path: dialogGenerator.dialog
class Translations$dialogGenerator$dialog$en {
	Translations$dialogGenerator$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'NPC Dialog Grid'
	String get title => 'NPC Dialog Grid';

	/// en: 'A mini-game to generate NPC conversations.'
	String get intro => 'A mini-game to generate NPC conversations.';

	/// en: '• Tap any cell to set your starting position • Roll 2d10: 1st = Direction + Tone, 2nd = Subject • Doubles = Conversation ends • Edges wrap around'
	String get rules => '• Tap any cell to set your starting position\n• Roll 2d10: 1st = Direction + Tone, 2nd = Subject\n• Doubles = Conversation ends\n• Edges wrap around';

	/// Legend above the grid. The part inside past(...) is shown in italics, like the past rows.
	///
	/// en: 'Top 2 rows = {past(Past)} / Bottom 3 = {present(Present)}'
	TextSpan gridLegend({required InlineSpanBuilder past, required InlineSpanBuilder present}) => TextSpan(children: [
		const TextSpan(text: 'Top 2 rows = '),
		past('Past'),
		const TextSpan(text: ' / Bottom 3 = '),
		present('Present'),
	]);

	/// en: 'Conversation Active'
	String get conversationActive => 'Conversation Active';

	/// en: 'Conversation Ended'
	String get conversationEnded => 'Conversation Ended';

	/// Label before the current grid cell. Keep the trailing space if your language needs one.
	///
	/// en: 'Current: '
	String get current => 'Current: ';

	/// en: 'Roll 2d10'
	String get roll => 'Roll 2d10';

	/// en: 'Roll (New)'
	String get rollNew => 'Roll (New)';

	/// Tooltip of the reset button. "Fact" is the center cell, see fragments.fact.
	///
	/// en: 'Reset to Fact (center)'
	String get reset => 'Reset to Fact (center)';

	/// en: '1st Die (Direction + Tone):'
	String get firstDie => '1st Die (Direction + Tone):';

	/// en: '2nd Die (Subject):'
	String get secondDie => '2nd Die (Subject):';

	/// Die ranges of the second d10. {them}, {me}, {you}, {us} are the subjects labels.
	///
	/// en: '1-2: {them} • 3-5: {me} • 6-8: {you} • 9-0: {us}'
	String subjectLegend({required Object them, required Object me, required Object you, required Object us}) => '1-2: ${them}  •  3-5: ${me}  •  6-8: ${you}  •  9-0: ${us}';
}

// Path: dice.results
class Translations$dice$results$en {
	Translations$dice$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// History card title for a roll with advantage (best of two rolls). {dice} is dice notation like 2d6.
	///
	/// en: '{dice} (advantage)'
	String advantage({required Object dice}) => '${dice} (advantage)';

	/// History card title for a roll with disadvantage (worst of two rolls). {dice} is dice notation like 2d6.
	///
	/// en: '{dice} (disadvantage)'
	String disadvantage({required Object dice}) => '${dice} (disadvantage)';

	/// History card title for a skewed d6 roll. {dice} is dice notation like 2d6, {skew} a signed number like +2 or -1.
	///
	/// en: '{dice} (skew {skew})'
	String skewed({required Object dice, required Object skew}) => '${dice} (skew ${skew})';

	/// Result line of an advantage or disadvantage roll. Both are dice sums: the kept roll and the discarded one.
	///
	/// en: 'Chose {chosen} over {discarded}'
	String chose({required Object chosen, required Object discarded}) => 'Chose ${chosen} over ${discarded}';
}

// Path: dice.dialog
class Translations$dice$dialog$en {
	Translations$dice$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll Dice'
	String get title => 'Roll Dice';

	/// Line under the dialog title, depends on the selected dice mode.
	late final Translations$dice$dialog$subtitle$en subtitle = Translations$dice$dialog$subtitle$en.internal(_root);

	/// Dice mode toggle at the top of the dialog. Keep them short: three share one row.
	late final Translations$dice$dialog$modes$en modes = Translations$dice$dialog$modes$en.internal(_root);

	/// Screen reader label of a dice mode toggle. {mode} is one of the modes above.
	///
	/// en: '{mode} dice mode'
	String modeSemantics({required Object mode}) => '${mode} dice mode';

	/// Section headers.
	///
	/// en: 'Quick Roll'
	String get quickRoll => 'Quick Roll';

	/// en: 'Custom Configuration'
	String get customConfiguration => 'Custom Configuration';

	/// Tooltips of the quick roll chips 1d6, 2d6, 1d10, 1d100, 1d20 and 3d6: what each roll is used for.
	late final Translations$dice$dialog$standardPresets$en standardPresets = Translations$dice$dialog$standardPresets$en.internal(_root);

	/// Tooltips of the quick roll chips 2dF, 4dF and 1dF. Fate Core and Fate Accelerated are game names.
	late final Translations$dice$dialog$fatePresets$en fatePresets = Translations$dice$dialog$fatePresets$en.internal(_root);

	/// Number of dice to roll.
	///
	/// en: 'Count'
	String get count => 'Count';

	/// en: 'Die Type'
	String get dieType => 'Die Type';

	/// Number of Fate dice to roll.
	///
	/// en: 'Fate Dice'
	String get fateDice => 'Fate Dice';

	/// Keep the symbols [+], [ ] and [−].
	///
	/// en: 'Fate dice have 3 faces: [+] Plus, [ ] Blank, [−] Minus. Juice uses 2dF for Fate Checks.'
	String get fateInfo => 'Fate dice have 3 faces: [+] Plus, [ ] Blank, [−] Minus. Juice uses 2dF for Fate Checks.';

	/// Screen reader label and tooltip of a - or + stepper button. {label} is the stepper's label, like Count.
	///
	/// en: 'Decrease {label}'
	String decrease({required Object label}) => 'Decrease ${label}';

	/// en: 'Increase {label}'
	String increase({required Object label}) => 'Increase ${label}';

	/// en: 'Decrease modifier'
	String get decreaseModifier => 'Decrease modifier';

	/// en: 'Increase modifier'
	String get increaseModifier => 'Increase modifier';

	/// en: 'Skew'
	String get skew => 'Skew';

	/// en: 'No skew'
	String get noSkew => 'No skew';

	/// Badge of the skew slider. {skew} is a signed number like +2 or -1.
	///
	/// en: 'High ({skew})'
	String highSkew({required Object skew}) => 'High (${skew})';

	/// en: 'Low ({skew})'
	String lowSkew({required Object skew}) => 'Low (${skew})';

	/// en: 'Skew shifts d6 results toward lower or higher values'
	String get skewHint => 'Skew shifts d6 results toward lower or higher values';

	/// en: 'Advantage'
	String get advantage => 'Advantage';

	/// en: 'Disadvantage'
	String get disadvantage => 'Disadvantage';

	/// en: 'Modifier'
	String get modifier => 'Modifier';

	/// en: 'Roll Preview'
	String get rollPreview => 'Roll Preview';

	/// Main button that rolls the dice.
	///
	/// en: 'Roll!'
	String get roll => 'Roll!';
}

// Path: dungeon.areaTypes
class Translations$dungeon$areaTypes$en {
	Translations$dungeon$areaTypes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Passage'
	String get passage => 'Passage';

	/// en: 'Small Chamber: 3 Doors'
	String get smallChamber3Doors => 'Small Chamber: 3 Doors';

	/// en: 'Large Chamber: 3 Doors'
	String get largeChamber3Doors => 'Large Chamber: 3 Doors';

	/// en: 'Small Chamber: 2 Doors'
	String get smallChamber2Doors => 'Small Chamber: 2 Doors';

	/// en: 'Small Chamber: 1 Door'
	String get smallChamber1Door => 'Small Chamber: 1 Door';

	/// en: 'Locked Door'
	String get lockedDoor => 'Locked Door';

	/// en: 'Known / Expected'
	String get knownExpected => 'Known / Expected';

	/// en: 'Exit / Stairs'
	String get exitStairs => 'Exit / Stairs';

	/// en: 'Connection to Previous Area'
	String get connection => 'Connection to Previous Area';
}

// Path: dungeon.names
class Translations$dungeon$names$en {
	Translations$dungeon$names$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Dungeon name, first d10: the kind of place. Joined by names.full.
	List<String> get types => [
		'Catacombs',
		'Cavern',
		'Crypt',
		'Fortress',
		'Hideout',
		'Lair',
		'Mine',
		'Ruins',
		'Sanctuary',
		'Temple',
	];

	/// Dungeon name, second d10: an adjective for the subject. Joined by names.full.
	List<String> get descriptions => [
		'Bloodstained',
		'Chaotic',
		'Endless',
		'Fallen',
		'Forbidden',
		'Forgotten',
		'Shattered',
		'Shrouded',
		'Silent',
		'Unknown',
	];

	/// Dungeon name, third d10: a noun. Joined by names.full.
	List<String> get subjects => [
		'Blades',
		'Blight',
		'Darkness',
		'Fury',
		'Lies',
		'Madness',
		'Mist',
		'Prophecy',
		'Runes',
		'Terror',
	];

	/// Dungeon name, e.g. "Ruins of the Shattered Lies". Words are rolled at random, so pick forms that read well together.
	///
	/// en: '{type} of the {description} {subject}'
	String full({required Object type, required Object description, required Object subject}) => '${type} of the ${description} ${subject}';
}

// Path: dungeon.encounters
class Translations$dungeon$encounters$en {
	Translations$dungeon$encounters$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monster'
	String get monster => 'Monster';

	/// en: 'Natural Hazard'
	String get naturalHazard => 'Natural Hazard';

	/// en: 'Challenge'
	String get challenge => 'Challenge';

	/// en: 'Immersion'
	String get immersion => 'Immersion';

	/// en: 'Safety'
	String get safety => 'Safety';

	/// en: 'Known'
	String get known => 'Known';

	/// en: 'Trap'
	String get trap => 'Trap';

	/// en: 'Feature'
	String get feature => 'Feature';

	/// en: 'Key'
	String get key => 'Key';

	/// en: 'Treasure'
	String get treasure => 'Treasure';
}

// Path: dungeon.monster
class Translations$dungeon$monster$en {
	Translations$dungeon$monster$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Dungeon monster table, column 1, d10: what the creature is like. Joined by monster.full.
	List<String> get descriptors => [
		'Agile',
		'Beast',
		'Clothed',
		'Composite',
		'Decayed',
		'Elemental',
		'Inscribed',
		'Intimidating',
		'Levitating',
		'Nightmarish',
	];

	/// Dungeon monster table, column 2, d10: its special ability. Joined by monster.full.
	List<String> get abilities => [
		'Climb',
		'Detect',
		'Drain',
		'Entangle',
		'Illusion',
		'Immune',
		'Magic',
		'Paralyze',
		'Pierce',
		'Ranged',
	];

	/// A dungeon monster, e.g. "Agile creature with Climb".
	///
	/// en: '{descriptor} creature with {ability}'
	String full({required Object descriptor, required Object ability}) => '${descriptor} creature with ${ability}';
}

// Path: dungeon.trap
class Translations$dungeon$trap$en {
	Translations$dungeon$trap$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Dungeon trap table, column 1, d10: what the trap does. Joined by trap.full.
	List<String> get actions => [
		'Ambush',
		'Collapse',
		'Divert',
		'Imitate',
		'Lure',
		'Obscure',
		'Summon',
		'Surprise',
		'Surround',
		'Trigger',
	];

	/// Dungeon trap table, column 2, d10: what it involves. Joined by trap.full.
	List<String> get subjects => [
		'Alarm',
		'Barrier',
		'Decay',
		'Denizen',
		'Fall',
		'Fire',
		'Light',
		'Path',
		'Poison',
		'Projectile',
	];

	/// A dungeon trap, e.g. "Ambush trap with Fire".
	///
	/// en: '{action} trap with {subject}'
	String full({required Object action, required Object subject}) => '${action} trap with ${subject}';
}

// Path: dungeon.detailKinds
class Translations$dungeon$detailKinds$en {
	Translations$dungeon$detailKinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Passage'
	String get passage => 'Passage';

	/// en: 'Condition'
	String get condition => 'Condition';

	/// en: 'Encounter'
	String get encounter => 'Encounter';

	/// en: 'Feature'
	String get feature => 'Feature';

	/// en: 'Natural Hazard'
	String get naturalHazard => 'Natural Hazard';
}

// Path: dungeon.phases
class Translations$dungeon$phases$en {
	Translations$dungeon$phases$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Entering'
	String get entering => 'Entering';

	/// en: 'Exploring'
	String get exploring => 'Exploring';
}

// Path: dungeon.trapOutcomes
class Translations$dungeon$trapOutcomes$en {
	Translations$dungeon$trapOutcomes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'AVOID'
	String get avoid => 'AVOID';

	/// en: 'LOCATE'
	String get locate => 'LOCATE';

	/// en: 'TRIGGER'
	String get trigger => 'TRIGGER';
}

// Path: dungeon.trapOutcomeDescriptions
class Translations$dungeon$trapOutcomeDescriptions$en {
	Translations$dungeon$trapOutcomeDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You find the trap and completely bypass it. No issues.'
	String get avoid => 'You find the trap and completely bypass it. No issues.';

	/// en: 'You find the trap but must disarm or bypass it.'
	String get locate => 'You find the trap but must disarm or bypass it.';

	/// en: 'You trigger the trap and suffer the consequences.'
	String get trigger => 'You trigger the trap and suffer the consequences.';
}

// Path: dungeon.results
class Translations$dungeon$results$en {
	Translations$dungeon$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dungeon Name'
	String get nameTitle => 'Dungeon Name';

	/// {dice} is a formula like 1d10@-.
	///
	/// en: '{phase} ({dice})'
	String phaseWithDice({required Object phase, required Object dice}) => '${phase} (${dice})';

	/// {phase} is results.phaseWithDice, e.g. "Entering (1d10@-)".
	///
	/// en: 'Dungeon Area ({phase})'
	String areaTitle({required Object phase}) => 'Dungeon Area (${phase})';

	/// en: 'Dungeon Area'
	String get fullAreaTitle => 'Dungeon Area';

	/// Title of a single dungeon table roll without dice. {kind} is from detailKinds.
	///
	/// en: 'Dungeon {kind}'
	String detailTitle({required Object kind}) => 'Dungeon ${kind}';

	/// Title of a single dungeon table roll, e.g. "Passage (d6@+)". {kind} is from detailKinds.
	///
	/// en: '{kind} ({dice})'
	String detailWithDice({required Object kind, required Object dice}) => '${kind} (${dice})';

	/// en: 'Dungeon Monster'
	String get monsterTitle => 'Dungeon Monster';

	/// en: 'Dungeon Trap'
	String get trapTitle => 'Dungeon Trap';

	/// en: 'Dungeon Encounter'
	String get encounterTitle => 'Dungeon Encounter';

	/// en: 'Trap Procedure'
	String get trapProcedureTitle => 'Trap Procedure';

	late final Translations$dungeon$results$twoPassTitle$en twoPassTitle = Translations$dungeon$results$twoPassTitle$en.internal(_root);

	/// An area with the passage rolled for it, e.g. "Passage: Long".
	///
	/// en: '{area}: {passage}'
	String withPassage({required Object area, required Object passage}) => '${area}: ${passage}';

	/// en: '{text} (DOUBLES! Switch to Exploring)'
	String doublesSwitch({required Object text}) => '${text} (DOUBLES! Switch to Exploring)';

	/// Appended to an area when both dice match.
	///
	/// en: '{text} (DOUBLES!)'
	String doubles({required Object text}) => '${text} (DOUBLES!)';

	/// An area with its room condition, e.g. "Locked Door (Flooded)".
	///
	/// en: '{area} ({condition})'
	String withCondition({required Object area, required Object condition}) => '${area} (${condition})';

	/// A two-pass area reached through a passage.
	///
	/// en: '{text} via {passage}'
	String via({required Object text, required Object passage}) => '${text} via ${passage}';

	/// {deadEnd} is areaTypes.smallChamber1Door.
	///
	/// en: '{text} [2nd DOUBLES - All unrevealed paths become {deadEnd}]'
	String secondDoubles({required Object text, required Object deadEnd}) => '${text} [2nd DOUBLES - All unrevealed paths become ${deadEnd}]';

	/// en: '{text} [DOUBLES - Switch to @- for remaining areas]'
	String firstDoubles({required Object text}) => '${text} [DOUBLES - Switch to @- for remaining areas]';

	/// An encounter type with the roll that describes it, e.g. "Trap: Ambush trap with Fire".
	///
	/// en: '{encounter}: {detail}'
	String withDetail({required Object encounter, required Object detail}) => '${encounter}: ${detail}';

	/// en: 'Perception DC {dc}'
	String perceptionDc({required Object dc}) => 'Perception DC ${dc}';

	/// en: 'Perception DC {dc} (Easy)'
	String perceptionDcEasy({required Object dc}) => 'Perception DC ${dc} (Easy)';

	/// en: 'Perception DC {dc} (Hard)'
	String perceptionDcHard({required Object dc}) => 'Perception DC ${dc} (Hard)';

	/// en: 'Searching (10 min, @+): Pass={pass}, Fail={fail}'
	String searching({required Object pass, required Object fail}) => 'Searching (10 min, @+): Pass=${pass}, Fail=${fail}';

	/// {pass} and {fail} are from trapOutcomes.
	///
	/// en: 'Passive Perception: Pass={pass}, Fail={fail}'
	String passive({required Object pass, required Object fail}) => 'Passive Perception: Pass=${pass}, Fail=${fail}';
}

// Path: dungeon.display
class Translations$dungeon$display$en {
	Translations$dungeon$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Encounter: {type}'
	String encounter({required Object type}) => 'Encounter: ${type}';

	/// en: 'Monster: {monster}'
	String monster({required Object monster}) => 'Monster: ${monster}';

	/// en: 'Trap: {trap}'
	String trap({required Object trap}) => 'Trap: ${trap}';

	/// en: '🎲 DOUBLES!'
	String get doubles => '🎲 DOUBLES!';

	/// en: 'Passage: {passage}'
	String passage({required Object passage}) => 'Passage: ${passage}';

	/// en: 'Condition: {condition}'
	String condition({required Object condition}) => 'Condition: ${condition}';

	/// en: '⚡ Secret/Treasure!'
	String get secretTreasure => '⚡ Secret/Treasure!';

	/// en: 'DC {dc}'
	String dc({required Object dc}) => 'DC ${dc}';
}

// Path: dungeon.dialog
class Translations$dungeon$dialog$en {
	Translations$dungeon$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dungeon Generator'
	String get title => 'Dungeon Generator';

	/// en: 'Reset dungeon map'
	String get resetTooltip => 'Reset dungeon map';

	/// Sticky header that shows which die to roll next.
	late final Translations$dungeon$dialog$status$en status = Translations$dungeon$dialog$status$en.internal(_root);

	/// Tiny checkbox labels in the header: first and second doubles of a two-pass map.
	///
	/// en: '1st'
	String get firstDoubles => '1st';

	/// en: '2nd'
	String get secondDoubles => '2nd';

	/// en: 'Dungeon Name'
	String get nameSection => 'Dungeon Name';

	/// en: 'Generate Name (3d10)'
	String get generateName => 'Generate Name (3d10)';

	/// en: '[Dungeon] of the [Description] [Subject]'
	String get generateNameHint => '[Dungeon] of the [Description] [Subject]';

	/// en: 'Map Generation'
	String get mapSection => 'Map Generation';

	/// en: 'One-Pass'
	String get onePass => 'One-Pass';

	/// en: 'Two-Pass'
	String get twoPass => 'Two-Pass';

	/// en: 'Two-Pass: Pre-generate map, then explore • Start 1d10@+ → 1st doubles → 1d10@- • 2nd doubles → STOP (remaining = dead ends) • Roll encounters during exploration phase'
	String get twoPassInfo => 'Two-Pass: Pre-generate map, then explore\n• Start 1d10@+ → 1st doubles → 1d10@-\n• 2nd doubles → STOP (remaining = dead ends)\n• Roll encounters during exploration phase';

	/// en: 'One-Pass: Explore as you generate • Start 1d10@- → doubles → switch to 1d10@+ • Roll encounters as you enter each room • Mimics "Skyrim" style: long way in, shortcut out'
	String get onePassInfo => 'One-Pass: Explore as you generate\n• Start 1d10@- → doubles → switch to 1d10@+\n• Roll encounters as you enter each room\n• Mimics "Skyrim" style: long way in, shortcut out';

	/// en: 'Next Area'
	String get nextArea => 'Next Area';

	/// {dice} is a formula like 1d10@+.
	///
	/// en: 'Layout only ({dice})'
	String layoutOnly({required Object dice}) => 'Layout only (${dice})';

	/// en: 'Area + Passage if applicable'
	String get areaAndPassage => 'Area + Passage if applicable';

	/// {deadEnd} is areaTypes.smallChamber1Door.
	///
	/// en: '🎲 2nd DOUBLES! STOP MAP GENERATION All remaining paths → {deadEnd}'
	String secondDoublesStop({required Object deadEnd}) => '🎲 2nd DOUBLES! STOP MAP GENERATION\nAll remaining paths → ${deadEnd}';

	/// en: '🎲 1st DOUBLES! Switching to @- for remaining areas'
	String get firstDoublesSwitch => '🎲 1st DOUBLES! Switching to @- for remaining areas';

	/// en: '🎲 DOUBLES! Switched to Exploring phase (@+)'
	String get doublesExploring => '🎲 DOUBLES! Switched to Exploring phase (@+)';

	/// en: 'Full Area + Condition'
	String get fullArea => 'Full Area + Condition';

	/// en: 'Area + Condition (no encounters)'
	String get fullAreaTwoPassHint => 'Area + Condition (no encounters)';

	/// en: 'Area + Condition + Passage'
	String get fullAreaHint => 'Area + Condition + Passage';

	/// en: 'Passage'
	String get passage => 'Passage';

	/// en: 'Manual passage roll ({dice})'
	String passageHint({required Object dice}) => 'Manual passage roll (${dice})';

	/// en: 'Condition'
	String get condition => 'Condition';

	/// en: 'Room state ({dice})'
	String conditionHint({required Object dice}) => 'Room state (${dice})';

	/// en: 'Passage/Condition Settings'
	String get passageSettings => 'Passage/Condition Settings';

	/// en: 'd6 = Linear/Unoccupied • d10 = Branching/Occupied @- = Smaller/Worse • @+ = Larger/Better'
	String get passageSettingsHint => 'd6 = Linear/Unoccupied  •  d10 = Branching/Occupied\n@- = Smaller/Worse  •  @+ = Larger/Better';

	/// en: 'Dungeon Encounter'
	String get encounterSection => 'Dungeon Encounter';

	/// Shorthand from the reference sheet: every 10 minutes roll 1d6 (natural hazard d6); trap: 10 minutes active perception with advantage avoids or locates, passive perception locates or triggers.
	///
	/// en: '10m 1d6 (NH: d6); Trap: 10m AP@+ A/L, PP L/T'
	String get encounterHeading => '10m 1d6 (NH: d6); Trap: 10m AP@+ A/L, PP L/T';

	/// en: 'd6 = Lingering 10+ min in unsafe area d10 = Entering area first time @+ = Better Encounters, @- = Worse'
	String get encounterSettingsHint => 'd6 = Lingering 10+ min in unsafe area\nd10 = Entering area first time\n@+ = Better Encounters, @- = Worse';

	/// en: 'd6 Linger'
	String get linger => 'd6 Linger';

	/// en: 'd10 Entry'
	String get entry => 'd10 Entry';

	/// en: 'Encounter Type'
	String get encounterType => 'Encounter Type';

	/// en: 'What do you find? ({dice})'
	String encounterTypeHint({required Object dice}) => 'What do you find? (${dice})';

	/// en: 'Full Encounter'
	String get fullEncounter => 'Full Encounter';

	/// en: 'Type + Monster/Trap/Feature if applicable'
	String get fullEncounterHint => 'Type + Monster/Trap/Feature if applicable';

	/// en: 'Encounter Details'
	String get detailsSection => 'Encounter Details';

	/// en: 'Monster (2d10)'
	String get monster => 'Monster (2d10)';

	/// en: 'Descriptor + Ability'
	String get monsterHint => 'Descriptor + Ability';

	/// en: 'Trap (2d10)'
	String get trap => 'Trap (2d10)';

	/// en: 'Action + Subject'
	String get trapHint => 'Action + Subject';

	/// en: 'Trap Procedure (Searching)'
	String get trapSearching => 'Trap Procedure (Searching)';

	/// en: 'Trap + DC (10 min, @+): Pass=Avoid, Fail=Locate'
	String get trapSearchingHint => 'Trap + DC (10 min, @+): Pass=Avoid, Fail=Locate';

	/// en: 'Trap Procedure (Passive)'
	String get trapPassive => 'Trap Procedure (Passive)';

	/// en: 'Trap + DC (Passive): Pass=Locate, Fail=Trigger'
	String get trapPassiveHint => 'Trap + DC (Passive): Pass=Locate, Fail=Trigger';

	/// en: 'Feature (1d10)'
	String get feature => 'Feature (1d10)';

	/// The first rows of the features table.
	///
	/// en: 'Library, Mural, Mushrooms, Prison...'
	String get featureHint => 'Library, Mural, Mushrooms, Prison...';

	/// en: 'Trap Procedure'
	String get trapProcedure => 'Trap Procedure';

	/// en: '1. BEFORE encounter: decide to search (10 min) or not 2. If searching: Active Perception @+ vs DC • Pass = AVOID (completely bypass) • Fail = LOCATE (must disarm/bypass) 3. If NOT searching: Passive Perception vs DC • Pass = LOCATE (must disarm/bypass) • Fail = TRIGGER (suffer consequences) Note: Lingering >10 min in non-Safety room = roll another encounter (d6). Only 1 action per room is "free".'
	String get trapProcedureSteps => '1. BEFORE encounter: decide to search (10 min) or not\n2. If searching: Active Perception @+ vs DC\n   • Pass = AVOID (completely bypass)\n   • Fail = LOCATE (must disarm/bypass)\n3. If NOT searching: Passive Perception vs DC\n   • Pass = LOCATE (must disarm/bypass)\n   • Fail = TRIGGER (suffer consequences)\n\nNote: Lingering >10 min in non-Safety room = roll\nanother encounter (d6). Only 1 action per room is "free".';

	/// en: 'Encounter Reference'
	String get encounterReference => 'Encounter Reference';

	/// The encounter table in two columns, shown in a monospace font. Keep the columns aligned with spaces; abbreviate long names.
	///
	/// en: '1: Monster 6: Known 2: Nat Hazard 7: Trap 3: Challenge 8: Feature 4: Immersion 9: Key 5: Safety 0: Treasure'
	String get encounterReferenceTable => '1: Monster    6: Known\n2: Nat Hazard 7: Trap\n3: Challenge  8: Feature\n4: Immersion  9: Key\n5: Safety     0: Treasure';
}

// Path: expectationCheck.outcomes
class Translations$expectationCheck$outcomes$en {
	Translations$expectationCheck$outcomes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Expectation Check results (2dF), shown as the main result chip.
	late final Translations$expectationCheck$outcomes$labels$en labels = Translations$expectationCheck$outcomes$labels$en.internal(_root);

	late final Translations$expectationCheck$outcomes$descriptions$en descriptions = Translations$expectationCheck$outcomes$descriptions$en.internal(_root);

	/// Same results read as NPC behavior.
	late final Translations$expectationCheck$outcomes$npcBehavior$en npcBehavior = Translations$expectationCheck$outcomes$npcBehavior$en.internal(_root);

	late final Translations$expectationCheck$outcomes$guidance$en guidance = Translations$expectationCheck$outcomes$guidance$en.internal(_root);

	/// Questions shown under a Modified Idea result as a bulleted list.
	List<String> get modifiedIdeaPrompts => [
		'What new element does this add to the situation?',
		'How does this change what you expected to happen?',
	];
}

// Path: expectationCheck.results
class Translations$expectationCheck$results$en {
	Translations$expectationCheck$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expectation Check'
	String get title => 'Expectation Check';

	/// Summary of a Modified Idea result. {meaning} is the auto-rolled Modifier + Idea pair, e.g. "Ancient Weapon".
	///
	/// en: '{outcome}: {meaning}'
	String withMeaning({required Object outcome, required Object meaning}) => '${outcome}: ${meaning}';
}

// Path: expectationCheck.display
class Translations$expectationCheck$display$en {
	Translations$expectationCheck$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expectation twisted in your favor'
	String get twistedForYou => 'Expectation twisted in your favor';

	/// en: 'Expectation twisted against you'
	String get twistedAgainstYou => 'Expectation twisted against you';

	/// en: 'Use this to twist your expectation:'
	String get twistHeader => 'Use this to twist your expectation:';

	/// en: 'Modifier'
	String get modifier => 'Modifier';

	/// en: 'Idea'
	String get idea => 'Idea';

	/// en: 'Ask yourself:'
	String get askYourself => 'Ask yourself:';
}

// Path: expectationCheck.dialog
class Translations$expectationCheck$dialog$en {
	Translations$expectationCheck$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expectation Check'
	String get title => 'Expectation Check';

	/// en: 'Instead of asking "Is X true?", you assume X is true and test whether your expectation holds.'
	String get intro => 'Instead of asking "Is X true?", you assume X is true and test whether your expectation holds.';

	/// en: 'Story Events'
	String get storyEvents => 'Story Events';

	/// en: '"The tavern is busy..."'
	String get storyEventsExample => '"The tavern is busy..."';

	/// en: 'NPC Behavior'
	String get npcBehavior => 'NPC Behavior';

	/// en: '"Guard will let me pass..."'
	String get npcBehaviorExample => '"Guard will let me pass..."';

	/// Keep the dice notation 2dF.
	///
	/// en: '2dF Outcomes'
	String get outcomes => '2dF Outcomes';

	/// Short result names in a tight two-column grid. An asterisk marks chips with a help tooltip, an exclamation mark an intensified result.
	late final Translations$expectationCheck$dialog$chips$en chips = Translations$expectationCheck$dialog$chips$en.internal(_root);

	late final Translations$expectationCheck$dialog$tooltips$en tooltips = Translations$expectationCheck$dialog$tooltips$en.internal(_root);

	/// en: 'Roll 2dF'
	String get roll => 'Roll 2dF';

	/// en: 'Test your expectation'
	String get rollHint => 'Test your expectation';

	/// en: 'Tip: Think of your most-likely AND next-most-likely outcomes before rolling!'
	String get tip => 'Tip: Think of your most-likely AND next-most-likely outcomes before rolling!';
}

// Path: fateCheck.likelihoods
class Translations$fateCheck$likelihoods$en {
	Translations$fateCheck$likelihoods$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unlikely'
	String get unlikely => 'Unlikely';

	/// en: 'Even Odds'
	String get evenOdds => 'Even Odds';

	/// en: 'Likely'
	String get likely => 'Likely';
}

// Path: fateCheck.outcomes
class Translations$fateCheck$outcomes$en {
	Translations$fateCheck$outcomes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Fate Check answers, shown as the main result chip. The trailing dots invite the player to finish the sentence.
	late final Translations$fateCheck$outcomes$labels$en labels = Translations$fateCheck$outcomes$labels$en.internal(_root);

	/// One-line explanation of each answer. Capitalized words are emphasis.
	late final Translations$fateCheck$outcomes$descriptions$en descriptions = Translations$fateCheck$outcomes$descriptions$en.internal(_root);

	/// Shown under answers the player has to interpret.
	late final Translations$fateCheck$outcomes$guidance$en guidance = Translations$fateCheck$outcomes$guidance$en.internal(_root);

	/// Example interpretations, all for the question "Is the tavern busy?". Shown as a bulleted list.
	late final Translations$fateCheck$outcomes$examples$en examples = Translations$fateCheck$outcomes$examples$en.internal(_root);
}

// Path: fateCheck.triggers
class Translations$fateCheck$triggers$en {
	Translations$fateCheck$triggers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Special results of double blanks on the Fate dice. Shown as a badge.
	late final Translations$fateCheck$triggers$labels$en labels = Translations$fateCheck$triggers$labels$en.internal(_root);

	late final Translations$fateCheck$triggers$descriptions$en descriptions = Translations$fateCheck$triggers$descriptions$en.internal(_root);

	/// en: 'What did you assume to be true in your question? That assumption is wrong - discover why.'
	String get invalidAssumptionGuidance => 'What did you assume to be true in your question? That assumption is wrong - discover why.';

	/// Question → what turned out to be true. Shown as a bulleted list.
	List<String> get invalidAssumptionExamples => [
		'"Is the tavern busy?" → The tavern is closed',
		'"Is the mushroom poisonous?" → It\'s not a mushroom at all',
	];
}

// Path: fateCheck.results
class Translations$fateCheck$results$en {
	Translations$fateCheck$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Result title. {likelihood} is one of likelihoods.
	///
	/// en: 'Fate Check ({likelihood})'
	String title({required Object likelihood}) => 'Fate Check (${likelihood})';

	/// Joins parts of a result summary: answer, special trigger, random event. E.g. "Yes, but... + Random Event! + Advance Time: Ancient Weapon".
	///
	/// en: '{first} + {second}'
	String join({required Object first, required Object second}) => '${first} + ${second}';
}

// Path: fateCheck.display
class Translations$fateCheck$display$en {
	Translations$fateCheck$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What helps your character?'
	String get helpsCharacter => 'What helps your character?';

	/// en: 'What hurts your character?'
	String get hurtsCharacter => 'What hurts your character?';

	/// en: 'Examples:'
	String get examples => 'Examples:';

	/// en: 'What assumption was wrong?'
	String get wrongAssumption => 'What assumption was wrong?';

	/// {intensity} is one of intensities, {value} is the d6 roll.
	///
	/// en: 'Why? Intensity: {intensity} ({value})'
	String why({required Object intensity, required Object value}) => 'Why? Intensity: ${intensity} (${value})';

	/// Labels at both ends of the 1-6 intensity bar.
	///
	/// en: 'Minor'
	String get scaleMin => 'Minor';

	/// en: 'Major'
	String get scaleMax => 'Major';

	/// {intensity} is one of intensities.
	///
	/// en: 'Intensity: {intensity}'
	String intensity({required Object intensity}) => 'Intensity: ${intensity}';

	/// {focus} is the Random Event focus, e.g. "Advance Time".
	///
	/// en: 'Focus: {focus}'
	String focus({required Object focus}) => 'Focus: ${focus}';

	/// Random Event modifier and idea words, e.g. "Ancient Weapon".
	///
	/// en: '{modifier} {idea}'
	String event({required Object modifier, required Object idea}) => '${modifier} ${idea}';
}

// Path: fateCheck.fateRoll
class Translations$fateCheck$fateRoll$en {
	Translations$fateCheck$fateRoll$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Positive (+{total})'
	String positive({required Object total}) => 'Positive (+${total})';

	/// {total} already carries its minus sign.
	///
	/// en: 'Negative ({total})'
	String negative({required Object total}) => 'Negative (${total})';

	/// en: 'Neutral (0)'
	String get neutral => 'Neutral (0)';
}

// Path: fateCheck.dialog
class Translations$fateCheck$dialog$en {
	Translations$fateCheck$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fate Check'
	String get title => 'Fate Check';

	/// en: 'Ask a Yes/No question about the world. The dice will answer with intensity and nuance.'
	String get intro => 'Ask a Yes/No question about the world. The dice will answer with intensity and nuance.';

	/// en: 'How likely is it?'
	String get howLikely => 'How likely is it?';

	/// en: 'If either die is −, result is No-like'
	String get unlikelyHint => 'If either die is −, result is No-like';

	/// en: 'Standard 50/50 interpretation'
	String get evenOddsHint => 'Standard 50/50 interpretation';

	/// en: 'If either die is +, result is Yes-like'
	String get likelyHint => 'If either die is +, result is Yes-like';

	/// en: 'Quick Reference'
	String get quickReference => 'Quick Reference';

	/// Short answer names in the dice reference table. An asterisk marks rows with a help tooltip.
	late final Translations$fateCheck$dialog$reference$en reference = Translations$fateCheck$dialog$reference$en.internal(_root);

	late final Translations$fateCheck$dialog$tooltips$en tooltips = Translations$fateCheck$dialog$tooltips$en.internal(_root);

	/// Keep the dice notation 2dF and 1d6.
	///
	/// en: '2dF (Primary + Secondary) + 1d6 Intensity'
	String get diceInfo => '2dF (Primary + Secondary) + 1d6 Intensity';
}

// Path: home.clearHistory
class Translations$home$clearHistory$en {
	Translations$home$clearHistory$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Clear History?'
	String get title => 'Clear History?';

	/// en: 'This will remove all roll history for this session.'
	String get message => 'This will remove all roll history for this session.';
}

// Path: home.newSession
class Translations$home$newSession$en {
	Translations$home$newSession$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New Session'
	String get title => 'New Session';

	/// en: 'Session Name'
	String get nameLabel => 'Session Name';

	/// en: 'e.g., Dungeon Crawl'
	String get nameHint => 'e.g., Dungeon Crawl';

	/// en: 'Notes (optional)'
	String get notesLabel => 'Notes (optional)';

	/// en: 'e.g., Level 3 fighter'
	String get notesHint => 'e.g., Level 3 fighter';
}

// Path: home.snackbar
class Translations$home$snackbar$en {
	Translations$home$snackbar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Created session: {name}'
	String sessionCreated({required Object name}) => 'Created session: ${name}';

	/// en: 'Deleted session: {name}'
	String sessionDeleted({required Object name}) => 'Deleted session: ${name}';

	/// en: 'Imported session: {name}'
	String sessionImported({required Object name}) => 'Imported session: ${name}';

	/// en: 'Session copied to clipboard! Paste it somewhere safe to back up.'
	String get sessionCopied => 'Session copied to clipboard! Paste it somewhere safe to back up.';

	/// en: 'Session could not be copied'
	String get sessionCopyFailed => 'Session could not be copied';

	/// en: 'No valid session data found in clipboard'
	String get noSessionInClipboard => 'No valid session data found in clipboard';

	/// en: 'All sessions copied to the clipboard'
	String get allSessionsCopied => 'All sessions copied to the clipboard';

	/// en: 'Sessions could not be copied'
	String get sessionsCopyFailed => 'Sessions could not be copied';

	/// en: 'No valid Juice Roll backup found in the clipboard'
	String get noBackupInClipboard => 'No valid Juice Roll backup found in the clipboard';

	/// en: '(one) {Imported {n} session} (other) {Imported {n} sessions}'
	String sessionsImported({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Imported ${n} session',
		other: 'Imported ${n} sessions',
	);
}

// Path: home.buttons
class Translations$home$buttons$en {
	Translations$home$buttons$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Oracle buttons on the home grid. Short labels under an icon on small square buttons, keep them short.
	///
	/// en: 'Details'
	String get details => 'Details';

	/// en: 'Immerse'
	String get immerse => 'Immerse';

	/// Opens the Fate Check: a yes/no oracle question
	///
	/// en: 'Fate'
	String get fate => 'Fate';

	/// Opens the Next Scene check
	///
	/// en: 'Scene'
	String get scene => 'Scene';

	/// Opens the Expectation Check
	///
	/// en: 'Expect'
	String get expect => 'Expect';

	/// Rolls the Scale table: makes something bigger or smaller
	///
	/// en: 'Scale'
	String get scale => 'Scale';

	/// Rolls an Interrupt plot point
	///
	/// en: 'Interrupt'
	String get interrupt => 'Interrupt';

	/// Rolls Discover Meaning: random word prompts
	///
	/// en: 'Meaning'
	String get meaning => 'Meaning';

	/// Opens the name generator
	///
	/// en: 'Name'
	String get name => 'Name';

	/// Opens the random tables
	///
	/// en: 'Random'
	String get random => 'Random';

	/// en: 'Quest'
	String get quest => 'Quest';

	/// en: 'Challenge'
	String get challenge => 'Challenge';

	/// Opens Pay the Price: consequences of a failed roll
	///
	/// en: 'Price'
	String get price => 'Price';

	/// en: 'Wilderness'
	String get wilderness => 'Wilderness';

	/// en: 'Monster'
	String get monster => 'Monster';

	/// Non-player character
	///
	/// en: 'NPC'
	String get npc => 'NPC';

	/// Opens the NPC dialog generator, a conversation, not a popup window
	///
	/// en: 'Dialog'
	String get dialog => 'Dialog';

	/// en: 'Settlement'
	String get settlement => 'Settlement';

	/// en: 'Treasure'
	String get treasure => 'Treasure';

	/// en: 'Dungeon'
	String get dungeon => 'Dungeon';

	/// en: 'Location'
	String get location => 'Location';

	/// Opens the extended NPC conversation tables
	///
	/// en: 'NPC Talk'
	String get npcTalk => 'NPC Talk';

	/// Opens the abstract icons table: random images as prompts
	///
	/// en: 'Abstract'
	String get abstract => 'Abstract';

	/// en: 'Dice'
	String get dice => 'Dice';
}

// Path: home.history
class Translations$home$history$en {
	Translations$home$history$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll History'
	String get title => 'Roll History';

	/// Screen reader label for the clear history button
	///
	/// en: 'Clear roll history'
	String get clearButton => 'Clear roll history';

	/// en: 'Clear History'
	String get clearTooltip => 'Clear History';

	/// en: 'No rolls yet'
	String get empty => 'No rolls yet';

	/// en: 'Tap an oracle button to begin'
	String get emptyHint => 'Tap an oracle button to begin';

	/// Shown at the bottom of the history list while older rolls load. n is the number of rolls not shown yet.
	///
	/// en: '(one) {Loading more... ({n} remaining)} (other) {Loading more... ({n} remaining)}'
	String loadingMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Loading more... (${n} remaining)',
		other: 'Loading more... (${n} remaining)',
	);

	late final Translations$home$history$details$en details = Translations$home$history$details$en.internal(_root);
}

// Path: icons.results
class Translations$icons$results$en {
	Translations$icons$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Abstract Icons'
	String get title => 'Abstract Icons';
}

// Path: icons.display
class Translations$icons$display$en {
	Translations$icons$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Row and column of the icon in the icon grid.
	///
	/// en: 'Grid: ({row}, {column})'
	String grid({required Object row, required Object column}) => 'Grid: (${row}, ${column})';
}

// Path: icons.dialog
class Translations$icons$dialog$en {
	Translations$icons$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Abstract Icons'
	String get title => 'Abstract Icons';

	/// en: 'Visual Inspiration • Symbol Interpretation'
	String get tagline => 'Visual Inspiration • Symbol Interpretation';

	/// en: 'Roll 1d10 + 1d6 to pick an icon. These abstract images can be used for inspiration instead of words. Inspired by Rory's Story Cubes.'
	String get intro => 'Roll 1d10 + 1d6 to pick an icon. These abstract images can be used for inspiration instead of words. Inspired by Rory\'s Story Cubes.';

	/// en: 'Icon Grid'
	String get iconGrid => 'Icon Grid';

	/// en: '10 × 6 = 60 icons'
	String get gridSize => '10 × 6 = 60 icons';

	/// en: '1d10 → Row'
	String get rowDie => '1d10 → Row';

	/// en: '1d6 → Col'
	String get columnDie => '1d6 → Col';

	/// en: 'Uses'
	String get uses => 'Uses';

	/// en: 'Alternative to word-based meaning tables'
	String get useMeaning => 'Alternative to word-based meaning tables';

	/// en: 'Visual inspiration for scenes or encounters'
	String get useInspiration => 'Visual inspiration for scenes or encounters';

	/// en: 'Interpret the symbol in your current context'
	String get useInterpret => 'Interpret the symbol in your current context';

	/// en: 'Use multiple icons for complex situations'
	String get useMultiple => 'Use multiple icons for complex situations';

	/// en: 'Roll 1d10 + 1d6'
	String get roll => 'Roll 1d10 + 1d6';

	/// en: 'Rows: 1-9, 0 • Columns: 1-6'
	String get gridReference => 'Rows: 1-9, 0  •  Columns: 1-6';
}

// Path: immersion.senses
class Translations$immersion$senses$en {
	Translations$immersion$senses$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'See'
	String get see => 'See';

	/// en: 'Hear'
	String get hear => 'Hear';

	/// en: 'Smell'
	String get smell => 'Smell';

	/// en: 'Feel'
	String get feel => 'Feel';
}

// Path: immersion.details
class Translations$immersion$details$en {
	Translations$immersion$details$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get see => [
		'Broken',
		'Colorful',
		'Discarded',
		'Edible',
		'Liquid',
		'Natural',
		'Odd',
		'Round',
		'Shiny',
		'Written',
	];
	List<String> get hear => [
		'Dripping',
		'Fire',
		'Footsteps',
		'Growling',
		'Laughter',
		'Music',
		'Scratching',
		'Silence',
		'Talking',
		'Wind',
	];
	List<String> get smell => [
		'Alcohol',
		'Blood',
		'Smoke',
		'Cooking',
		'Decay',
		'Dust',
		'Flowers',
		'Leather',
		'Oil',
		'Soil',
	];
	List<String> get feel => [
		'Cold',
		'Damp',
		'Flexible',
		'Furry',
		'Rough',
		'Sharp',
		'Slippery',
		'Smooth',
		'Sticky',
		'Warm',
	];
}

// Path: immersion.results
class Translations$immersion$results$en {
	Translations$immersion$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sensory Detail'
	String get sensoryTitle => 'Sensory Detail';

	/// en: 'Emotional Atmosphere'
	String get emotionalTitle => 'Emotional Atmosphere';

	/// en: 'Full Immersion'
	String get fullTitle => 'Full Immersion';

	/// Sensory detail result, e.g. "You Hear something Dripping Behind". Values come from the tables as written.
	///
	/// en: 'You {sense} something {detail} {where}'
	String sensory({required Object sense, required Object detail, required Object where}) => 'You ${sense} something ${detail} ${where}';

	/// Emotional atmosphere result, e.g. "It causes Fear because it is getting closer".
	///
	/// en: 'It causes {emotion} because {cause}'
	String emotional({required Object emotion, required Object cause}) => 'It causes ${emotion} because ${cause}';

	/// Full immersion result. sense, detail, where and emotion are inserted in lower case.
	///
	/// en: 'You {sense} something {detail} {where}, and it causes {emotion} because {cause}'
	String full({required Object sense, required Object detail, required Object where, required Object emotion, required Object cause}) => 'You ${sense} something ${detail} ${where}, and it causes ${emotion} because ${cause}';
}

// Path: immersion.display
class Translations$immersion$display$en {
	Translations$immersion$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Same sentence as results.sensory, with the values highlighted. Values are inserted in lower case.
	///
	/// en: 'You {sense} something {detail} {where}'
	TextSpan sensory({required InlineSpan sense, required InlineSpan detail, required InlineSpan where}) => TextSpan(children: [
		const TextSpan(text: 'You '),
		sense,
		const TextSpan(text: ' something '),
		detail,
		const TextSpan(text: ' '),
		where,
	]);

	/// First line of the emotion card. The emotion is inserted in lower case.
	///
	/// en: 'It causes {emotion}'
	TextSpan causes({required InlineSpan emotion}) => TextSpan(children: [
		const TextSpan(text: 'It causes '),
		emotion,
	]);

	/// Second line of the emotion card, continues "It causes fear".
	///
	/// en: 'because {cause}'
	TextSpan because({required InlineSpan cause}) => TextSpan(children: [
		const TextSpan(text: 'because '),
		cause,
	]);

	/// The opposite emotion of the rolled one, shown next to it.
	///
	/// en: '(vs {emotion})'
	String versus({required Object emotion}) => '(vs ${emotion})';

	/// en: 'Positive'
	String get positive => 'Positive';

	/// en: 'Negative'
	String get negative => 'Negative';

	/// Skew badges: emotions skewed positive/negative, location skewed closer/further.
	///
	/// en: 'Closer'
	String get closer => 'Closer';

	/// en: 'Further'
	String get further => 'Further';
}

// Path: immersion.dialog
class Translations$immersion$dialog$en {
	Translations$immersion$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Immersion'
	String get title => 'Immersion';

	/// en: 'Be your character'
	String get subtitle => 'Be your character';

	/// en: 'See what they see, feel what they feel. Perfect when you're "stuck" — provides hints about the environment.'
	String get intro => 'See what they see, feel what they feel. Perfect when you\'re "stuck" — provides hints about the environment.';

	/// en: 'Full Immersion'
	String get fullTitle => 'Full Immersion';

	/// Uppercase badge. Keep it short.
	///
	/// en: 'COMPLETE'
	String get complete => 'COMPLETE';

	/// Output template shown to the player. Words in brackets are the rolled parts.
	///
	/// en: '"You [sense] something [detail] [where], and it causes [emotion] because [cause]"'
	String get fullQuote => '"You [sense] something [detail] [where], and it causes [emotion] because [cause]"';

	/// en: '5d10 + 1dF → Complete sensory experience'
	String get fullHint => '5d10 + 1dF → Complete sensory experience';

	/// en: 'Sensory Detail'
	String get sensoryTitle => 'Sensory Detail';

	/// en: 'Sense'
	String get sense => 'Sense';

	/// en: 'See (1-3), Hear (4-6), Smell (7-8), Feel (9-0)'
	String get senseValues => 'See (1-3), Hear (4-6), Smell (7-8), Feel (9-0)';

	/// en: 'Detail'
	String get detail => 'Detail';

	/// en: 'Based on sense (Broken, Colorful, Shiny...)'
	String get detailValues => 'Based on sense (Broken, Colorful, Shiny...)';

	/// en: 'Where'
	String get where => 'Where';

	/// en: 'Above, Behind, In The Distance, Next To You...'
	String get whereValues => 'Above, Behind, In The Distance, Next To You...';

	/// Label before the list of values a die can give. Keep the trailing space.
	///
	/// en: '{label} → '
	String diceReference({required Object label}) => '${label} → ';

	/// en: '3d10 → "You [sense] something [detail] [where]"'
	String get sensoryHint => '3d10 → "You [sense] something [detail] [where]"';

	/// en: 'Closer'
	String get closer => 'Closer';

	/// en: 'Near you'
	String get nearYou => 'Near you';

	/// en: 'Further'
	String get further => 'Further';

	/// en: 'Far away'
	String get farAway => 'Far away';

	/// en: 'Distant Senses Only'
	String get distantSenses => 'Distant Senses Only';

	/// en: 'd6 → See or Hear only (exploration/scouting)'
	String get distantSensesHint => 'd6 → See or Hear only (exploration/scouting)';

	/// en: 'Emotional Atmosphere'
	String get emotionalTitle => 'Emotional Atmosphere';

	/// How the Fate die picks the emotion. − and + are die faces.
	///
	/// en: 'polarity: (−/blank) negative, (+) positive'
	String get polarity => 'polarity: (−/blank) negative, (+) positive';

	/// en: 'Emotions paired as opposites: Despair↔Hope, Fear↔Courage, Anger↔Calm...'
	String get opposites => 'Emotions paired as opposites: Despair↔Hope, Fear↔Courage, Anger↔Calm...';

	/// en: 'Basic 6: Joy, Sadness, Fear, Anger, Disgust, Surprise'
	String get basicSix => 'Basic 6: Joy, Sadness, Fear, Anger, Disgust, Surprise';

	/// en: '2d10 + 1dF → "It causes [emotion] because [cause]"'
	String get emotionalHint => '2d10 + 1dF → "It causes [emotion] because [cause]"';

	/// en: 'Positive'
	String get positive => 'Positive';

	/// en: 'Hopeful'
	String get hopeful => 'Hopeful';

	/// en: 'Negative'
	String get negative => 'Negative';

	/// en: 'Darker'
	String get darker => 'Darker';

	/// en: 'Basic Emotions Only'
	String get basicEmotions => 'Basic Emotions Only';

	/// en: 'd6 → Joy, Sadness, Fear, Anger, Disgust, Surprise'
	String get basicEmotionsHint => 'd6 → Joy, Sadness, Fear, Anger, Disgust, Surprise';

	/// en: '"You see something discarded behind you, and it causes joy because you were warned about it"'
	String get example => '"You see something discarded behind you, and it causes joy because you were warned about it"';
}

// Path: ironsworn.outcomes
class Translations$ironsworn$outcomes$en {
	Translations$ironsworn$outcomes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Strong Hit'
	String get strongHit => 'Strong Hit';

	/// en: 'Weak Hit'
	String get weakHit => 'Weak Hit';

	/// en: 'Miss'
	String get miss => 'Miss';
}

// Path: ironsworn.outcomeDescriptions
class Translations$ironsworn$outcomeDescriptions$en {
	Translations$ironsworn$outcomeDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your action score beats both challenge dice. You succeed!'
	String get strongHit => 'Your action score beats both challenge dice. You succeed!';

	/// en: 'Your action score beats one challenge die. Success with a cost or complication.'
	String get weakHit => 'Your action score beats one challenge die. Success with a cost or complication.';

	/// en: 'Your action score beats neither die. You fail or face a serious setback.'
	String get miss => 'Your action score beats neither die. You fail or face a serious setback.';
}

// Path: ironsworn.odds
class Translations$ironsworn$odds$en {
	Translations$ironsworn$odds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Almost Certain'
	String get almostCertain => 'Almost Certain';

	/// en: 'Likely'
	String get likely => 'Likely';

	/// en: '50/50'
	String get fiftyFifty => '50/50';

	/// en: 'Unlikely'
	String get unlikely => 'Unlikely';

	/// en: 'Small Chance'
	String get smallChance => 'Small Chance';
}

// Path: ironsworn.oddsShort
class Translations$ironsworn$oddsShort$en {
	Translations$ironsworn$oddsShort$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'AC'
	String get almostCertain => 'AC';

	/// en: 'L'
	String get likely => 'L';

	/// en: '50/50'
	String get fiftyFifty => '50/50';

	/// en: 'UL'
	String get unlikely => 'UL';

	/// en: 'SC'
	String get smallChance => 'SC';
}

// Path: ironsworn.results
class Translations$ironsworn$results$en {
	Translations$ironsworn$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Action Roll'
	String get actionTitle => 'Action Roll';

	/// {bonus} is stat plus adds as a signed number like +3.
	///
	/// en: 'Action Roll {bonus}'
	String actionTitleWithBonus({required Object bonus}) => 'Action Roll ${bonus}';

	/// en: 'Progress Roll'
	String get progressTitle => 'Progress Roll';

	/// en: 'Oracle Roll'
	String get oracleTitle => 'Oracle Roll';

	/// {table} is the name of the oracle table that was rolled.
	///
	/// en: 'Oracle: {table}'
	String oracleTableTitle({required Object table}) => 'Oracle: ${table}';

	/// {odds} is one of the odds above, like Likely.
	///
	/// en: 'Ask the Oracle ({odds})'
	String yesNoTitle({required Object odds}) => 'Ask the Oracle (${odds})';

	/// en: 'Cursed Oracle Roll'
	String get cursedTitle => 'Cursed Oracle Roll';

	/// en: 'Cursed Oracle: {table}'
	String cursedTableTitle({required Object table}) => 'Cursed Oracle: ${table}';

	/// en: 'Action Roll (Momentum Burn)'
	String get momentumBurnTitle => 'Action Roll (Momentum Burn)';

	/// An outcome when both challenge dice show the same number. {outcome} is the outcome text, like Strong Hit.
	///
	/// en: '{outcome} with a Match!'
	String withMatch({required Object outcome}) => '${outcome} with a Match!';

	/// A d100 oracle roll with doubles, like 44. {roll} is the number.
	///
	/// en: '{roll} (Match - Twist!)'
	String oracleMatch({required Object roll}) => '${roll} (Match - Twist!)';

	/// Answer of Ask the Oracle. Extreme answers come from doubles on d100.
	late final Translations$ironsworn$results$answers$en answers = Translations$ironsworn$results$answers$en.internal(_root);

	/// Sundered Isles cursed oracle. {roll} is the d100 roll. Match: the roll has doubles. CURSED: the cursed d10 shows 10.
	///
	/// en: '{roll} + Match'
	String cursedMatch({required Object roll}) => '${roll} + Match';

	/// en: '{roll} + CURSED!'
	String cursedTriggered({required Object roll}) => '${roll} + CURSED!';

	/// en: '{roll} + Match + CURSED!'
	String cursedMatchTriggered({required Object roll}) => '${roll} + Match + CURSED!';

	/// Burning momentum improved the outcome. Both are outcomes, like Weak Hit → Strong Hit.
	///
	/// en: '{original} → {burned} (Momentum Burned!)'
	String burnUpgraded({required Object original, required Object burned}) => '${original} → ${burned} (Momentum Burned!)';

	/// Burning momentum didn't improve the outcome. {momentum} is a number.
	///
	/// en: '{outcome} (Momentum: {momentum})'
	String burnKept({required Object outcome, required Object momentum}) => '${outcome} (Momentum: ${momentum})';
}

// Path: ironsworn.display
class Translations$ironsworn$display$en {
	Translations$ironsworn$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Between the player's score and the challenge dice, like 7 vs 3 9.
	///
	/// en: 'vs'
	String get versus => 'vs';

	/// Label above the progress score.
	///
	/// en: 'Progress'
	String get progress => 'Progress';

	/// Big answer badge of Ask the Oracle.
	///
	/// en: 'YES'
	String get yes => 'YES';

	/// en: 'NO'
	String get no => 'NO';

	/// en: 'Extreme Result!'
	String get extremeResult => 'Extreme Result!';

	/// Label before the cursed die value. Keep d10.
	///
	/// en: 'Cursed d10:'
	String get cursedDie => 'Cursed d10:';

	/// en: 'CURSE TRIGGERED!'
	String get curseTriggered => 'CURSE TRIGGERED!';

	/// en: 'Draw from curse deck or consult curse table'
	String get curseHint => 'Draw from curse deck or consult curse table';

	/// Badge: burning momentum improved the outcome.
	///
	/// en: 'Burned!'
	String get burned => 'Burned!';

	/// Badge: both challenge dice show the same number.
	///
	/// en: 'Match!'
	String get match => 'Match!';
}

// Path: ironsworn.dialog
class Translations$ironsworn$dialog$en {
	Translations$ironsworn$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Ironsworn roll type chips. Keep them short: they share one row.
	late final Translations$ironsworn$dialog$rollKinds$en rollKinds = Translations$ironsworn$dialog$rollKinds$en.internal(_root);

	/// Tooltips of the roll type chips. Keep the dice notation.
	late final Translations$ironsworn$dialog$rollKindHints$en rollKindHints = Translations$ironsworn$dialog$rollKindHints$en.internal(_root);

	/// en: 'Stat'
	String get stat => 'Stat';

	/// Ironsworn term: bonuses added to the action roll.
	///
	/// en: 'Adds'
	String get adds => 'Adds';

	/// en: 'Roll 1d6 + Stat + Adds vs 2d10 challenge dice. • Strong Hit: Beat both dice • Weak Hit: Beat one die • Miss: Beat neither • Match: Both challenge dice show same value'
	String get actionInfo => 'Roll 1d6 + Stat + Adds vs 2d10 challenge dice.\n• Strong Hit: Beat both dice\n• Weak Hit: Beat one die\n• Miss: Beat neither\n• Match: Both challenge dice show same value';

	/// en: 'Momentum Burn'
	String get momentumBurn => 'Momentum Burn';

	/// en: 'Decrease momentum'
	String get decreaseMomentum => 'Decrease momentum';

	/// en: 'Increase momentum'
	String get increaseMomentum => 'Increase momentum';

	/// en: 'Burn momentum to replace action score with momentum value.'
	String get momentumHint => 'Burn momentum to replace action score with momentum value.';

	/// en: 'Progress Score'
	String get progressScore => 'Progress Score';

	/// Fulfill Your Vow and Reach a Milestone are Ironsworn move names.
	///
	/// en: 'Compare your progress score (0-10) vs 2d10 challenge dice. Used for Fulfill Your Vow, Reach a Milestone, etc. • Strong Hit: Beat both dice • Weak Hit: Beat one die • Miss: Beat neither'
	String get progressInfo => 'Compare your progress score (0-10) vs 2d10 challenge dice.\nUsed for Fulfill Your Vow, Reach a Milestone, etc.\n• Strong Hit: Beat both dice\n• Weak Hit: Beat one die\n• Miss: Beat neither';

	/// Tooltips of the d6, d20 and d100 oracle die chips.
	late final Translations$ironsworn$dialog$oracleDice$en oracleDice = Translations$ironsworn$dialog$oracleDice$en.internal(_root);

	/// en: 'Roll for Ironsworn/Starforged oracle tables. • d6: Simple result tables (1-6) • d20: Character/creature oracles • d100: Standard percentile oracles'
	String get oracleInfo => 'Roll for Ironsworn/Starforged oracle tables.\n• d6: Simple result tables (1-6)\n• d20: Character/creature oracles\n• d100: Standard percentile oracles';

	/// en: 'Select Odds'
	String get selectOdds => 'Select Odds';

	/// Badge next to each odds option. {threshold} is the lowest d100 roll that answers Yes.
	///
	/// en: 'Yes on {threshold}+'
	String yesOnThreshold({required Object threshold}) => 'Yes on ${threshold}+';

	/// en: 'Ask the Oracle a yes/no question. Roll d100 and compare against the threshold based on odds.'
	String get yesNoInfo => 'Ask the Oracle a yes/no question.\nRoll d100 and compare against the threshold based on odds.';

	/// Name of a Starforged expansion.
	///
	/// en: 'Sundered Isles'
	String get sunderedIsles => 'Sundered Isles';

	/// en: 'Cursed Die adds danger to oracle rolls'
	String get cursedTagline => 'Cursed Die adds danger to oracle rolls';

	/// en: 'Roll d100 for the oracle + d10 cursed die. • 10 on cursed die = Curse triggers! • Draw from your curse deck or consult curse table. Used in Sundered Isles for supernatural peril.'
	String get cursedInfo => 'Roll d100 for the oracle + d10 cursed die.\n• 10 on cursed die = Curse triggers!\n• Draw from your curse deck or consult curse table.\nUsed in Sundered Isles for supernatural peril.';

	/// Roll preview in large monospace text. {dice} is notation like 1d6+3, {progress} and {momentum} are numbers, {odds} is a short odds label. M stands for momentum.
	late final Translations$ironsworn$dialog$preview$en preview = Translations$ironsworn$dialog$preview$en.internal(_root);
}

// Path: location.directions
class Translations$location$directions$en {
	Translations$location$directions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'North'
	String get north => 'North';

	/// en: 'North-East'
	String get northEast => 'North-East';

	/// en: 'East'
	String get east => 'East';

	/// en: 'South-East'
	String get southEast => 'South-East';

	/// en: 'South'
	String get south => 'South';

	/// en: 'South-West'
	String get southWest => 'South-West';

	/// en: 'West'
	String get west => 'West';

	/// en: 'North-West'
	String get northWest => 'North-West';

	/// en: 'Center'
	String get center => 'Center';
}

// Path: location.distances
class Translations$location$distances$en {
	Translations$location$distances$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Center'
	String get center => 'Center';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Far'
	String get far => 'Far';
}

// Path: location.compassLetters
class Translations$location$compassLetters$en {
	Translations$location$compassLetters$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'N'
	String get north => 'N';

	/// en: 'E'
	String get east => 'E';

	/// en: 'S'
	String get south => 'S';

	/// en: 'W'
	String get west => 'W';
}

// Path: location.results
class Translations$location$results$en {
	Translations$location$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Location Grid'
	String get title => 'Location Grid';
}

// Path: location.display
class Translations$location$display$en {
	Translations$location$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Grid [{row},{column}]'
	String grid({required Object row, required Object column}) => 'Grid [${row},${column}]';
}

// Path: location.dialog
class Translations$location$dialog$en {
	Translations$location$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Location Grid'
	String get title => 'Location Grid';

	/// en: 'A 5×5 bullseye grid. Roll 1d100 to get both a direction and a distance.'
	String get intro => 'A 5×5 bullseye grid. Roll 1d100 to get both a direction and a distance.';

	/// en: 'Compass Method'
	String get compassTitle => 'Compass Method';

	/// en: 'Imagine your PC at the center. Roll to get: • Direction (N, S, E, W, NE, NW, SE, SW) • Distance (Close or Far based on ring)'
	String get compassDescription => 'Imagine your PC at the center. Roll to get:\n• Direction (N, S, E, W, NE, NW, SE, SW)\n• Distance (Close or Far based on ring)';

	/// en: 'Next town, hex population, travel days, roads'
	String get compassUseFor => 'Next town, hex population, travel days, roads';

	/// en: 'Zoom Method'
	String get zoomTitle => 'Zoom Method';

	/// en: 'Use iterative zooming: 1. Grid overlays world map → roll to zoom in 2. Grid overlays region → roll again 3. Grid overlays settlement → roll for building 4. Keep zooming until you have your answer'
	String get zoomDescription => 'Use iterative zooming:\n1. Grid overlays world map → roll to zoom in\n2. Grid overlays region → roll again\n3. Grid overlays settlement → roll for building\n4. Keep zooming until you have your answer';

	/// en: 'Remote Events, hidden treasure locations'
	String get zoomUseFor => 'Remote Events, hidden treasure locations';

	/// en: 'Roll 1d100'
	String get roll => 'Roll 1d100';
}

// Path: meaning.results
class Translations$meaning$results$en {
	Translations$meaning$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Discover Meaning'
	String get title => 'Discover Meaning';
}

// Path: monster.difficulties
class Translations$monster$difficulties$en {
	Translations$monster$difficulties$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy (1-4)'
	String get easy => 'Easy (1-4)';

	/// en: 'Medium (5-8)'
	String get medium => 'Medium (5-8)';

	/// en: 'Hard (9-0)'
	String get hard => 'Hard (9-0)';

	/// en: 'Boss (Doubles)'
	String get boss => 'Boss (Doubles)';
}

// Path: monster.results
class Translations$monster$results$en {
	Translations$monster$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monster Encounter'
	String get encounterTitle => 'Monster Encounter';

	/// en: 'Monster Tracks'
	String get tracksTitle => 'Monster Tracks';

	/// Tracks found and the encounter modifier, a number.
	///
	/// en: '{tracks} (modifier: {modifier})'
	String tracks({required Object tracks, required Object modifier}) => '${tracks} (modifier: ${modifier})';

	/// A monster that can make the encounter deadly. Keep the skull.
	///
	/// en: '{monster} 💀'
	String deadly({required Object monster}) => '${monster} 💀';

	/// Doubles were rolled on 2d10. {monster} may already carry the deadly mark.
	///
	/// en: '{monster} (Doubles!)'
	String doubles({required Object monster}) => '${monster} (Doubles!)';

	/// en: '1× {name} (Boss)'
	String boss({required Object name}) => '1× ${name} (Boss)';

	/// How many of a monster appear, e.g. "3× Goblin (½ CR)". {count} is a number.
	///
	/// en: '{count}× {name}'
	String count({required Object count, required Object name}) => '${count}× ${name}';

	/// Joins the boss and count lines in one line of history text.
	///
	/// en: ', '
	String get listSeparator => ', ';

	/// en: 'No monsters'
	String get noMonsters => 'No monsters';

	/// Same as boss, in the multi-line summary under a wilderness encounter.
	///
	/// en: '1 {name} (Boss)'
	String summaryBoss({required Object name}) => '1 ${name} (Boss)';

	/// Same as count, in the multi-line summary under a wilderness encounter.
	///
	/// en: '{count} {name}'
	String summaryCount({required Object count, required Object name}) => '${count} ${name}';

	/// en: 'No monsters appeared'
	String get noMonstersAppeared => 'No monsters appeared';
}

// Path: monster.display
class Translations$monster$display$en {
	Translations$monster$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Uppercase badges on result cards. Keep them short.
	///
	/// en: 'FULL ENCOUNTER'
	String get fullEncounter => 'FULL ENCOUNTER';

	/// en: 'ENCOUNTER'
	String get encounter => 'ENCOUNTER';

	/// en: 'TRACKS'
	String get tracks => 'TRACKS';

	/// Label before the dice that picked the table row. {dice} is a formula like 1d6 or 2d6.
	///
	/// en: 'Row {dice}: '
	String rowDice({required Object dice}) => 'Row ${dice}: ';

	/// Short for difficulty. Label before the 2d10 that picked the difficulty.
	///
	/// en: 'Diff {dice}: '
	String difficultyDice({required Object dice}) => 'Diff ${dice}: ';

	/// Badge: a forest turned row 6 into the blights row.
	///
	/// en: 'FOREST→BLIGHTS'
	String get forestBlights => 'FOREST→BLIGHTS';

	/// en: 'DOUBLES!'
	String get doubles => 'DOUBLES!';

	/// en: 'DEADLY'
	String get deadly => 'DEADLY';

	/// en: 'No monsters appeared (all rolled 0)'
	String get noMonsters => 'No monsters appeared (all rolled 0)';

	/// {modifier} is a signed number like +2 or 0.
	///
	/// en: 'Modifier: {modifier}'
	String modifier({required Object modifier}) => 'Modifier: ${modifier}';
}

// Path: monster.dialog
class Translations$monster$dialog$en {
	Translations$monster$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monster Encounter'
	String get title => 'Monster Encounter';

	/// {formula} is dice notation like +2@0. Keep it as is.
	///
	/// en: 'Environment: {name} ({formula})'
	String environment({required Object name, required Object formula}) => 'Environment: ${name} (${formula})';

	/// en: 'From wilderness: {area}'
	String fromWilderness({required Object area}) => 'From wilderness: ${area}';

	/// en: 'Select Environment'
	String get selectEnvironment => 'Select Environment';

	/// en: '{number}. {name} ({formula})'
	String environmentOption({required Object number, required Object name, required Object formula}) => '${number}. ${name} (${formula})';

	/// en: 'Full Encounter (By Environment)'
	String get fullEncounter => 'Full Encounter (By Environment)';

	/// en: 'Row ({formula}) + Difficulty (2d10) + Counts (1d6-1@)'
	String fullEncounterHint({required Object formula}) => 'Row (${formula}) + Difficulty (2d10) + Counts (1d6-1@)';

	/// en: 'Quick Rolls'
	String get quickRolls => 'Quick Rolls';

	/// en: 'Deadly if: Total CR > Total Level ÷ (2 if level > 4, else 4), or any single CR > Level'
	String get deadlyExplanation => 'Deadly if: Total CR > Total Level ÷ (2 if level > 4, else 4), or any single CR > Level';

	/// en: 'Roll Encounter'
	String get rollEncounter => 'Roll Encounter';

	/// en: '2d10 for row + difficulty doubles = boss'
	String get rollEncounterHint => '2d10 for row + difficulty\ndoubles = boss';

	/// en: 'Roll Tracks'
	String get rollTracks => 'Roll Tracks';

	/// en: '1d6-1@ with disadvantage'
	String get rollTracksHint => '1d6-1@ with disadvantage';

	/// en: 'By Difficulty'
	String get byDifficulty => 'By Difficulty';

	/// en: 'Boss'
	String get boss => 'Boss';

	/// en: 'Lower CR monsters'
	String get easyHint => 'Lower CR monsters';

	/// en: 'Standard CR'
	String get mediumHint => 'Standard CR';

	/// en: 'Higher CR monsters'
	String get hardHint => 'Higher CR monsters';

	/// en: 'Legendary monster'
	String get bossHint => 'Legendary monster';

	/// en: 'Special Rows'
	String get specialRows => 'Special Rows';

	/// en: '* (Nature/Plants)'
	String get naturePlants => '* (Nature/Plants)';

	/// en: 'Blights, hags, plant creatures'
	String get naturePlantsHint => 'Blights, hags, plant creatures';

	/// en: '** (Humanoids)'
	String get humanoids => '** (Humanoids)';

	/// en: 'Bandits, scouts, veterans'
	String get humanoidsHint => 'Bandits, scouts, veterans';
}

// Path: names.syllables
class Translations$names$syllables$en {
	Translations$names$syllables$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Name syllables, column 1, d20. Transliterate, don't translate; keeping the Latin syllables is fine. Rows 1-5 are used at the start of a name; later in a name they are replaced by column1Alt.
	List<String> get column1 => [
		'a',
		'e',
		'i',
		'o',
		'u',
		'de',
		'ka',
		'li',
		'ma',
		'ro',
		'be',
		'da',
		'ki',
		'le',
		'mi',
		'ne',
		'ru',
		'si',
		'ta',
		'to',
	];

	/// Forms of column 1 rows 1-5 used after the first syllable of a name. Transliterate, don't translate; keeping the Latin syllables is fine.
	List<String> get column1Alt => [
		'fa',
		'pe',
		'vi',
		'no',
		'su',
	];

	/// Name syllables, column 2, d20. Transliterate, don't translate; keeping the Latin syllables is fine.
	List<String> get column2 => [
		'hal',
		'ris',
		'del',
		'mor',
		'bar',
		'net',
		'kel',
		'lim',
		'tur',
		'pen',
		'rond',
		'kay',
		'jam',
		'vash',
		'zab',
		'yos',
		'gran',
		'ched',
		'sark',
		'kic',
	];

	/// Name endings, column 3, d20. Rows 1-10 sound masculine, rows 11-20 feminine. Transliterate, don't translate; keeping the Latin syllables is fine.
	List<String> get column3 => [
		'an',
		'ar',
		'er',
		'ian',
		'ic',
		'in',
		'o',
		'on',
		'or',
		'us',
		'a',
		'aea',
		'aya',
		'elle',
		'ene',
		'ess',
		'ette',
		'ice',
		'id',
		'osa',
	];
}

// Path: names.suffixes
class Translations$names$suffixes$en {
	Translations$names$suffixes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'o'
	String get o => 'o';

	/// en: 'a'
	String get a => 'a';

	/// en: 'i'
	String get i => 'i';
}

// Path: names.styles
class Translations$names$styles$en {
	Translations$names$styles$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Neutral'
	String get neutral => 'Neutral';

	/// en: 'Masculine (@-)'
	String get masculine => 'Masculine (@-)';

	/// en: 'Feminine (@+)'
	String get feminine => 'Feminine (@+)';
}

// Path: names.methods
class Translations$names$methods$en {
	Translations$names$methods$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Simple (3d20)'
	String get simple => 'Simple (3d20)';

	/// en: 'Column 1 Only'
	String get column1 => 'Column 1 Only';

	/// en: 'Pattern'
	String get pattern => 'Pattern';
}

// Path: names.results
class Translations$names$results$en {
	Translations$names$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name Generator ({method})'
	String title({required Object method}) => 'Name Generator (${method})';

	/// {pattern} is a code like 23-o. Keep it as is.
	///
	/// en: 'Name Generator ({style}, Pattern: {pattern})'
	String patternTitle({required Object style, required Object pattern}) => 'Name Generator (${style}, Pattern: ${pattern})';
}

// Path: names.display
class Translations$names$display$en {
	Translations$names$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '♂ Masc'
	String get masculine => '♂ Masc';

	/// en: '♀ Fem'
	String get feminine => '♀ Fem';

	/// en: 'Pattern: {pattern}'
	String pattern({required Object pattern}) => 'Pattern: ${pattern}';

	/// Short label of a syllable table column, e.g. C1 for column 1.
	///
	/// en: 'C{column}'
	String column({required Object column}) => 'C${column}';

	/// en: 'SUFFIX'
	String get suffix => 'SUFFIX';

	/// en: 'Method: 3d20 across columns 1-2-3'
	String get methodSimple => 'Method: 3d20 across columns 1-2-3';

	/// en: 'Method: 3d20 on column 1 only'
	String get methodColumn1 => 'Method: 3d20 on column 1 only';
}

// Path: names.dialog
class Translations$names$dialog$en {
	Translations$names$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name Generator'
	String get title => 'Name Generator';

	/// en: 'Simple Method'
	String get simpleMethod => 'Simple Method';

	/// en: 'Quick random names using 3d20'
	String get simpleMethodHint => 'Quick random names using 3d20';

	/// en: '3d20 (Columns 1,2,3)'
	String get allColumns => '3d20 (Columns 1,2,3)';

	/// en: 'Roll on all three columns'
	String get allColumnsHint => 'Roll on all three columns';

	/// en: '3d20 (Column 1 Only)'
	String get column1Only => '3d20 (Column 1 Only)';

	/// en: 'Roll on column 1 three times'
	String get column1OnlyHint => 'Roll on column 1 three times';

	/// en: 'Pattern Method'
	String get patternMethod => 'Pattern Method';

	/// en: 'Use pattern column for structured names'
	String get patternMethodHint => 'Use pattern column for structured names';

	/// en: 'Neutral'
	String get neutral => 'Neutral';

	/// en: 'Roll 1d20 for pattern'
	String get neutralHint => 'Roll 1d20 for pattern';

	/// en: 'Masculine'
	String get masculine => 'Masculine';

	/// en: '@- (disadvantage)'
	String get masculineHint => '@- (disadvantage)';

	/// en: 'Feminine'
	String get feminine => 'Feminine';

	/// en: '@+ (advantage)'
	String get feminineHint => '@+ (advantage)';

	/// en: 'Examples'
	String get examples => 'Examples';

	/// Sample generated names. Transliterate them the same way as the syllables.
	///
	/// en: '• Simple: Tolimaea, Mayosid, Nenetar • Masculine: Osuma, Likel, Risan • Feminine: Nedeli, Eyosi, Kisora'
	String get examplesText => '• Simple: Tolimaea, Mayosid, Nenetar\n• Masculine: Osuma, Likel, Risan\n• Feminine: Nedeli, Eyosi, Kisora';
}

// Path: nextScene.sceneTypes
class Translations$nextScene$sceneTypes$en {
	Translations$nextScene$sceneTypes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Normal'
	String get normal => 'Normal';

	/// en: 'Alter (Add Focus)'
	String get alterAdd => 'Alter (Add Focus)';

	/// en: 'Alter (Remove Focus)'
	String get alterRemove => 'Alter (Remove Focus)';

	/// en: 'Interrupt (Favorable)'
	String get interruptFavorable => 'Interrupt (Favorable)';

	/// en: 'Interrupt (Unfavorable)'
	String get interruptUnfavorable => 'Interrupt (Unfavorable)';
}

// Path: nextScene.sceneDescriptions
class Translations$nextScene$sceneDescriptions$en {
	Translations$nextScene$sceneDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The scene proceeds as expected.'
	String get normal => 'The scene proceeds as expected.';

	/// en: 'The scene is modified - add an element. Roll on the Focus table.'
	String get alterAdd => 'The scene is modified - add an element. Roll on the Focus table.';

	/// en: 'The scene is modified - remove an element. Roll on the Focus table.'
	String get alterRemove => 'The scene is modified - remove an element. Roll on the Focus table.';

	/// en: 'The expected scene is interrupted by something favorable. Roll on the Plot Point table.'
	String get interruptFavorable => 'The expected scene is interrupted by something favorable. Roll on the Plot Point table.';

	/// en: 'The expected scene is interrupted by something unfavorable. Roll on the Plot Point table.'
	String get interruptUnfavorable => 'The expected scene is interrupted by something unfavorable. Roll on the Plot Point table.';
}

// Path: nextScene.followUps
class Translations$nextScene$followUps$en {
	Translations$nextScene$followUps$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Focus'
	String get focus => 'Focus';

	/// en: 'Plot Point'
	String get plotPoint => 'Plot Point';
}

// Path: nextScene.alterGuidance
class Translations$nextScene$alterGuidance$en {
	Translations$nextScene$alterGuidance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Introduce or emphasize this element in the scene.'
	String get alterAdd => 'Introduce or emphasize this element in the scene.';

	/// en: 'Diminish or remove this element's influence from the scene.'
	String get alterRemove => 'Diminish or remove this element\'s influence from the scene.';
}

// Path: nextScene.alterExamples
class Translations$nextScene$alterExamples$en {
	Translations$nextScene$alterExamples$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$nextScene$alterExamples$alterAdd$en alterAdd = Translations$nextScene$alterExamples$alterAdd$en.internal(_root);
	late final Translations$nextScene$alterExamples$alterRemove$en alterRemove = Translations$nextScene$alterExamples$alterRemove$en.internal(_root);
}

// Path: nextScene.results
class Translations$nextScene$results$en {
	Translations$nextScene$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Next Scene'
	String get title => 'Next Scene';

	/// en: 'Focus'
	String get focusTitle => 'Focus';

	/// A scene type with the result of its follow-up roll, e.g. "Alter (Add Focus) → Ally".
	///
	/// en: '{scene} → {followUp}'
	String withFollowUp({required Object scene, required Object followUp}) => '${scene} → ${followUp}';
}

// Path: nextScene.display
class Translations$nextScene$display$en {
	Translations$nextScene$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Reminder under a scene type. table is "Focus" or "Plot Point".
	///
	/// en: '→ Roll {table}'
	String rollFollowUp({required Object table}) => '→ Roll ${table}';

	/// Label before the rolled focus chip. Keep the trailing space.
	///
	/// en: 'Focus: '
	String get focusLabel => 'Focus: ';

	/// en: 'Add "{focus}" to the scene'
	String addFocus({required Object focus}) => 'Add "${focus}" to the scene';

	/// en: 'Remove "{focus}" from the scene'
	String removeFocus({required Object focus}) => 'Remove "${focus}" from the scene';

	/// en: 'Examples:'
	String get examples => 'Examples:';

	/// Bold label before an example reading. Keep the trailing space.
	///
	/// en: '{focus}: '
	String exampleFocus({required Object focus}) => '${focus}: ';
}

// Path: nextScene.dialog
class Translations$nextScene$dialog$en {
	Translations$nextScene$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Next Scene'
	String get title => 'Next Scene';

	/// en: 'Challenge your expected next scene. Roll 2dF to see if the scene proceeds normally, is altered, or is interrupted.'
	String get intro => 'Challenge your expected next scene. Roll 2dF to see if the scene proceeds normally, is altered, or is interrupted.';

	/// en: 'Roll Scene Transition'
	String get rollTransition => 'Roll Scene Transition';

	/// en: 'Quick Roll (2dF)'
	String get quickRoll => 'Quick Roll (2dF)';

	/// en: 'Scene type only, roll follow-up manually'
	String get quickRollHint => 'Scene type only, roll follow-up manually';

	/// en: 'Full Roll (Auto)'
	String get fullRoll => 'Full Roll (Auto)';

	/// en: 'Auto-rolls Focus (Alter) or Plot Point (Interrupt)'
	String get fullRollHint => 'Auto-rolls Focus (Alter) or Plot Point (Interrupt)';

	/// en: 'Auto-rolls Modifier+Idea (Alter) or Plot Point (Interrupt)'
	String get fullRollSimpleHint => 'Auto-rolls Modifier+Idea (Alter) or Plot Point (Interrupt)';

	/// en: 'Follow-up Tables'
	String get followUpTables => 'Follow-up Tables';

	/// en: 'Focus'
	String get focus => 'Focus';

	/// Short button label for Modifier + Idea.
	///
	/// en: 'Mod + Idea'
	String get modPlusIdea => 'Mod + Idea';

	/// en: '2dF Scene Transitions'
	String get transitions => '2dF Scene Transitions';

	/// Short outcome labels in the dice reference. Keep them short.
	///
	/// en: 'Alter (Add)'
	String get alterAdd => 'Alter (Add)';

	/// en: 'Roll Focus: Introduce or emphasize this element in the scene'
	String get alterAddHint => 'Roll Focus: Introduce or emphasize this element in the scene';

	/// en: 'Alter (Remove)'
	String get alterRemove => 'Alter (Remove)';

	/// en: 'Roll Focus: Diminish or remove this element's influence from the scene'
	String get alterRemoveHint => 'Roll Focus: Diminish or remove this element\'s influence from the scene';

	/// en: 'Interrupt (+)'
	String get interruptFavorable => 'Interrupt (+)';

	/// en: 'Interrupt (−)'
	String get interruptUnfavorable => 'Interrupt (−)';

	/// Any blank Fate die. ○ is the blank die symbol; keep it.
	///
	/// en: 'Any ○'
	String get anyBlank => 'Any ○';

	/// en: '= Normal (proceeds as expected)'
	String get normalOutcome => '= Normal (proceeds as expected)';

	/// en: 'Simple Mode: Use Modifier + Idea instead of Focus for Alter'
	String get simpleMode => 'Simple Mode: Use Modifier + Idea instead of Focus for Alter';

	/// en: 'Example: PC rents a room, expects to wake in morning'
	String get exampleTitle => 'Example: PC rents a room, expects to wake in morning';

	/// Very short scene type names in a 40px column.
	late final Translations$nextScene$dialog$exampleTypes$en exampleTypes = Translations$nextScene$dialog$exampleTypes$en.internal(_root);

	/// How the example scene changes. The quoted word is the rolled focus or plot point.
	late final Translations$nextScene$dialog$exampleResults$en exampleResults = Translations$nextScene$dialog$exampleResults$en.internal(_root);
}

// Path: npcAction.motives
class Translations$npcAction$motives$en {
	Translations$npcAction$motives$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'History'
	String get history => 'History';

	/// en: 'Family'
	String get family => 'Family';

	/// en: 'Experience'
	String get experience => 'Experience';

	/// en: 'Flaws'
	String get flaws => 'Flaws';

	/// en: 'Reputation'
	String get reputation => 'Reputation';

	/// en: 'Superiors'
	String get superiors => 'Superiors';

	/// en: 'Wealth'
	String get wealth => 'Wealth';

	/// en: 'Equipment'
	String get equipment => 'Equipment';

	/// en: 'Treasure'
	String get treasure => 'Treasure';

	/// en: 'Focus'
	String get focus => 'Focus';
}

// Path: npcAction.columns
class Translations$npcAction$columns$en {
	Translations$npcAction$columns$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Personality'
	String get personality => 'Personality';

	/// en: 'Need'
	String get need => 'Need';

	/// en: 'Motive/Topic'
	String get motive => 'Motive/Topic';

	/// en: 'Action'
	String get action => 'Action';

	/// en: 'Combat'
	String get combat => 'Combat';
}

// Path: npcAction.needSkews
class Translations$npcAction$needSkews$en {
	Translations$npcAction$needSkews$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'None'
	String get none => 'None';

	/// en: '@- Primitive'
	String get primitive => '@- Primitive';

	/// en: '@+ Complex'
	String get complex => '@+ Complex';
}

// Path: npcAction.results
class Translations$npcAction$results$en {
	Translations$npcAction$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Title of a single NPC table roll. {column} is one of columns.
	///
	/// en: 'NPC {column}'
	String columnTitle({required Object column}) => 'NPC ${column}';

	/// {options} lists the roll settings separated by spaces, e.g. "d10 Active @+".
	///
	/// en: '{title} ({options})'
	String titleWithOptions({required Object title, required Object options}) => '${title} (${options})';

	/// Roll setting in results.titleWithOptions: NPC disposition or combat focus.
	///
	/// en: 'Passive'
	String get passive => 'Passive';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'NPC Motive'
	String get motiveTitle => 'NPC Motive';

	/// en: 'NPC Simple Profile'
	String get simpleProfileTitle => 'NPC Simple Profile';

	/// en: 'NPC Full Profile'
	String get fullProfileTitle => 'NPC Full Profile';

	/// {skew} is one of needSkews.
	///
	/// en: '{title} (Need: {skew})'
	String titleWithNeedSkew({required Object title, required Object skew}) => '${title} (Need: ${skew})';

	/// en: 'Dual Personality'
	String get dualPersonalityTitle => 'Dual Personality';

	/// en: 'Complex NPC'
	String get complexTitle => 'Complex NPC';

	/// Two personality traits, e.g. "Confident, yet Reserved".
	///
	/// en: '{primary}, yet {secondary}'
	String dualPersonality({required Object primary, required Object secondary}) => '${primary}, yet ${secondary}';

	/// Shown instead of dualPersonality when both traits are the same.
	///
	/// en: 'Very {personality}'
	String samePersonality({required Object personality}) => 'Very ${personality}';

	/// A table entry and the extra roll it leads to, e.g. "Focus → Person → Noble".
	///
	/// en: '{from} → {to}'
	String followUp({required Object from, required Object to}) => '${from} → ${to}';

	/// One-line NPC summary: personality, need and motive.
	///
	/// en: '{personality} / {need} / {motive}'
	String profile({required Object personality, required Object need, required Object motive}) => '${personality} / ${need} / ${motive}';

	/// {name} is a generated name, {profile} is results.profile.
	///
	/// en: '{name}: {profile}'
	String namedProfile({required Object name, required Object profile}) => '${name}: ${profile}';

	/// An NPC property with its intensity, e.g. "Minimally Age". Both parts come from the Details tables.
	///
	/// en: '{intensity} {property}'
	String property({required Object intensity, required Object property}) => '${intensity} ${property}';

	/// Two results.property values.
	///
	/// en: '{first} + {second}'
	String properties({required Object first, required Object second}) => '${first} + ${second}';
}

// Path: npcAction.display
class Translations$npcAction$display$en {
	Translations$npcAction$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Chip on the motive result card.
	///
	/// en: 'Motive'
	String get motive => 'Motive';

	/// Uppercase badges on result cards. Keep them short.
	///
	/// en: 'NPC PROFILE'
	String get profileBadge => 'NPC PROFILE';

	/// en: 'COMPLEX NPC'
	String get complexBadge => 'COMPLEX NPC';

	/// Short labels of the dice badges on NPC profile cards. Keep them to 3-4 letters.
	///
	/// en: 'Pers'
	String get dicePersonality => 'Pers';

	/// en: 'Need'
	String get diceNeed => 'Need';

	/// en: 'Mot'
	String get diceMotive => 'Mot';

	/// en: 'Col'
	String get diceColor => 'Col';

	/// en: 'Prop'
	String get diceProperties => 'Prop';

	/// Row labels on NPC profile cards. The row for the motive uses display.motive.
	///
	/// en: 'Personality'
	String get personality => 'Personality';

	/// en: 'Need'
	String get need => 'Need';

	/// en: 'Color'
	String get color => 'Color';

	/// en: 'Properties'
	String get properties => 'Properties';

	/// A row label on NPC profile cards, e.g. "Need:".
	///
	/// en: '{label}:'
	String rowLabel({required Object label}) => '${label}:';

	/// Two results.property values on NPC profile cards.
	///
	/// en: '{first}, {second}'
	String propertyList({required Object first, required Object second}) => '${first}, ${second}';
}

// Path: npcAction.dialog
class Translations$npcAction$dialog$en {
	Translations$npcAction$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'NPC'
	String get title => 'NPC';

	/// Short reference: Disposition is d10 when Active, d6 when Passive; Context rolls @+ when Active, @- when Passive.
	///
	/// en: 'Disp: d10A/6P; Ctx: @+A/-P'
	String get headerFormula => 'Disp: d10A/6P; Ctx: @+A/-P';

	/// Short reference: on a Weak Hit change Context, on a Strong Hit change Context and add or subtract 1.
	///
	/// en: 'WH: Ctx change; SH: Ctx change & +/-1'
	String get headerHits => 'WH: Ctx change; SH: Ctx change & +/-1';

	/// en: 'NPC Creation'
	String get creation => 'NPC Creation';

	/// en: 'Need Skew (for people use @+, for monsters use @-)'
	String get needSkewHint => 'Need Skew (for people use @+, for monsters use @-)';

	/// en: 'Complex NPCs (sidekicks, important characters): Name + 2 Personalities + Need + Motive + Color + 2 Properties. Use @+ for people, @- for monsters.'
	String get complexInfo => 'Complex NPCs (sidekicks, important characters):\nName + 2 Personalities + Need + Motive + Color + 2 Properties.\nUse @+ for people, @- for monsters.';

	/// en: 'Complex NPC (Person)'
	String get complexPerson => 'Complex NPC (Person)';

	/// en: 'Name + 2 Personalities + Need@+ + Motive + Color + Properties'
	String get complexPersonHint => 'Name + 2 Personalities + Need@+ + Motive + Color + Properties';

	/// en: 'Complex NPC (Monster)'
	String get complexMonster => 'Complex NPC (Monster)';

	/// en: 'Name + 2 Personalities + Need@- + Motive + Color + Properties'
	String get complexMonsterHint => 'Name + 2 Personalities + Need@- + Motive + Color + Properties';

	/// en: 'Profile Only (No Name)'
	String get profileOnly => 'Profile Only (No Name)';

	/// {need} is dialog.need or dialog.needWithSkew.
	///
	/// en: '2 Personalities + {need} + Motive + Color + Properties'
	String profileOnlyHint({required Object need}) => '2 Personalities + ${need} + Motive + Color + Properties';

	/// en: 'Need'
	String get need => 'Need';

	/// {skew} is one of needSkews.
	///
	/// en: 'Need {skew}'
	String needWithSkew({required Object skew}) => 'Need ${skew}';

	/// {die} is dice notation like d10, {skew} is one of needSkews.
	///
	/// en: '{die} {skew}'
	String dieWithSkew({required Object die, required Object skew}) => '${die} ${skew}';

	/// en: 'Individual Rolls'
	String get individualRolls => 'Individual Rolls';

	/// en: 'Personality'
	String get personality => 'Personality';

	/// en: 'd10 - Roll 2 for primary/secondary traits'
	String get personalityHint => 'd10 - Roll 2 for primary/secondary traits';

	/// en: 'Dual Personality'
	String get dualPersonality => 'Dual Personality';

	/// Use the same pattern as results.dualPersonality.
	///
	/// en: '2d10 - "Primary, yet Secondary" (e.g., "Confident, yet Reserved")'
	String get dualPersonalityHint => '2d10 - "Primary, yet Secondary" (e.g., "Confident, yet Reserved")';

	/// en: 'Motive / Topic'
	String get motive => 'Motive / Topic';

	/// en: 'd10 - Auto-rolls History/Focus tables'
	String get motiveHint => 'd10 - Auto-rolls History/Focus tables';

	/// en: 'Action Table'
	String get actionTable => 'Action Table';

	/// en: 'Disposition (static): Passive=d6, Active=d10 Context (changeable): Active=@+, Passive=@-'
	String get actionInfo => 'Disposition (static): Passive=d6, Active=d10\nContext (changeable): Active=@+, Passive=@-';

	/// Short row labels before the choice chips: Disposition, Context, Focus, Objective. Keep them short.
	///
	/// en: 'Disp: '
	String get dispositionLabel => 'Disp: ';

	/// en: 'Ctx: '
	String get contextLabel => 'Ctx: ';

	/// en: 'Passive (d6)'
	String get passiveD6 => 'Passive (d6)';

	/// en: 'Active (d10)'
	String get activeD10 => 'Active (d10)';

	/// en: 'Passive (@-)'
	String get passiveDisadvantage => 'Passive (@-)';

	/// en: 'Active (@+)'
	String get activeAdvantage => 'Active (@+)';

	/// en: 'Roll Action'
	String get rollAction => 'Roll Action';

	/// {dice} is notation like d10@+. {first} and {second} are the chosen modes, e.g. "active / passive".
	///
	/// en: '{dice} - {first} / {second}'
	String rollHint({required Object dice, required Object first, required Object second}) => '${dice} - ${first} / ${second}';

	/// Lowercase mode names inside dialog.rollHint.
	late final Translations$npcAction$dialog$modes$en modes = Translations$npcAction$dialog$modes$en.internal(_root);

	/// en: 'Combat Table'
	String get combatTable => 'Combat Table';

	/// en: 'Focus: Passive=d6 (warnings), Active=d10 (full combat) Objective: Defensive=@-, Offensive=@+'
	String get combatInfo => 'Focus: Passive=d6 (warnings), Active=d10 (full combat)\nObjective: Defensive=@-, Offensive=@+';

	/// en: 'Focus: '
	String get focusLabel => 'Focus: ';

	/// en: 'Obj: '
	String get objectiveLabel => 'Obj: ';

	/// en: 'Defensive (@-)'
	String get defensive => 'Defensive (@-)';

	/// en: 'Offensive (@+)'
	String get offensive => 'Offensive (@+)';

	/// en: 'Roll Combat'
	String get rollCombat => 'Roll Combat';

	/// en: 'Social Check Effects:'
	String get socialCheckTitle => 'Social Check Effects:';

	/// en: '• Weak Hit: Change Context (Active<->Passive) • Strong Hit: Change Context AND +/-1 to roll'
	String get socialCheckEffects => '• Weak Hit: Change Context (Active<->Passive)\n• Strong Hit: Change Context AND +/-1 to roll';
}

// Path: payThePrice.results
class Translations$payThePrice$results$en {
	Translations$payThePrice$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pay the Price'
	String get consequenceTitle => 'Pay the Price';

	/// en: 'Major Plot Twist'
	String get majorTwistTitle => 'Major Plot Twist';
}

// Path: payThePrice.display
class Translations$payThePrice$display$en {
	Translations$payThePrice$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Uppercase badges on result cards. Keep them short.
	///
	/// en: 'PAY THE PRICE'
	String get consequenceBadge => 'PAY THE PRICE';

	/// en: 'MAJOR PLOT TWIST'
	String get majorTwistBadge => 'MAJOR PLOT TWIST';
}

// Path: payThePrice.dialog
class Translations$payThePrice$dialog$en {
	Translations$payThePrice$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pay the Price'
	String get title => 'Pay the Price';

	/// en: 'So you failed a challenge. Time to Pay The Price! Use this to determine the effect of your failure.'
	String get intro => 'So you failed a challenge. Time to Pay The Price! Use this to determine the effect of your failure.';

	/// en: 'Pay The Price'
	String get rollConsequence => 'Pay The Price';

	/// en: 'Standard consequence (1d10)'
	String get rollConsequenceHint => 'Standard consequence (1d10)';

	/// en: 'Possible Outcomes:'
	String get possibleOutcomes => 'Possible Outcomes:';

	/// Short forms of the consequences table, same order. Shown as tiny chips: keep them very short.
	List<String> get outcomeChips => [
		'Unintended Effect',
		'Situation Worsens',
		'Delayed',
		'Act Against Intentions',
		'New Danger',
		'Community in Danger',
		'Separated',
		'Value Lost',
		'Complication',
		'Betrayal',
	];

	/// en: 'For "Miss with a Match" or Critical Fail, use the Major Plot Twist:'
	String get majorTwistHint => 'For "Miss with a Match" or Critical Fail, use the Major Plot Twist:';

	/// en: 'Major Plot Twist'
	String get rollMajorTwist => 'Major Plot Twist';

	/// en: 'Critical failure consequence (1d10)'
	String get rollMajorTwistHint => 'Critical failure consequence (1d10)';

	/// en: 'Possible Twists:'
	String get possibleTwists => 'Possible Twists:';

	/// Short forms of the majorTwists table, same order. Shown as tiny chips: keep them very short.
	List<String> get twistChips => [
		'Benefits Enemy',
		'Assumption False',
		'Dark Secret',
		'Enemy Allies',
		'Common Goal',
		'Diversion',
		'Secret Alliance',
		'Someone Returns',
		'Connected',
		'Too Late',
	];
}

// Path: plotPoint.categories
class Translations$plotPoint$categories$en {
	Translations$plotPoint$categories$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Action'
	String get action => 'Action';

	/// en: 'Tension'
	String get tension => 'Tension';

	/// en: 'Mystery'
	String get mystery => 'Mystery';

	/// en: 'Social'
	String get social => 'Social';

	/// en: 'Personal'
	String get personal => 'Personal';
}

// Path: plotPoint.events
class Translations$plotPoint$events$en {
	Translations$plotPoint$events$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get action => [
		'Abduction',
		'Barrier',
		'Battle',
		'Chase',
		'Collateral',
		'Crash',
		'Culmination',
		'Distraction',
		'Harm',
		'Intensify',
	];
	List<String> get tension => [
		'Choice',
		'Depletion',
		'Enemy',
		'Intimidation',
		'Night',
		'Public',
		'Recurrence',
		'Remote',
		'Shady',
		'Trapped',
	];
	List<String> get mystery => [
		'Alternate',
		'Behavior',
		'Connected',
		'Information',
		'Intercept',
		'Lucky',
		'Reappearance',
		'Revelation',
		'Secret',
		'Source',
	];
	List<String> get social => [
		'Agreement',
		'Gathering',
		'Government',
		'Inadequate',
		'Injustice',
		'Misbehave',
		'Outcast',
		'Outside',
		'Reinforcements',
		'Savior',
	];
	List<String> get personal => [
		'Animosity',
		'Connection',
		'Dependent',
		'Ethical',
		'Flee',
		'Friend',
		'Help',
		'Home',
		'Humiliation',
		'Offer',
	];
}

// Path: plotPoint.results
class Translations$plotPoint$results$en {
	Translations$plotPoint$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Interrupt / Plot Point'
	String get title => 'Interrupt / Plot Point';

	/// Category and event, e.g. "Mystery: Secret".
	///
	/// en: '{category}: {event}'
	String summary({required Object category, required Object event}) => '${category}: ${event}';
}

// Path: quest.focuses
class Translations$quest$focuses$en {
	Translations$quest$focuses$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enemy'
	String get enemy => 'Enemy';

	/// en: 'Monster'
	String get monster => 'Monster';

	/// en: 'Event'
	String get event => 'Event';

	/// en: 'Environment'
	String get environment => 'Environment';

	/// en: 'Community'
	String get community => 'Community';

	/// en: 'Person'
	String get person => 'Person';

	/// en: 'Information'
	String get information => 'Information';

	/// en: 'Location'
	String get location => 'Location';

	/// en: 'Object'
	String get object => 'Object';

	/// en: 'Ally'
	String get ally => 'Ally';
}

// Path: quest.locations
class Translations$quest$locations$en {
	Translations$quest$locations$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Community'
	String get community => 'Community';

	/// en: 'Dungeon Feature'
	String get dungeonFeature => 'Dungeon Feature';

	/// en: 'Dungeon'
	String get dungeon => 'Dungeon';

	/// en: 'Environment'
	String get environment => 'Environment';

	/// en: 'Event'
	String get event => 'Event';

	/// en: 'Natural Hazard'
	String get naturalHazard => 'Natural Hazard';

	/// en: 'Outpost'
	String get outpost => 'Outpost';

	/// en: 'Settlement'
	String get settlement => 'Settlement';

	/// en: 'Transportation'
	String get transportation => 'Transportation';

	/// en: 'Wilderness Feature'
	String get wildernessFeature => 'Wilderness Feature';
}

// Path: quest.results
class Translations$quest$results$en {
	Translations$quest$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Quest'
	String get title => 'Quest';
}

// Path: quest.display
class Translations$quest$display$en {
	Translations$quest$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Quest Hook'
	String get hook => 'Quest Hook';

	/// Caption under the objective chip on the result card.
	///
	/// en: 'Objective'
	String get objective => 'Objective';

	/// Caption under a chip on the result card: "Objective" or the table entry an expanded word was rolled for.
	///
	/// en: '({caption})'
	String chipCaption({required Object caption}) => '(${caption})';
}

// Path: randomEvent.focuses
class Translations$randomEvent$focuses$en {
	Translations$randomEvent$focuses$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Advance Time'
	String get advanceTime => 'Advance Time';

	/// en: 'Close Thread'
	String get closeThread => 'Close Thread';

	/// en: 'Converge Thread'
	String get convergeThread => 'Converge Thread';

	/// en: 'Diverge Thread'
	String get divergeThread => 'Diverge Thread';

	/// en: 'Immersion'
	String get immersion => 'Immersion';

	/// en: 'Keyed Event'
	String get keyedEvent => 'Keyed Event';

	/// en: 'New Character'
	String get newCharacter => 'New Character';

	/// en: 'NPC Action'
	String get npcAction => 'NPC Action';

	/// en: 'Plot Armor'
	String get plotArmor => 'Plot Armor';

	/// en: 'Remote Event'
	String get remoteEvent => 'Remote Event';
}

// Path: randomEvent.focusDescriptions
class Translations$randomEvent$focusDescriptions$en {
	Translations$randomEvent$focusDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Time in-game has advanced. Day turns to night, seasons change, guards change patrol, rituals complete. Do bookkeeping: roll weather, check torches, eat rations. If in a settlement, roll News.'
	String get advanceTime => 'Time in-game has advanced. Day turns to night, seasons change, guards change patrol, rituals complete. Do bookkeeping: roll weather, check torches, eat rations. If in a settlement, roll News.';

	/// en: 'Roll on your thread list. That thread has ended without your intervention. Determine WHY it ended and what it means for the story, then remove it.'
	String get closeThread => 'Roll on your thread list. That thread has ended without your intervention. Determine WHY it ended and what it means for the story, then remove it.';

	/// en: 'Roll on your thread list. Something moves you closer to that thread, intertwining with your current storyline. What connection was just revealed?'
	String get convergeThread => 'Roll on your thread list. Something moves you closer to that thread, intertwining with your current storyline. What connection was just revealed?';

	/// en: 'Roll on your thread list. Something moves you away from that thread. If current thread: perhaps it splits into two. What obstacle or distraction appeared?'
	String get divergeThread => 'Roll on your thread list. Something moves you away from that thread. If current thread: perhaps it splits into two. What obstacle or distraction appeared?';

	/// en: 'Roll on the Immersion table and incorporate the sensory details into what is currently happening. What do you see, hear, smell, or feel?'
	String get immersion => 'Roll on the Immersion table and incorporate the sensory details into what is currently happening. What do you see, hear, smell, or feel?';

	/// en: 'Something you WANT to happen, happens! Check your Keyed Event list. No keyed events prepared? Roll a Plot Point instead.'
	String get keyedEvent => 'Something you WANT to happen, happens! Check your Keyed Event list. No keyed events prepared? Roll a Plot Point instead.';

	/// en: 'A new NPC is present in the scene. Roll on NPC and Name tables, add to your character list. Could be person, creature, or important item.'
	String get newCharacter => 'A new NPC is present in the scene. Roll on NPC and Name tables, add to your character list. Could be person, creature, or important item.';

	/// en: 'Roll on your Character list. That NPC performs an action. If not present: flashback, scene change, or default to your companion.'
	String get npcAction => 'Roll on your Character list. That NPC performs an action. If not present: flashback, scene change, or default to your companion.';

	/// en: '✨ Whatever issue you are dealing with is SOLVED. ✨ This is your lifeline in an unforgiving world. No follow-up needed—accept this gift!'
	String get plotArmor => '✨ Whatever issue you are dealing with is SOLVED. ✨ This is your lifeline in an unforgiving world. No follow-up needed—accept this gift!';

	/// en: 'Something happens in a far away place that you don't yet know about. Roll Locations list or Location Grid. Add to News for next Settlement visit.'
	String get remoteEvent => 'Something happens in a far away place that you don\'t yet know about. Roll Locations list or Location Grid. Add to News for next Settlement visit.';
}

// Path: randomEvent.focusPrompts
class Translations$randomEvent$focusPrompts$en {
	Translations$randomEvent$focusPrompts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What has changed while time passed?'
	String get advanceTime => 'What has changed while time passed?';

	/// en: 'Why did this thread end? What does it mean for the story?'
	String get closeThread => 'Why did this thread end? What does it mean for the story?';

	/// en: 'What connection between these threads was just revealed?'
	String get convergeThread => 'What connection between these threads was just revealed?';

	/// en: 'What obstacle or distraction pulls you away?'
	String get divergeThread => 'What obstacle or distraction pulls you away?';

	/// en: 'What sensory detail draws your attention right now?'
	String get immersion => 'What sensory detail draws your attention right now?';

	/// en: 'Which prepared event happens now?'
	String get keyedEvent => 'Which prepared event happens now?';

	/// en: 'Who or what appears in the scene?'
	String get newCharacter => 'Who or what appears in the scene?';

	/// en: 'What does this character do? Why now?'
	String get npcAction => 'What does this character do? Why now?';

	/// en: 'How is your current problem suddenly solved?'
	String get plotArmor => 'How is your current problem suddenly solved?';

	/// en: 'What happens far away that you don't yet know about?'
	String get remoteEvent => 'What happens far away that you don\'t yet know about?';
}

// Path: randomEvent.focusGuidance
class Translations$randomEvent$focusGuidance$en {
	Translations$randomEvent$focusGuidance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This is a bookkeeping prompt—don't just skip it! Time passing affects the world: weather changes, NPCs complete tasks, villains progress their plans.'
	String get advanceTime => 'This is a bookkeeping prompt—don\'t just skip it! Time passing affects the world: weather changes, NPCs complete tasks, villains progress their plans.';

	/// en: 'New threads will naturally form through play. It's only natural for threads to end without your intervention as time passes. This keeps your list manageable.'
	String get closeThread => 'New threads will naturally form through play. It\'s only natural for threads to end without your intervention as time passes. This keeps your list manageable.';

	/// en: 'Sometimes, seemingly unrelated storylines become more connected than you first thought. When this is revealed, it can produce an exciting and complex plot.'
	String get convergeThread => 'Sometimes, seemingly unrelated storylines become more connected than you first thought. When this is revealed, it can produce an exciting and complex plot.';

	/// en: 'Bad things happen. Sometimes your character gets distracted, outside forces intervene, or you come to a fork in the road. If current thread: maybe it splits into two threads.'
	String get divergeThread => 'Bad things happen. Sometimes your character gets distracted, outside forces intervene, or you come to a fork in the road. If current thread: maybe it splits into two threads.';

	/// en: 'Roll for a sense (See, Hear, Smell, Feel), a location (behind, in front, etc.), and optionally "what it causes" from the Emotion table. The darker emotions often present more interesting situations to overcome.'
	String get immersion => 'Roll for a sense (See, Hear, Smell, Feel), a location (behind, in front, etc.), and optionally "what it causes" from the Emotion table. The darker emotions often present more interesting situations to overcome.';

	/// en: 'Think of it like a timer—things you want to happen eventually. Examples: "Random Zombie Attack", "The BBEG appears", "Earthquake!"'
	String get keyedEvent => 'Think of it like a timer—things you want to happen eventually. Examples: "Random Zombie Attack", "The BBEG appears", "Earthquake!"';

	/// en: 'Characters don't need to be people—could be a sentient sword, a dragon, or an extremely important plot-based item. NPCs make the world come alive!'
	String get newCharacter => 'Characters don\'t need to be people—could be a sentient sword, a dragon, or an extremely important plot-based item. NPCs make the world come alive!';

	/// en: 'The NPC should act on their own—they aren't sitting around idle. Consider their personality, needs, and motives from the NPC tables.'
	String get npcAction => 'The NPC should act on their own—they aren\'t sitting around idle. Consider their personality, needs, and motives from the NPC tables.';

	/// en: 'This is rare—accept the gift! The oracle leans towards challenges and setbacks. Plot Armor is your lifeline. No need to explain it—just take the win.'
	String get plotArmor => 'This is rare—accept the gift! The oracle leans towards challenges and setbacks. Plot Armor is your lifeline. No need to explain it—just take the win.';

	/// en: 'The rest of the world is still progressing forward. This event may become known or relevant later—track it for future News rolls.'
	String get remoteEvent => 'The rest of the world is still progressing forward. This event may become known or relevant later—track it for future News rolls.';
}

// Path: randomEvent.actions
class Translations$randomEvent$actions$en {
	Translations$randomEvent$actions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll Weather'
	String get weather => 'Roll Weather';

	/// en: 'Roll News'
	String get news => 'Roll News';

	/// en: 'Roll on Thread List'
	String get threadList => 'Roll on Thread List';

	/// en: 'Discover Meaning'
	String get discoverMeaning => 'Discover Meaning';

	/// en: 'Roll Immersion'
	String get immersion => 'Roll Immersion';

	/// en: 'Check Keyed Events'
	String get keyedEventList => 'Check Keyed Events';

	/// en: 'Roll Plot Point'
	String get plotPoint => 'Roll Plot Point';

	/// en: 'Generate NPC'
	String get npc => 'Generate NPC';

	/// en: 'Generate Name'
	String get name => 'Generate Name';

	/// en: 'Roll on Character List'
	String get characterList => 'Roll on Character List';

	/// en: 'NPC Action'
	String get npcAction => 'NPC Action';

	/// en: 'Use Companion'
	String get companion => 'Use Companion';

	/// en: 'Roll on Location List'
	String get locationList => 'Roll on Location List';

	/// en: 'Location Grid'
	String get locationGrid => 'Location Grid';
}

// Path: randomEvent.actionHints
class Translations$randomEvent$actionHints$en {
	Translations$randomEvent$actionHints$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$randomEvent$actionHints$advanceTime$en advanceTime = Translations$randomEvent$actionHints$advanceTime$en.internal(_root);
	late final Translations$randomEvent$actionHints$closeThread$en closeThread = Translations$randomEvent$actionHints$closeThread$en.internal(_root);
	late final Translations$randomEvent$actionHints$convergeThread$en convergeThread = Translations$randomEvent$actionHints$convergeThread$en.internal(_root);
	late final Translations$randomEvent$actionHints$divergeThread$en divergeThread = Translations$randomEvent$actionHints$divergeThread$en.internal(_root);
	late final Translations$randomEvent$actionHints$immersion$en immersion = Translations$randomEvent$actionHints$immersion$en.internal(_root);
	late final Translations$randomEvent$actionHints$keyedEvent$en keyedEvent = Translations$randomEvent$actionHints$keyedEvent$en.internal(_root);
	late final Translations$randomEvent$actionHints$newCharacter$en newCharacter = Translations$randomEvent$actionHints$newCharacter$en.internal(_root);
	late final Translations$randomEvent$actionHints$npcAction$en npcAction = Translations$randomEvent$actionHints$npcAction$en.internal(_root);
	late final Translations$randomEvent$actionHints$remoteEvent$en remoteEvent = Translations$randomEvent$actionHints$remoteEvent$en.internal(_root);
}

// Path: randomEvent.tables
class Translations$randomEvent$tables$en {
	Translations$randomEvent$tables$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Modifier'
	String get modifier => 'Modifier';

	/// en: 'Idea'
	String get idea => 'Idea';

	/// en: 'Event'
	String get event => 'Event';

	/// en: 'Person'
	String get person => 'Person';

	/// en: 'Object'
	String get object => 'Object';
}

// Path: randomEvent.categoryDescriptions
class Translations$randomEvent$categoryDescriptions$en {
	Translations$randomEvent$categoryDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Abstract concepts—things to think about, motivations, or intangible elements.'
	String get idea => 'Abstract concepts—things to think about, motivations, or intangible elements.';

	/// en: 'Something that happens—plot triggers, occurrences, or changes in the story.'
	String get event => 'Something that happens—plot triggers, occurrences, or changes in the story.';

	/// en: 'An NPC archetype—consider rolling on the NPC tables for more detail.'
	String get person => 'An NPC archetype—consider rolling on the NPC tables for more detail.';

	/// en: 'A symbolic item—could be literal or represent something thematically.'
	String get object => 'A symbolic item—could be literal or represent something thematically.';
}

// Path: randomEvent.results
class Translations$randomEvent$results$en {
	Translations$randomEvent$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Random Event'
	String get eventTitle => 'Random Event';

	/// en: 'Random Event Focus'
	String get focusTitle => 'Random Event Focus';

	/// A full random event: focus and Modifier + Idea phrase, e.g. "Plot Armor: Strange Resource".
	///
	/// en: '{focus}: {phrase}'
	String event({required Object focus, required Object phrase}) => '${focus}: ${phrase}';
}

// Path: randomEvent.display
class Translations$randomEvent$display$en {
	Translations$randomEvent$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Simple Mode: Use this in place of the Random Event Focus table.'
	String get simpleModeTip => 'Simple Mode: Use this in place of the Random Event Focus table.';
}

// Path: randomEvent.dialog
class Translations$randomEvent$dialog$en {
	Translations$randomEvent$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Random Tables'
	String get title => 'Random Tables';

	/// en: '"Discover Meaning" provides abstract concepts. These tables provide something more concrete for nouns.'
	String get intro => '"Discover Meaning" provides abstract concepts. These tables provide something more concrete for nouns.';

	/// en: 'Simple Mode / Alter Scene'
	String get simpleMode => 'Simple Mode / Alter Scene';

	/// en: 'Modifier + Idea'
	String get modifierPlusIdea => 'Modifier + Idea';

	/// en: 'Replaces Random Event table • 2d10'
	String get modifierPlusIdeaHint => 'Replaces Random Event table • 2d10';

	/// en: 'Individual Tables (d10)'
	String get individualTables => 'Individual Tables (d10)';

	/// en: 'Modifier + Category'
	String get modifierPlusCategory => 'Modifier + Category';

	/// en: 'Random'
	String get randomCategory => 'Random';

	/// Which d10 rolls pick which Idea category. Placeholders are the category names.
	///
	/// en: '1-3: {idea}, 4-6: {event} 7-8: {person}, 9-0: {object}'
	String randomCategoryHint({required Object idea, required Object event, required Object person, required Object object}) => '1-3: ${idea}, 4-6: ${event}\n7-8: ${person}, 9-0: ${object}';

	/// en: 'Scene triggers'
	String get eventHint => 'Scene triggers';

	/// en: 'NPC generation'
	String get personHint => 'NPC generation';

	/// en: 'Items & things'
	String get objectHint => 'Items & things';

	/// Button label: a modifier word plus a word from this category.
	///
	/// en: '+ {category}'
	String plusCategory({required Object category}) => '+ ${category}';

	/// Tooltip of the same button.
	///
	/// en: 'Modifier + {category}'
	String modifierPlus({required Object category}) => 'Modifier + ${category}';

	/// A few words from a table, then an ellipsis meaning there are more.
	///
	/// en: '{words}...'
	String examples({required Object words}) => '${words}...';

	/// Goes between example words in a list.
	///
	/// en: ', '
	String get exampleSeparator => ', ';

	/// en: 'Random Event Focus'
	String get focusHeader => 'Random Event Focus';

	/// en: 'For double blanks on Fate Check (primary die left)'
	String get focusHint => 'For double blanks on Fate Check (primary die left)';

	/// en: 'Focus Only'
	String get focusOnly => 'Focus Only';

	/// en: 'Full Event'
	String get fullEvent => 'Full Event';

	/// en: 'Event Focus Reference'
	String get focusReference => 'Event Focus Reference';

	/// Compact list of the 10 focuses with their d10 faces, in a small monospace font. Two lines; shorten names to fit.
	///
	/// en: '1 Advance Time 2 Close Thread 3 Converge 4 Diverge 5 Immersion 6 Keyed Event 7 New Character 8 NPC Action 9 Plot Armor 0 Remote'
	String get focusReferenceCompact => '1 Advance Time  2 Close Thread  3 Converge  4 Diverge  5 Immersion\n6 Keyed Event  7 New Character  8 NPC Action  9 Plot Armor  0 Remote';

	/// en: 'Tip: Use Color + Object for naming Establishments!'
	String get tip => 'Tip: Use Color + Object for naming Establishments!';
}

// Path: results.dice
class Translations$results$dice$en {
	Translations$results$dice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Badge next to a dice total: rolled with advantage (best of two rolls). Very short abbreviation in capitals.
	///
	/// en: 'ADV'
	String get advantage => 'ADV';

	/// Badge next to a dice total: rolled with disadvantage (worst of two rolls). Very short abbreviation in capitals.
	///
	/// en: 'DIS'
	String get disadvantage => 'DIS';

	/// Badge next to a dice total for a skewed roll. skew is a signed number like +2 or -1.
	///
	/// en: 'SKEW {skew}'
	String skew({required Object skew}) => 'SKEW ${skew}';

	/// Label before the dice of the discarded roll, like [3, 5] = 8. Keep the trailing space.
	///
	/// en: 'Discarded: '
	String get discarded => 'Discarded: ';
}

// Path: scale.results
class Translations$scale$results$en {
	Translations$scale$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Scale'
	String get title => 'Scale';

	/// en: 'Scaled Value'
	String get scaledValueTitle => 'Scaled Value';

	/// A value adjusted by a Scale roll, e.g. "100 → 110.0 (+10%)". {modifier} is a percentage.
	///
	/// en: '{base} → {scaled} ({modifier})'
	String scaledValue({required Object base, required Object scaled, required Object modifier}) => '${base} → ${scaled} (${modifier})';
}

// Path: scale.guidance
class Translations$scale$guidance$en {
	Translations$scale$guidance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The value stays as expected. No adjustment needed.'
	String get noChange => 'The value stays as expected. No adjustment needed.';

	/// en: 'The value is higher than expected. Consider why it might be more.'
	String get increase => 'The value is higher than expected. Consider why it might be more.';

	/// en: 'The value is lower than expected. Consider why it might be less.'
	String get decrease => 'The value is lower than expected. Consider why it might be less.';
}

// Path: scale.examples
class Translations$scale$examples$en {
	Translations$scale$examples$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get noChange => [
		'Shop price: Fair market value',
		'Monster HP: Standard for this type',
		'Travel time: Normal conditions',
	];
	List<String> get plus10 => [
		'Shop price: Slightly marked up, popular item',
		'Monster HP: Well-fed, healthy specimen',
		'Travel time: Minor detour or delay',
	];
	List<String> get plus25 => [
		'Shop price: Premium quality or limited stock',
		'Monster HP: Stronger than usual, battle-scarred',
		'Travel time: Bad weather slowing progress',
	];
	List<String> get plus50 => [
		'Shop price: Rare item, high demand',
		'Monster HP: Alpha of the pack, veteran',
		'Travel time: Significant obstacles',
	];
	List<String> get plus100 => [
		'Shop price: Extreme scarcity or luxury goods',
		'Monster HP: Legendary specimen, ancient',
		'Travel time: Major complications, double the journey',
	];
	List<String> get minus10 => [
		'Shop price: Small discount, friendly merchant',
		'Monster HP: Slightly weakened',
		'Travel time: Good weather, clear roads',
	];
	List<String> get minus25 => [
		'Shop price: Sale or bulk discount',
		'Monster HP: Wounded, not at full strength',
		'Travel time: Favorable conditions, shortcuts',
	];
	List<String> get minus50 => [
		'Shop price: Desperate seller, damaged goods',
		'Monster HP: Badly injured, half dead',
		'Travel time: Excellent conditions, fast travel',
	];
	List<String> get minus100 => [
		'Shop price: Free! Gift or stolen goods',
		'Monster HP: Already dying, no fight left',
		'Travel time: Instantaneous, teleportation?',
	];
}

// Path: scale.display
class Translations$scale$display$en {
	Translations$scale$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Examples:'
	String get examples => 'Examples:';
}

// Path: sessions.selector
class Translations$sessions$selector$en {
	Translations$sessions$selector$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sessions'
	String get title => 'Sessions';

	/// Button: import one session from the clipboard
	///
	/// en: 'Import'
	String get importButton => 'Import';

	/// en: 'Session backup options'
	String get backupOptions => 'Session backup options';

	/// en: 'Backup All Sessions'
	String get backupAll => 'Backup All Sessions';

	/// en: 'Import Session Backup'
	String get importBackup => 'Import Session Backup';

	/// en: 'New Session'
	String get newSession => 'New Session';

	/// en: 'Start a fresh adventure'
	String get newSessionSubtitle => 'Start a fresh adventure';

	/// en: 'Settings'
	String get settingsTooltip => 'Settings';

	/// en: 'Details'
	String get detailsTooltip => 'Details';

	/// Session list subtitle: roll count, then when the session was last played. {date} is a relative time like "5m ago" or a short date.
	///
	/// en: '(one) {{n} rolls • {date}} (other) {{n} rolls • {date}}'
	String rollsAndDate({required num n, required Object date}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} rolls • ${date}',
		other: '${n} rolls • ${date}',
	);

	/// en: '(one) {{n} session} (other) {{n} sessions}'
	String sessionCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} session',
		other: '${n} sessions',
	);
}

// Path: sessions.delete
class Translations$sessions$delete$en {
	Translations$sessions$delete$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete Session?'
	String get title => 'Delete Session?';

	/// en: '(one) {This is your current session. Deleting it will create a new empty session. Are you sure you want to delete "{name}" with {n} rolls?} (other) {This is your current session. Deleting it will create a new empty session. Are you sure you want to delete "{name}" with {n} rolls?}'
	String confirmCurrent({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'This is your current session. Deleting it will create a new empty session. Are you sure you want to delete "${name}" with ${n} rolls?',
		other: 'This is your current session. Deleting it will create a new empty session. Are you sure you want to delete "${name}" with ${n} rolls?',
	);

	/// en: '(one) {Are you sure you want to delete "{name}"? This will permanently remove all {n} rolls.} (other) {Are you sure you want to delete "{name}"? This will permanently remove all {n} rolls.}'
	String confirm({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Are you sure you want to delete "${name}"? This will permanently remove all ${n} rolls.',
		other: 'Are you sure you want to delete "${name}"? This will permanently remove all ${n} rolls.',
	);

	/// en: 'Delete'
	String get button => 'Delete';
}

// Path: sessions.details
class Translations$sessions$details$en {
	Translations$sessions$details$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Session Name'
	String get nameLabel => 'Session Name';

	/// en: 'Session Stats'
	String get statsTitle => 'Session Stats';

	/// en: 'Rolls'
	String get rolls => 'Rolls';

	/// en: 'Max Rolls'
	String get maxRolls => 'Max Rolls';

	/// en: 'Unlimited'
	String get unlimited => 'Unlimited';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Last Played'
	String get lastPlayed => 'Last Played';

	/// en: 'Notes'
	String get notesTitle => 'Notes';

	/// en: 'Add notes about this session...'
	String get notesHint => 'Add notes about this session...';

	/// en: 'No notes yet'
	String get noNotes => 'No notes yet';

	/// en: 'Export'
	String get export => 'Export';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'This is your current session'
	String get currentSession => 'This is your current session';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Session updated'
	String get updated => 'Session updated';

	/// en: 'Session was not updated'
	String get notUpdated => 'Session was not updated';
}

// Path: sessions.settings
class Translations$sessions$settings$en {
	Translations$sessions$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Session Settings'
	String get title => 'Session Settings';

	/// en: 'History Settings'
	String get historyTitle => 'History Settings';

	/// en: 'Max Rolls in History'
	String get maxRollsTitle => 'Max Rolls in History';

	/// en: 'Keep only the newest rolls in this session'
	String get maxRollsSubtitle => 'Keep only the newest rolls in this session';

	/// en: 'Maximum Rolls'
	String get maxRollsLabel => 'Maximum Rolls';

	/// en: 'e.g., 1000'
	String get maxRollsHint => 'e.g., 1000';

	/// Unit shown after the number in the maximum rolls field
	///
	/// en: 'rolls'
	String get rollsSuffix => 'rolls';

	/// en: 'Saving a lower limit permanently removes older rolls.'
	String get lowerLimitWarning => 'Saving a lower limit permanently removes older rolls.';

	/// en: 'Unlimited history (no limit)'
	String get unlimitedHistory => 'Unlimited history (no limit)';

	/// en: 'Current Usage'
	String get usageTitle => 'Current Usage';

	/// en: 'Rolls in History'
	String get rollsInHistory => 'Rolls in History';

	/// en: 'Current Limit'
	String get currentLimit => 'Current Limit';

	/// en: 'Unlimited'
	String get unlimited => 'Unlimited';

	/// en: 'Usage'
	String get usage => 'Usage';

	/// en: '{percent}%'
	String usagePercent({required Object percent}) => '${percent}%';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Session settings saved'
	String get saved => 'Session settings saved';

	/// en: 'Session settings were not saved'
	String get notSaved => 'Session settings were not saved';
}

// Path: sessions.persistenceError
class Translations$sessions$persistenceError$en {
	Translations$sessions$persistenceError$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Session data could not be loaded. Your stored data was left unchanged.'
	String get loadFailed => 'Session data could not be loaded. Your stored data was left unchanged.';

	/// en: 'The selected session could not be found.'
	String get sessionNotFound => 'The selected session could not be found.';

	/// en: 'The selected session could not be loaded.'
	String get switchFailed => 'The selected session could not be loaded.';

	/// en: 'The new session could not be saved.'
	String get createFailed => 'The new session could not be saved.';

	/// en: 'The session could not be deleted.'
	String get deleteFailed => 'The session could not be deleted.';

	/// en: 'The session changes could not be saved.'
	String get updateFailed => 'The session changes could not be saved.';

	/// en: 'The session settings could not be saved.'
	String get settingsFailed => 'The session settings could not be saved.';

	/// en: 'The session could not be imported.'
	String get importFailed => 'The session could not be imported.';

	/// en: 'Sessions could not be copied to the clipboard.'
	String get backupFailed => 'Sessions could not be copied to the clipboard.';

	/// en: 'The session backup could not be imported.'
	String get backupImportFailed => 'The session backup could not be imported.';

	/// en: 'The session could not be loaded.'
	String get detailsLoadFailed => 'The session could not be loaded.';

	/// en: 'Session changes could not be saved. Retry before closing the app.'
	String get saveFailed => 'Session changes could not be saved. Retry before closing the app.';
}

// Path: settlement.establishments
class Translations$settlement$establishments$en {
	Translations$settlement$establishments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stable'
	String get stable => 'Stable';

	/// en: 'Tavern'
	String get tavern => 'Tavern';

	/// en: 'Inn'
	String get inn => 'Inn';

	/// en: 'Entertainment'
	String get entertainment => 'Entertainment';

	/// en: 'General Store'
	String get generalStore => 'General Store';

	/// en: 'Artisan'
	String get artisan => 'Artisan';

	/// en: 'Courier'
	String get courier => 'Courier';

	/// en: 'Temple'
	String get temple => 'Temple';

	/// en: 'Guild Hall'
	String get guildHall => 'Guild Hall';

	/// en: 'Magic Shop'
	String get magicShop => 'Magic Shop';
}

// Path: settlement.establishmentDescriptions
class Translations$settlement$establishmentDescriptions$en {
	Translations$settlement$establishmentDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rent/buy horses, pay for transportation to another area.'
	String get stable => 'Rent/buy horses, pay for transportation to another area.';

	/// en: 'Food, drink, stories, rumors. Great for NPC info and side quests.'
	String get tavern => 'Food, drink, stories, rumors. Great for NPC info and side quests.';

	/// en: 'Spend the night and rest safely. Sometimes combined with Tavern.'
	String get inn => 'Spend the night and rest safely. Sometimes combined with Tavern.';

	/// en: 'Market, bath house, casino, brothel, etc.'
	String get entertainment => 'Market, bath house, casino, brothel, etc.';

	/// en: 'Basics and common items. Stock up on rations and torches.'
	String get generalStore => 'Basics and common items. Stock up on rations and torches.';

	/// en: 'Specialist craftsperson. Better quality, repairs, custom orders.'
	String get artisan => 'Specialist craftsperson. Better quality, repairs, custom orders.';

	/// en: 'Send messages, money, packages. Receive news from other settlements.'
	String get courier => 'Send messages, money, packages. Receive news from other settlements.';

	/// en: 'Pray, receive blessings, remove curses. Library access for history.'
	String get temple => 'Pray, receive blessings, remove curses. Library access for history.';

	/// en: 'Quest distribution, guild services. May offer food and lodging.'
	String get guildHall => 'Quest distribution, guild services. May offer food and lodging.';

	/// en: 'Potions, arcane books, dark secrets, trinkets, artificers.'
	String get magicShop => 'Potions, arcane books, dark secrets, trinkets, artificers.';
}

// Path: settlement.artisans
class Translations$settlement$artisans$en {
	Translations$settlement$artisans$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Artist'
	String get artist => 'Artist';

	/// en: 'Baker'
	String get baker => 'Baker';

	/// en: 'Tailor'
	String get tailor => 'Tailor';

	/// en: 'Tanner'
	String get tanner => 'Tanner';

	/// en: 'Archer'
	String get archer => 'Archer';

	/// en: 'Blacksmith'
	String get blacksmith => 'Blacksmith';

	/// en: 'Carpenter'
	String get carpenter => 'Carpenter';

	/// en: 'Apothecary'
	String get apothecary => 'Apothecary';

	/// en: 'Jeweler'
	String get jeweler => 'Jeweler';

	/// en: 'Scribe'
	String get scribe => 'Scribe';
}

// Path: settlement.artisanDescriptions
class Translations$settlement$artisanDescriptions$en {
	Translations$settlement$artisanDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Painter, calligrapher, cartologist (maps), glassblower.'
	String get artist => 'Painter, calligrapher, cartologist (maps), glassblower.';

	/// en: 'Delicious meals, breads, rations.'
	String get baker => 'Delicious meals, breads, rations.';

	/// en: 'Clothing, costumes, light armor.'
	String get tailor => 'Clothing, costumes, light armor.';

	/// en: 'Leather armor (medium), accessories, saddles.'
	String get tanner => 'Leather armor (medium), accessories, saddles.';

	/// en: 'Bows, bowstrings, arrows, quivers.'
	String get archer => 'Bows, bowstrings, arrows, quivers.';

	/// en: 'Weapons, heavy armor, metal accessories.'
	String get blacksmith => 'Weapons, heavy armor, metal accessories.';

	/// en: 'Wagons, structures, furniture, wood items.'
	String get carpenter => 'Wagons, structures, furniture, wood items.';

	/// en: 'Medicine, herbs, pharmacy. Knowledge of flora.'
	String get apothecary => 'Medicine, herbs, pharmacy. Knowledge of flora.';

	/// en: 'Gems, appraisal, cutting, magic infusion, engravings.'
	String get jeweler => 'Gems, appraisal, cutting, magic infusion, engravings.';

	/// en: 'Formal letters, magical scrolls, legal documents, forgery.'
	String get scribe => 'Formal letters, magical scrolls, legal documents, forgery.';
}

// Path: settlement.news
class Translations$settlement$news$en {
	Translations$settlement$news$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'War'
	String get war => 'War';

	/// en: 'Sickness'
	String get sickness => 'Sickness';

	/// en: 'Natural Disaster'
	String get naturalDisaster => 'Natural Disaster';

	/// en: 'Crime'
	String get crime => 'Crime';

	/// en: 'Succession'
	String get succession => 'Succession';

	/// en: 'Remote Event'
	String get remoteEvent => 'Remote Event';

	/// en: 'Arrival'
	String get arrival => 'Arrival';

	/// en: 'Mail'
	String get mail => 'Mail';

	/// en: 'Sale'
	String get sale => 'Sale';

	/// en: 'Celebration'
	String get celebration => 'Celebration';
}

// Path: settlement.newsDescriptions
class Translations$settlement$newsDescriptions$en {
	Translations$settlement$newsDescriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Battle, civil war, trade war, gang rivalry, shop competition, debate.'
	String get war => 'Battle, civil war, trade war, gang rivalry, shop competition, debate.';

	/// en: 'Plague, celebrity illness, crop fungus, dying trees.'
	String get sickness => 'Plague, celebrity illness, crop fungus, dying trees.';

	/// en: 'Fire, earthquake, flood, tornado.'
	String get naturalDisaster => 'Fire, earthquake, flood, tornado.';

	/// en: 'Assassination, theft, racketeering, smuggling.'
	String get crime => 'Assassination, theft, racketeering, smuggling.';

	/// en: 'Death, term ended, coming of age, election, retirement.'
	String get succession => 'Death, term ended, coming of age, election, retirement.';

	/// en: 'News from far away. Update on a previous Remote Event.'
	String get remoteEvent => 'News from far away. Update on a previous Remote Event.';

	/// en: 'Someone/something is coming. King? Army? Music group? Adventurers?'
	String get arrival => 'Someone/something is coming. King? Army? Music group? Adventurers?';

	/// en: 'You've got mail! Letter or package. Good or bad news?'
	String get mail => 'You\'ve got mail! Letter or package. Good or bad news?';

	/// en: 'Shop or market sale today. Act quick for discount!'
	String get sale => 'Shop or market sale today. Act quick for discount!';

	/// en: 'Festival or event. Holiday? Birthday? Anniversary?'
	String get celebration => 'Festival or event. Holiday? Birthday? Anniversary?';
}

// Path: settlement.settlementTypes
class Translations$settlement$settlementTypes$en {
	Translations$settlement$settlementTypes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Village'
	String get village => 'Village';

	/// en: 'City'
	String get city => 'City';
}

// Path: settlement.detailKinds
class Translations$settlement$detailKinds$en {
	Translations$settlement$detailKinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Establishment'
	String get establishment => 'Establishment';

	/// en: 'Artisan'
	String get artisan => 'Artisan';

	/// en: 'News'
	String get news => 'News';
}

// Path: settlement.countSkews
class Translations$settlement$countSkews$en {
	Translations$settlement$countSkews$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '@- (disadvantage)'
	String get village => '@- (disadvantage)';

	/// en: '@+ (advantage)'
	String get city => '@+ (advantage)';
}

// Path: settlement.results
class Translations$settlement$results$en {
	Translations$settlement$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settlement Name'
	String get nameTitle => 'Settlement Name';

	late final Translations$settlement$results$detailTitles$en detailTitles = Translations$settlement$results$detailTitles$en.internal(_root);

	/// en: 'Establishment Count'
	String get countTitle => 'Establishment Count';

	/// en: '(one) {{n} establishment} (other) {{n} establishments}'
	String count({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} establishment',
		other: '${n} establishments',
	);

	/// en: 'Settlement Establishments'
	String get establishmentsTitle => 'Settlement Establishments';

	/// Joins establishments in a one-line list.
	///
	/// en: ', '
	String get listSeparator => ', ';

	/// en: 'Settlement'
	String get fullTitle => 'Settlement';

	/// One-line settlement: name, one establishment and one news item.
	///
	/// en: '{name} - {establishment} - {news}'
	String fullSummary({required Object name, required Object establishment, required Object news}) => '${name} - ${establishment} - ${news}';

	/// {type} is settlementTypes.village or .city, {establishments} is a list joined with listSeparator.
	///
	/// en: '{type} of {name} Establishments: {establishments} News: {news}'
	String completeSummary({required Object type, required Object name, required Object establishments, required Object news}) => '${type} of ${name}\nEstablishments: ${establishments}\nNews: ${news}';

	/// en: 'Establishment Name'
	String get establishmentNameTitle => 'Establishment Name';

	/// en: 'Settlement Properties'
	String get propertiesTitle => 'Settlement Properties';

	/// Two rolled properties with their intensity, e.g. "Style (Major) + Weight (Minimal)".
	///
	/// en: '{first} + {second}'
	String propertiesSummary({required Object first, required Object second}) => '${first} + ${second}';

	/// en: 'Simple NPC'
	String get simpleNpcTitle => 'Simple NPC';

	/// A generated name and three NPC Action table words.
	///
	/// en: '{name}: {personality}, {need}, {motive}'
	String simpleNpcSummary({required Object name, required Object personality, required Object need, required Object motive}) => '${name}: ${personality}, ${need}, ${motive}';
}

// Path: settlement.display
class Translations$settlement$display$en {
	Translations$settlement$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Shown under a settlement name: the two table rows it was built from.
	///
	/// en: '{prefix} + {suffix}'
	String nameParts({required Object prefix, required Object suffix}) => '${prefix} + ${suffix}';

	/// A property chip, e.g. "Major Style". {intensity} comes from the Details intensity table.
	///
	/// en: '{intensity} {property}'
	String property({required Object intensity, required Object property}) => '${intensity} ${property}';

	/// en: 'Establishments ({count}):'
	String establishmentsHeader({required Object count}) => 'Establishments (${count}):';

	/// en: 'News: {news}'
	String news({required Object news}) => 'News: ${news}';

	/// en: 'Has: {establishment}'
	String has({required Object establishment}) => 'Has: ${establishment}';

	/// Dice used for a simple NPC. {nameDice} and {profileDice} are dice notation like 3d10.
	///
	/// en: 'Name: {nameDice}, Profile: {profileDice}'
	String simpleNpcDice({required Object nameDice, required Object profileDice}) => 'Name: ${nameDice}, Profile: ${profileDice}';
}

// Path: settlement.dialog
class Translations$settlement$dialog$en {
	Translations$settlement$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settlement'
	String get title => 'Settlement';

	/// en: 'Settlements are places to rest, stock up on supplies, collect quests, or chat with NPCs.'
	String get intro => 'Settlements are places to rest, stock up on supplies, collect quests, or chat with NPCs.';

	/// en: 'Generate Settlement'
	String get generateSection => 'Generate Settlement';

	/// en: 'Village'
	String get village => 'Village';

	/// en: 'Smaller, rural'
	String get villageSubtitle => 'Smaller, rural';

	/// Two short lines. Keep the dice notation.
	///
	/// en: '1d6@- count d6 establishments'
	String get villageMechanics => '1d6@- count\nd6 establishments';

	/// en: 'City'
	String get city => 'City';

	/// en: 'Larger, urban'
	String get citySubtitle => 'Larger, urban';

	/// en: '1d6@+ count d10 establishments'
	String get cityMechanics => '1d6@+ count\nd10 establishments';

	/// en: 'Roll'
	String get roll => 'Roll';

	/// en: 'Individual Rolls'
	String get individualSection => 'Individual Rolls';

	/// en: 'Name (2d10)'
	String get name => 'Name (2d10)';

	/// en: 'Also usable for NPC last names'
	String get nameHint => 'Also usable for NPC last names';

	/// en: 'Establishment (d6)'
	String get villageEstablishment => 'Establishment (d6)';

	/// en: 'Village: Stable, Tavern, Inn, Entertainment, General Store, Artisan'
	String get villageEstablishmentHint => 'Village: Stable, Tavern, Inn, Entertainment, General Store, Artisan';

	/// en: 'Establishment (d10)'
	String get cityEstablishment => 'Establishment (d10)';

	/// en: 'City: +Courier, Temple, Guild Hall, Magic Shop'
	String get cityEstablishmentHint => 'City: +Courier, Temple, Guild Hall, Magic Shop';

	/// en: 'Artisan (d10)'
	String get artisan => 'Artisan (d10)';

	/// en: 'Artist, Baker, Tailor, Tanner, Archer, Blacksmith, Carpenter, Apothecary, Jeweler, Scribe'
	String get artisanHint => 'Artist, Baker, Tailor, Tanner, Archer, Blacksmith, Carpenter, Apothecary, Jeweler, Scribe';

	/// en: 'Naming & Description'
	String get namingSection => 'Naming & Description';

	/// en: 'Use Color + Object for establishment names (e.g., "The Crimson Hourglass"). The color helps mark on maps, the object is their emblem.'
	String get namingTip => 'Use Color + Object for establishment names (e.g., "The Crimson Hourglass"). The color helps mark on maps, the object is their emblem.';

	/// en: 'Establishment Name'
	String get establishmentName => 'Establishment Name';

	/// en: 'Color + Object → "The [Color] [Object]"'
	String get establishmentNameHint => 'Color + Object → "The [Color] [Object]"';

	/// en: 'Settlement Properties'
	String get properties => 'Settlement Properties';

	/// en: 'Two properties with intensity (e.g., "Major Style" + "Minimal Weight")'
	String get propertiesHint => 'Two properties with intensity (e.g., "Major Style" + "Minimal Weight")';

	/// en: 'Simple NPC'
	String get simpleNpc => 'Simple NPC';

	/// en: 'Name + Personality + Need + Motive (for establishment owners)'
	String get simpleNpcHint => 'Name + Personality + Need + Motive (for establishment owners)';

	/// en: 'News'
	String get newsSection => 'News';

	/// en: 'Roll when entering a settlement or on "Advance Time" random event. With a Courier, ask for news from other settlements.'
	String get newsTip => 'Roll when entering a settlement or on "Advance Time" random event. With a Courier, ask for news from other settlements.';

	/// en: 'News (d10)'
	String get news => 'News (d10)';

	/// en: 'War, Sickness, Disaster, Crime, Succession, Remote Event, Arrival, Mail, Sale, Celebration'
	String get newsHint => 'War, Sickness, Disaster, Crime, Succession, Remote Event, Arrival, Mail, Sale, Celebration';
}

// Path: treasure.categories
class Translations$treasure$categories$en {
	Translations$treasure$categories$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Trinket'
	String get trinket => 'Trinket';

	/// en: 'Treasure'
	String get treasure => 'Treasure';

	/// en: 'Document'
	String get document => 'Document';

	/// en: 'Accessory'
	String get accessory => 'Accessory';

	/// en: 'Weapon'
	String get weapon => 'Weapon';

	/// en: 'Armor'
	String get armor => 'Armor';
}

// Path: treasure.columns
class Translations$treasure$columns$en {
	Translations$treasure$columns$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Quality'
	String get quality => 'Quality';

	/// en: 'Material'
	String get material => 'Material';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Container'
	String get container => 'Container';

	/// en: 'Contents'
	String get contents => 'Contents';

	/// en: 'Content'
	String get content => 'Content';

	/// en: 'Subject'
	String get subject => 'Subject';
}

// Path: treasure.tables
class Translations$treasure$tables$en {
	Translations$treasure$tables$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Trinket columns, d6 each, rows in roll order. Joined by descriptions.item: "{quality} {material} {type}", e.g. "Worn Silver Charm".
	late final Translations$treasure$tables$trinket$en trinket = Translations$treasure$tables$trinket$en.internal(_root);

	/// Treasure columns, d6 each. Row 1 of containers means "no container": then descriptions.treasureNoContainer is used. Otherwise joined by descriptions.treasure, e.g. "New Satchel full of Art".
	late final Translations$treasure$tables$treasure$en treasure = Translations$treasure$tables$treasure$en.internal(_root);

	/// Document columns, d6 each. Joined by descriptions.document: "{type} {content} {subject}", e.g. "Scroll Arcane History".
	late final Translations$treasure$tables$document$en document = Translations$treasure$tables$document$en.internal(_root);

	/// Accessory columns, d6 each. Joined by descriptions.item, e.g. "Simple Silver Necklace".
	late final Translations$treasure$tables$accessory$en accessory = Translations$treasure$tables$accessory$en.internal(_root);

	/// Weapon columns, d6 each. Joined by descriptions.item, e.g. "Martial Steel Bow".
	late final Translations$treasure$tables$weapon$en weapon = Translations$treasure$tables$weapon$en.internal(_root);

	/// Armor columns, d6 each. Joined by descriptions.item, e.g. "Broken Mithral Arms".
	late final Translations$treasure$tables$armor$en armor = Translations$treasure$tables$armor$en.internal(_root);
}

// Path: treasure.descriptions
class Translations$treasure$descriptions$en {
	Translations$treasure$descriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Trinket, accessory, weapon and armor. Values come from the matching tables. Reorder if your language puts adjectives after nouns.
	///
	/// en: '{quality} {material} {type}'
	String item({required Object quality, required Object material, required Object type}) => '${quality} ${material} ${type}';

	/// Treasure with a container, e.g. "New Satchel full of Art".
	///
	/// en: '{quality} {container} full of {contents}'
	String treasure({required Object quality, required Object container, required Object contents}) => '${quality} ${container} full of ${contents}';

	/// Treasure without a container, e.g. "Dusty Gold Coins".
	///
	/// en: '{quality} {contents}'
	String treasureNoContainer({required Object quality, required Object contents}) => '${quality} ${contents}';

	/// Document: its type, content and subject, e.g. "Scroll Arcane History".
	///
	/// en: '{type} {content} {subject}'
	String document({required Object type, required Object content, required Object subject}) => '${type} ${content} ${subject}';
}

// Path: treasure.results
class Translations$treasure$results$en {
	Translations$treasure$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Item Creation'
	String get itemCreationTitle => 'Item Creation';

	/// First line of an item creation result, e.g. "Accessory: Simple Silver Necklace".
	///
	/// en: '{category}: {item}'
	String itemLine({required Object category, required Object item}) => '${category}: ${item}';

	/// One rolled property of a created item, as a bullet line.
	///
	/// en: '• {property}'
	String propertyLine({required Object property}) => '• ${property}';

	/// Optional rolled color of a created item, as a bullet line.
	///
	/// en: '• Color: {color}'
	String colorLine({required Object color}) => '• Color: ${color}';

	/// One rolled column with its die, e.g. "Quality: Fine (4)".
	///
	/// en: '{label}: {value} ({roll})'
	String rollDetail({required Object label, required Object value, required Object roll}) => '${label}: ${value} (${roll})';
}

// Path: treasure.display
class Translations$treasure$display$en {
	Translations$treasure$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Properties'
	String get properties => 'Properties';

	/// A rolled property with its intensity, e.g. "Major Value".
	///
	/// en: '{intensity} {property}'
	String property({required Object intensity, required Object property}) => '${intensity} ${property}';
}

// Path: treasure.dialog
class Translations$treasure$dialog$en {
	Translations$treasure$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Treasure'
	String get title => 'Treasure';

	/// en: 'Item Creation Procedure:'
	String get procedureTitle => 'Item Creation Procedure:';

	/// Three numbered steps, one per line. Keep the dice notation.
	///
	/// en: '1. Roll 4d6 on Object/Treasure table 2. Roll two properties (1d10+1d6 each) 3. Optionally roll color for appearance/elemental'
	String get procedureSteps => '1. Roll 4d6 on Object/Treasure table\n2. Roll two properties (1d10+1d6 each)\n3. Optionally roll color for appearance/elemental';

	/// en: 'Include Color (appearance/elemental)'
	String get includeColor => 'Include Color (appearance/elemental)';

	/// en: 'Create Full Item'
	String get createFullItem => 'Create Full Item';

	/// What "Create Full Item" rolls. {skew} is empty, " @+" or " @-".
	///
	/// en: '4d6 + 2 Properties{skew}'
	String fullItemFormula({required Object skew}) => '4d6 + 2 Properties${skew}';

	/// en: '4d6 + 2 Properties + Color{skew}'
	String fullItemFormulaWithColor({required Object skew}) => '4d6 + 2 Properties + Color${skew}';

	/// en: 'Skew:'
	String get skew => 'Skew:';

	/// en: '@+ = Better, @- = Worse'
	String get skewHint => '@+ = Better, @- = Worse';

	/// en: 'None'
	String get skewNone => 'None';

	/// Skew chips. Keep the @+ and @- symbols.
	///
	/// en: '@- Worse'
	String get skewWorse => '@- Worse';

	/// en: '@+ Better'
	String get skewBetter => '@+ Better';

	/// en: 'Roll 4d6'
	String get roll4d6 => 'Roll 4d6';

	/// en: 'Random Treasure (4d6)'
	String get randomTreasure => 'Random Treasure (4d6)';

	/// {skew} is empty, " @+" or " @-".
	///
	/// en: 'Category + Properties{skew}'
	String randomTreasureHint({required Object skew}) => 'Category + Properties${skew}';

	/// en: 'By Category (3d6)'
	String get byCategory => 'By Category (3d6)';

	/// en: 'Pick a specific category and roll 3d6 for properties:'
	String get byCategoryHint => 'Pick a specific category and roll 3d6 for properties:';

	/// Column names a category card rolls, e.g. "Quality + Material + Type".
	///
	/// en: '{first} + {second} + {third}'
	String categoryColumns({required Object first, required Object second, required Object third}) => '${first} + ${second} + ${third}';

	/// en: 'Examples'
	String get examples => 'Examples';

	/// en: 'Basic 4d6:'
	String get basicExamplesTitle => 'Basic 4d6:';

	/// Example rolls, one per line. Keep the dice values before the colon.
	///
	/// en: '2,5,4,2: New satchel full of art. 6,1,5,3: Broken Mithral gloves. 4,4,1,1: Fine wooden headpiece (crown).'
	String get basicExamples => '2,5,4,2: New satchel full of art.\n6,1,5,3: Broken Mithral gloves.\n4,4,1,1: Fine wooden headpiece (crown).';

	/// en: 'Full Item Creation:'
	String get fullExamplesTitle => 'Full Item Creation:';

	/// Example of the full procedure, one step per line. Keep the dice values and the indentation.
	///
	/// en: '4,3,4,5 → "Accessory: Simple Silver Necklace" Property: 9,5 → Major Value Property: 5,4 → Moderate Power (A normal-looking necklace that grants power!)'
	String get fullExamples => '4,3,4,5 → "Accessory: Simple Silver Necklace"\n  Property: 9,5 → Major Value\n  Property: 5,4 → Moderate Power\n(A normal-looking necklace that grants power!)';
}

// Path: wilderness.encounters
class Translations$wilderness$encounters$en {
	Translations$wilderness$encounters$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Natural Hazard'
	String get naturalHazard => 'Natural Hazard';

	/// en: 'Monster'
	String get monster => 'Monster';

	/// en: 'Weather'
	String get weather => 'Weather';

	/// en: 'Challenge'
	String get challenge => 'Challenge';

	/// en: 'Dungeon'
	String get dungeon => 'Dungeon';

	/// en: 'River/Road'
	String get riverRoad => 'River/Road';

	/// en: 'Feature'
	String get feature => 'Feature';

	/// en: 'Settlement/Camp'
	String get settlementCamp => 'Settlement/Camp';

	/// en: 'Advance Plot'
	String get advancePlot => 'Advance Plot';

	/// en: 'Destination/Lost'
	String get destinationLost => 'Destination/Lost';
}

// Path: wilderness.results
class Translations$wilderness$results$en {
	Translations$wilderness$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Wilderness Area'
	String get areaTitle => 'Wilderness Area';

	/// en: 'Wilderness Transition'
	String get transitionTitle => 'Wilderness Transition';

	/// en: 'Set Wilderness Position'
	String get positionSetTitle => 'Set Wilderness Position';

	/// en: 'Wilderness Encounter'
	String get encounterTitle => 'Wilderness Encounter';

	/// en: 'Weather'
	String get weatherTitle => 'Weather';

	/// en: 'Monster Level'
	String get monsterLevelTitle => 'Monster Level';

	/// {modifier} is a number, {advantage} is a dice symbol (+, - or 0). Keep the +/@ notation.
	///
	/// en: 'Level {level} (+{modifier}@{advantage})'
	String monsterLevel({required Object level, required Object modifier, required Object advantage}) => 'Level ${level} (+${modifier}@${advantage})';

	/// A wilderness area with its weather modifier, e.g. "Tropical Grassland (+3)".
	///
	/// en: '{area} (+{modifier})'
	String areaWithModifier({required Object area, required Object modifier}) => '${area} (+${modifier})';
}

// Path: wilderness.followUp
class Translations$wilderness$followUp$en {
	Translations$wilderness$followUp$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Physical and mental challenge with their difficulty classes. Keep "DC" unless your language has a standard abbreviation.
	///
	/// en: '{physical} DC{physicalDc} / {mental} DC{mentalDc}'
	String challenge({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} DC${physicalDc} / ${mental} DC${mentalDc}';
}

// Path: wilderness.display
class Translations$wilderness$display$en {
	Translations$wilderness$display$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Uppercase badges on result cards. Keep them short.
	///
	/// en: 'POSITION SET'
	String get positionSet => 'POSITION SET';

	/// en: 'TRANSITION'
	String get transition => 'TRANSITION';

	/// en: 'INITIALIZE'
	String get initialize => 'INITIALIZE';

	/// en: 'ENCOUNTER'
	String get encounter => 'ENCOUNTER';

	/// en: 'LOST'
	String get lost => 'LOST';

	/// en: 'Now Lost!'
	String get nowLost => 'Now Lost!';

	/// en: 'Found!'
	String get found => 'Found!';

	/// en: 'Boss: {name}'
	String boss({required Object name}) => 'Boss: ${name}';

	/// Shown under old encounters saved without their follow-up roll.
	late final Translations$wilderness$display$followUpHint$en followUpHint = Translations$wilderness$display$followUpHint$en.internal(_root);
}

// Path: wilderness.dialog
class Translations$wilderness$dialog$en {
	Translations$wilderness$dialog$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Wilderness'
	String get title => 'Wilderness';

	/// en: 'Reset Wilderness?'
	String get resetTitle => 'Reset Wilderness?';

	/// en: 'This will clear the current wilderness state. You will need to initialize a new starting area.'
	String get resetMessage => 'This will clear the current wilderness state. You will need to initialize a new starting area.';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Wilderness state reset'
	String get resetDone => 'Wilderness state reset';

	/// en: 'Environment'
	String get environment => 'Environment';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Initialize Random Area'
	String get initializeRandom => 'Initialize Random Area';

	/// en: 'Start in a random environment (1d10 + 1dF)'
	String get initializeRandomHint => 'Start in a random environment (1d10 + 1dF)';

	/// en: 'Hide Picker'
	String get hidePicker => 'Hide Picker';

	/// en: 'Set Known Position...'
	String get setKnownPosition => 'Set Known Position...';

	/// en: 'Start from an existing location'
	String get setKnownPositionHint => 'Start from an existing location';

	/// en: 'Transition to Next Area'
	String get transition => 'Transition to Next Area';

	/// en: 'Move to adjacent area (2dF env + 1dF type)'
	String get transitionHint => 'Move to adjacent area (2dF env + 1dF type)';

	/// en: 'Change Position...'
	String get changePosition => 'Change Position...';

	/// en: 'Set to a different location'
	String get changePositionHint => 'Set to a different location';

	/// en: 'Set Position'
	String get setPosition => 'Set Position';

	/// en: 'Encounters'
	String get encounters => 'Encounters';

	/// en: 'Dangerous'
	String get dangerous => 'Dangerous';

	/// en: 'Disadvantage'
	String get disadvantage => 'Disadvantage';

	/// en: 'Map/Guide'
	String get mapGuide => 'Map/Guide';

	/// en: 'Advantage'
	String get advantage => 'Advantage';

	/// en: 'Roll Encounter'
	String get rollEncounter => 'Roll Encounter';

	/// dice is a formula like d10 or d6@-
	///
	/// en: 'What happens? ({dice})'
	String rollEncounterHint({required Object dice}) => 'What happens? (${dice})';

	/// en: 'LOST - using d6 for encounters'
	String get lostBanner => 'LOST - using d6 for encounters';

	/// en: 'No longer lost - using d10'
	String get foundDone => 'No longer lost - using d10';

	/// en: 'Mark Found'
	String get markFound => 'Mark Found';

	/// en: 'LOST'
	String get lost => 'LOST';

	/// en: 'Weather'
	String get weather => 'Weather';

	/// en: 'Hazard'
	String get hazard => 'Hazard';

	/// en: 'Feature'
	String get feature => 'Feature';

	/// en: 'Monster Level'
	String get monsterLevel => 'Monster Level';

	/// en: 'Roll Monster Level'
	String get rollMonsterLevel => 'Roll Monster Level';

	/// en: 'Based on {environment} ({formula})'
	String rollMonsterLevelHint({required Object environment, required Object formula}) => 'Based on ${environment} (${formula})';

	/// en: '1d6+modifier with advantage/disadvantage'
	String get rollMonsterLevelDefaultHint => '1d6+modifier with advantage/disadvantage';
}

// Path: challenge.dialog.scenarios
class Translations$challenge$dialog$scenarios$en {
	Translations$challenge$dialog$scenarios$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Capture an elusive creature'
	String get elusiveCreature => 'Capture an elusive creature';

	/// en: 'Communicate with natives'
	String get natives => 'Communicate with natives';

	/// en: 'Display martial arts/tai chi'
	String get martialArts => 'Display martial arts/tai chi';
}

// Path: conversation.dialog.favor
class Translations$conversation$dialog$favor$en {
	Translations$conversation$dialog$favor$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Strongly Opposed'
	String get stronglyOpposed => 'Strongly Opposed';

	/// en: 'Hesitant'
	String get hesitant => 'Hesitant';

	/// en: 'Neutral / Questioning'
	String get neutralQuestioning => 'Neutral / Questioning';

	/// en: 'Cautious Support'
	String get cautiousSupport => 'Cautious Support';

	/// en: 'Strongly In Favor'
	String get stronglyInFavor => 'Strongly In Favor';
}

// Path: details.guidance.texts
class Translations$details$guidance$texts$en {
	Translations$details$guidance$texts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$details$guidance$texts$negativeEmotion$en negativeEmotion = Translations$details$guidance$texts$negativeEmotion$en.internal(_root);
	late final Translations$details$guidance$texts$disfavorsPc$en disfavorsPc = Translations$details$guidance$texts$disfavorsPc$en.internal(_root);
	late final Translations$details$guidance$texts$disfavorsThread$en disfavorsThread = Translations$details$guidance$texts$disfavorsThread$en.internal(_root);
	late final Translations$details$guidance$texts$disfavorsNpc$en disfavorsNpc = Translations$details$guidance$texts$disfavorsNpc$en.internal(_root);
	late final Translations$details$guidance$texts$history$en history = Translations$details$guidance$texts$history$en.internal(_root);
	late final Translations$details$guidance$texts$property$en property = Translations$details$guidance$texts$property$en.internal(_root);
	late final Translations$details$guidance$texts$favorsNpc$en favorsNpc = Translations$details$guidance$texts$favorsNpc$en.internal(_root);
	late final Translations$details$guidance$texts$favorsThread$en favorsThread = Translations$details$guidance$texts$favorsThread$en.internal(_root);
	late final Translations$details$guidance$texts$favorsPc$en favorsPc = Translations$details$guidance$texts$favorsPc$en.internal(_root);
	late final Translations$details$guidance$texts$positiveEmotion$en positiveEmotion = Translations$details$guidance$texts$positiveEmotion$en.internal(_root);
}

// Path: details.guidance.followUpRolls
class Translations$details$guidance$followUpRolls$en {
	Translations$details$guidance$followUpRolls$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll on your Thread list'
	String get thread => 'Roll on your Thread list';

	/// en: 'Roll on your Character list'
	String get npc => 'Roll on your Character list';

	/// en: 'Roll History (d10)'
	String get history => 'Roll History (d10)';

	/// en: 'Roll Property (d10 + d6)'
	String get property => 'Roll Property (d10 + d6)';
}

// Path: details.guidance.skewNotes
class Translations$details$guidance$skewNotes$en {
	Translations$details$guidance$skewNotes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Use the Immersion table's "and it causes" column for emotion ideas.'
	String get emotion => 'Use the Immersion table\'s "and it causes" column for emotion ideas.';

	/// en: 'Advantage → More recent. Disadvantage → Further in the past.'
	String get history => 'Advantage → More recent. Disadvantage → Further in the past.';
}

// Path: dice.dialog.subtitle
class Translations$dice$dialog$subtitle$en {
	Translations$dice$dialog$subtitle$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Standard polyhedral dice'
	String get standard => 'Standard polyhedral dice';

	/// en: 'Fate dice for oracle checks'
	String get fate => 'Fate dice for oracle checks';

	/// en: 'Ironsworn/Starforged dice'
	String get ironsworn => 'Ironsworn/Starforged dice';
}

// Path: dice.dialog.modes
class Translations$dice$dialog$modes$en {
	Translations$dice$dialog$modes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Standard'
	String get standard => 'Standard';

	/// en: 'Fate'
	String get fate => 'Fate';

	/// en: 'Ironsworn'
	String get ironsworn => 'Ironsworn';
}

// Path: dice.dialog.standardPresets
class Translations$dice$dialog$standardPresets$en {
	Translations$dice$dialog$standardPresets$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Oracle, simple checks'
	String get d6 => 'Oracle, simple checks';

	/// en: 'PbtA, reaction rolls'
	String get twoD6 => 'PbtA, reaction rolls';

	/// en: 'Half-tables, icons row'
	String get d10 => 'Half-tables, icons row';

	/// en: 'Table lookups'
	String get d100 => 'Table lookups';

	/// en: 'D&D 5e checks'
	String get d20 => 'D&D 5e checks';

	/// en: 'Stat generation'
	String get threeD6 => 'Stat generation';
}

// Path: dice.dialog.fatePresets
class Translations$dice$dialog$fatePresets$en {
	Translations$dice$dialog$fatePresets$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fate Check (Juice)'
	String get twoDF => 'Fate Check (Juice)';

	/// en: 'Fate Core/Accelerated'
	String get fourDF => 'Fate Core/Accelerated';

	/// en: 'Single Fate die'
	String get oneDF => 'Single Fate die';
}

// Path: dungeon.results.twoPassTitle
class Translations$dungeon$results$twoPassTitle$en {
	Translations$dungeon$results$twoPassTitle$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Two-Pass Map (1d10@+ until 1st doubles)'
	String get beforeDoubles => 'Two-Pass Map (1d10@+ until 1st doubles)';

	/// en: 'Two-Pass Map (1d10@- after 1st doubles)'
	String get afterDoubles => 'Two-Pass Map (1d10@- after 1st doubles)';

	/// en: 'Two-Pass Map (2nd DOUBLES - STOP!)'
	String get stop => 'Two-Pass Map (2nd DOUBLES - STOP!)';
}

// Path: dungeon.dialog.status
class Translations$dungeon$dialog$status$en {
	Translations$dungeon$dialog$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '1d10@- (after 1st doubles)'
	String get twoPassAfterDoubles => '1d10@- (after 1st doubles)';

	/// en: '1d10@+ (until 1st doubles)'
	String get twoPassBeforeDoubles => '1d10@+ (until 1st doubles)';

	/// en: '1d10@- Entering (until doubles)'
	String get entering => '1d10@- Entering (until doubles)';

	/// en: '1d10@+ Exploring (after doubles)'
	String get exploring => '1d10@+ Exploring (after doubles)';
}

// Path: expectationCheck.outcomes.labels
class Translations$expectationCheck$outcomes$labels$en {
	Translations$expectationCheck$outcomes$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expected (Intensified)'
	String get expectedIntensified => 'Expected (Intensified)';

	/// en: 'Expected'
	String get expected => 'Expected';

	/// en: 'Next Most Expected'
	String get nextMostExpected => 'Next Most Expected';

	/// en: 'Favorable'
	String get favorable => 'Favorable';

	/// en: 'Modified Idea'
	String get modifiedIdea => 'Modified Idea';

	/// en: 'Unfavorable'
	String get unfavorable => 'Unfavorable';

	/// en: 'Opposite'
	String get opposite => 'Opposite';

	/// en: 'Opposite (Intensified)'
	String get oppositeIntensified => 'Opposite (Intensified)';
}

// Path: expectationCheck.outcomes.descriptions
class Translations$expectationCheck$outcomes$descriptions$en {
	Translations$expectationCheck$outcomes$descriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your expectation is completely correct, with emphasis!'
	String get expectedIntensified => 'Your expectation is completely correct, with emphasis!';

	/// en: 'Your expectation is correct.'
	String get expected => 'Your expectation is correct.';

	/// en: 'Not your first expectation, but your second choice occurs.'
	String get nextMostExpected => 'Not your first expectation, but your second choice occurs.';

	/// en: 'Your expectation is modified in a way that HELPS your character.'
	String get favorable => 'Your expectation is modified in a way that HELPS your character.';

	/// en: 'Your expectation is altered by the Modifier + Idea below. Use them to twist what you expected.'
	String get modifiedIdea => 'Your expectation is altered by the Modifier + Idea below. Use them to twist what you expected.';

	/// en: 'Your expectation is modified in a way that HURTS your character.'
	String get unfavorable => 'Your expectation is modified in a way that HURTS your character.';

	/// en: 'The opposite of your expectation occurs.'
	String get opposite => 'The opposite of your expectation occurs.';

	/// en: 'The opposite of your expectation occurs, with emphasis!'
	String get oppositeIntensified => 'The opposite of your expectation occurs, with emphasis!';
}

// Path: expectationCheck.outcomes.npcBehavior
class Translations$expectationCheck$outcomes$npcBehavior$en {
	Translations$expectationCheck$outcomes$npcBehavior$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'NPC does exactly what you expected, emphatically!'
	String get expectedIntensified => 'NPC does exactly what you expected, emphatically!';

	/// en: 'NPC does what you expected.'
	String get expected => 'NPC does what you expected.';

	/// en: 'NPC does your second-most-likely expectation.'
	String get nextMostExpected => 'NPC does your second-most-likely expectation.';

	/// en: 'NPC behavior benefits you more than expected.'
	String get favorable => 'NPC behavior benefits you more than expected.';

	/// en: 'The NPC's action is inspired by the Modifier + Idea. How does it twist their behavior?'
	String get modifiedIdea => 'The NPC\'s action is inspired by the Modifier + Idea. How does it twist their behavior?';

	/// en: 'NPC behavior is less helpful than expected.'
	String get unfavorable => 'NPC behavior is less helpful than expected.';

	/// en: 'NPC does the opposite of what you expected.'
	String get opposite => 'NPC does the opposite of what you expected.';

	/// en: 'NPC does the opposite of what you expected, emphatically!'
	String get oppositeIntensified => 'NPC does the opposite of what you expected, emphatically!';
}

// Path: expectationCheck.outcomes.guidance
class Translations$expectationCheck$outcomes$guidance$en {
	Translations$expectationCheck$outcomes$guidance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your expectation is mostly correct, but with a twist that benefits you.'
	String get favorable => 'Your expectation is mostly correct, but with a twist that benefits you.';

	/// en: 'Your expectation is mostly correct, but with a twist that creates difficulty.'
	String get unfavorable => 'Your expectation is mostly correct, but with a twist that creates difficulty.';

	/// en: 'Something unexpected. Let these words inspire how your expectation twists.'
	String get modifiedIdea => 'Something unexpected. Let these words inspire how your expectation twists.';
}

// Path: expectationCheck.dialog.chips
class Translations$expectationCheck$dialog$chips$en {
	Translations$expectationCheck$dialog$chips$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expected!'
	String get expectedIntensified => 'Expected!';

	/// en: 'Expected'
	String get expected => 'Expected';

	/// en: 'Next Most'
	String get nextMost => 'Next Most';

	/// en: 'Favorable*'
	String get favorable => 'Favorable*';

	/// en: 'Unfavorable*'
	String get unfavorable => 'Unfavorable*';

	/// en: 'Mod+Idea*'
	String get modifiedIdea => 'Mod+Idea*';

	/// en: 'Opposite'
	String get opposite => 'Opposite';

	/// en: 'Opposite!'
	String get oppositeIntensified => 'Opposite!';
}

// Path: expectationCheck.dialog.tooltips
class Translations$expectationCheck$dialog$tooltips$en {
	Translations$expectationCheck$dialog$tooltips$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'HELPS your character's situation. Ask: What modification benefits them?'
	String get favorable => 'HELPS your character\'s situation.\nAsk: What modification benefits them?';

	/// en: 'HURTS your character's situation. Ask: What modification works against them?'
	String get unfavorable => 'HURTS your character\'s situation.\nAsk: What modification works against them?';

	/// en: 'Twist your expectation using the auto-rolled Modifier + Idea pair.'
	String get modifiedIdea => 'Twist your expectation using the\nauto-rolled Modifier + Idea pair.';
}

// Path: fateCheck.outcomes.labels
class Translations$fateCheck$outcomes$labels$en {
	Translations$fateCheck$outcomes$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No, and...'
	String get noAnd => 'No, and...';

	/// en: 'No, because...'
	String get noBecause => 'No, because...';

	/// en: 'No'
	String get no => 'No';

	/// en: 'No, but...'
	String get noBut => 'No, but...';

	/// en: 'Unfavorable'
	String get unfavorable => 'Unfavorable';

	/// en: 'Favorable'
	String get favorable => 'Favorable';

	/// en: 'Yes, but...'
	String get yesBut => 'Yes, but...';

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'Yes, because...'
	String get yesBecause => 'Yes, because...';

	/// en: 'Yes, and...'
	String get yesAnd => 'Yes, and...';
}

// Path: fateCheck.outcomes.descriptions
class Translations$fateCheck$outcomes$descriptions$en {
	Translations$fateCheck$outcomes$descriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Strong No - with additional negative consequence'
	String get noAnd => 'Strong No - with additional negative consequence';

	/// en: 'No - discover WHY using the Intensity to scale the reason'
	String get noBecause => 'No - discover WHY using the Intensity to scale the reason';

	/// en: 'Plain No answer (Likely/Unlikely mode)'
	String get no => 'Plain No answer (Likely/Unlikely mode)';

	/// en: 'No - but with a silver lining'
	String get noBut => 'No - but with a silver lining';

	/// en: 'The answer is whatever outcome would HURT your character most in this situation'
	String get unfavorable => 'The answer is whatever outcome would HURT your character most in this situation';

	/// en: 'The answer is whatever outcome would HELP your character most in this situation'
	String get favorable => 'The answer is whatever outcome would HELP your character most in this situation';

	/// en: 'Yes - but with a complication'
	String get yesBut => 'Yes - but with a complication';

	/// en: 'Plain Yes answer (Likely/Unlikely mode)'
	String get yes => 'Plain Yes answer (Likely/Unlikely mode)';

	/// en: 'Yes - discover WHY using the Intensity to scale the reason'
	String get yesBecause => 'Yes - discover WHY using the Intensity to scale the reason';

	/// en: 'Strong Yes - with additional benefit'
	String get yesAnd => 'Strong Yes - with additional benefit';
}

// Path: fateCheck.outcomes.guidance
class Translations$fateCheck$outcomes$guidance$en {
	Translations$fateCheck$outcomes$guidance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Consider your character's current goal. What answer would help them succeed?'
	String get favorable => 'Consider your character\'s current goal. What answer would help them succeed?';

	/// en: 'Consider your character's current goal. What answer would create the most difficulty?'
	String get unfavorable => 'Consider your character\'s current goal. What answer would create the most difficulty?';

	/// en: 'Yes! Now use the Intensity to craft a reason WHY. Higher = more significant reason.'
	String get yesBecause => 'Yes! Now use the Intensity to craft a reason WHY. Higher = more significant reason.';

	/// en: 'No. Now use the Intensity to craft a reason WHY. Higher = more significant reason.'
	String get noBecause => 'No. Now use the Intensity to craft a reason WHY. Higher = more significant reason.';
}

// Path: fateCheck.outcomes.examples
class Translations$fateCheck$outcomes$examples$en {
	Translations$fateCheck$outcomes$examples$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get favorable => [
		'Looking for someone? → "No, not busy" (easy to spot them)',
		'Trying to hide? → "Yes, busy" (easier to blend in)',
	];
	List<String> get unfavorable => [
		'Looking for someone? → "Yes, busy" (hard to find them)',
		'Trying to hide? → "No, not busy" (you stand out)',
	];
	List<String> get yesBecause => [
		'Minor (1-2): "Yes, busier than usual - birthday party"',
		'Major (5-6): "Yes, packed tight - popular band playing!"',
	];
	List<String> get noBecause => [
		'Minor (1-2): "No, quieter than normal - slow afternoon"',
		'Major (5-6): "No, completely empty - everyone fled town"',
	];
}

// Path: fateCheck.triggers.labels
class Translations$fateCheck$triggers$labels$en {
	Translations$fateCheck$triggers$labels$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Random Event!'
	String get randomEvent => 'Random Event!';

	/// en: 'Invalid Assumption!'
	String get invalidAssumption => 'Invalid Assumption!';
}

// Path: fateCheck.triggers.descriptions
class Translations$fateCheck$triggers$descriptions$en {
	Translations$fateCheck$triggers$descriptions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Something unexpected happens. See the auto-rolled Random Event below.'
	String get randomEvent => 'Something unexpected happens. See the auto-rolled Random Event below.';

	/// en: 'Something about your question was built on a false assumption. Re-examine what you thought was true.'
	String get invalidAssumption => 'Something about your question was built on a false assumption. Re-examine what you thought was true.';
}

// Path: fateCheck.dialog.reference
class Translations$fateCheck$dialog$reference$en {
	Translations$fateCheck$dialog$reference$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Yes And'
	String get yesAnd => 'Yes And';

	/// en: 'Yes Because*'
	String get yesBecause => 'Yes Because*';

	/// en: 'Yes But'
	String get yesBut => 'Yes But';

	/// en: 'Favorable*'
	String get favorable => 'Favorable*';

	/// en: 'Random Event'
	String get randomEvent => 'Random Event';

	/// en: 'Invalid*'
	String get invalid => 'Invalid*';

	/// en: 'Unfavorable*'
	String get unfavorable => 'Unfavorable*';

	/// en: 'No But'
	String get noBut => 'No But';

	/// en: 'No Because*'
	String get noBecause => 'No Because*';

	/// en: 'No And'
	String get noAnd => 'No And';
}

// Path: fateCheck.dialog.tooltips
class Translations$fateCheck$dialog$tooltips$en {
	Translations$fateCheck$dialog$tooltips$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Use Intensity to scale the reason WHY'
	String get because => 'Use Intensity to scale the reason WHY';

	/// en: 'Answer = what HELPS your character'
	String get favorable => 'Answer = what HELPS your character';

	/// en: 'Your question has a false assumption'
	String get invalid => 'Your question has a false assumption';

	/// en: 'Answer = what HURTS your character'
	String get unfavorable => 'Answer = what HURTS your character';
}

// Path: home.history.details
class Translations$home$history$details$en {
	Translations$home$history$details$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// Bottom sheet with roll details, opened by tapping a history card
	///
	/// en: 'Dice: {dice}'
	String dice({required Object dice}) => 'Dice: ${dice}';

	/// Sum of all dice
	///
	/// en: 'Total: {total}'
	String total({required Object total}) => 'Total: ${total}';

	/// en: 'Result: {result}'
	String result({required Object result}) => 'Result: ${result}';

	/// time is the clock time, like 14:05:09
	///
	/// en: 'Rolled at {time}'
	String rolledAt({required Object time}) => 'Rolled at ${time}';

	/// Button for wilderness rolls: makes this area the party's current position
	///
	/// en: 'Set as Current Position'
	String get setPosition => 'Set as Current Position';

	/// Snackbar after the Set as Current Position button. position is the wilderness area, like Forest
	///
	/// en: '📍 Set position: {position}'
	String positionSet({required Object position}) => '📍 Set position: ${position}';
}

// Path: ironsworn.results.answers
class Translations$ironsworn$results$answers$en {
	Translations$ironsworn$results$answers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'No'
	String get no => 'No';

	/// en: 'Yes! (Extreme/Twist)'
	String get extremeYes => 'Yes! (Extreme/Twist)';

	/// en: 'No! (Extreme/Twist)'
	String get extremeNo => 'No! (Extreme/Twist)';
}

// Path: ironsworn.dialog.rollKinds
class Translations$ironsworn$dialog$rollKinds$en {
	Translations$ironsworn$dialog$rollKinds$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Action'
	String get action => 'Action';

	/// en: 'Progress'
	String get progress => 'Progress';

	/// en: 'Oracle'
	String get oracle => 'Oracle';

	/// en: 'Yes/No'
	String get yesNo => 'Yes/No';

	/// en: 'Cursed'
	String get cursed => 'Cursed';
}

// Path: ironsworn.dialog.rollKindHints
class Translations$ironsworn$dialog$rollKindHints$en {
	Translations$ironsworn$dialog$rollKindHints$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '1d6 + stat vs 2d10'
	String get action => '1d6 + stat vs 2d10';

	/// en: 'Progress vs 2d10'
	String get progress => 'Progress vs 2d10';

	/// en: 'd6/d20/d100 lookup'
	String get oracle => 'd6/d20/d100 lookup';

	/// en: 'Ask the Oracle'
	String get yesNo => 'Ask the Oracle';

	/// en: 'Sundered Isles d10'
	String get cursed => 'Sundered Isles d10';
}

// Path: ironsworn.dialog.oracleDice
class Translations$ironsworn$dialog$oracleDice$en {
	Translations$ironsworn$dialog$oracleDice$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Simple oracles'
	String get d6 => 'Simple oracles';

	/// en: 'Character oracles'
	String get d20 => 'Character oracles';

	/// en: 'Standard oracles'
	String get d100 => 'Standard oracles';
}

// Path: ironsworn.dialog.preview
class Translations$ironsworn$dialog$preview$en {
	Translations$ironsworn$dialog$preview$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{dice} vs 2d10'
	String action({required Object dice}) => '${dice} vs 2d10';

	/// en: '{dice} vs 2d10 (M:{momentum})'
	String actionWithMomentum({required Object dice, required Object momentum}) => '${dice} vs 2d10 (M:${momentum})';

	/// en: '{progress} vs 2d10'
	String progress({required Object progress}) => '${progress} vs 2d10';

	/// en: 'd100 {odds}'
	String yesNo({required Object odds}) => 'd100 ${odds}';

	/// en: 'd100 + Cursed d10'
	String get cursed => 'd100 + Cursed d10';
}

// Path: nextScene.alterExamples.alterAdd
class Translations$nextScene$alterExamples$alterAdd$en {
	Translations$nextScene$alterExamples$alterAdd$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$nextScene$alterExamples$alterAdd$ally$en ally = Translations$nextScene$alterExamples$alterAdd$ally$en.internal(_root);
	late final Translations$nextScene$alterExamples$alterAdd$enemy$en enemy = Translations$nextScene$alterExamples$alterAdd$enemy$en.internal(_root);
	late final Translations$nextScene$alterExamples$alterAdd$environment$en environment = Translations$nextScene$alterExamples$alterAdd$environment$en.internal(_root);
}

// Path: nextScene.alterExamples.alterRemove
class Translations$nextScene$alterExamples$alterRemove$en {
	Translations$nextScene$alterExamples$alterRemove$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$nextScene$alterExamples$alterRemove$environmentArctic$en environmentArctic = Translations$nextScene$alterExamples$alterRemove$environmentArctic$en.internal(_root);
	late final Translations$nextScene$alterExamples$alterRemove$enemy$en enemy = Translations$nextScene$alterExamples$alterRemove$enemy$en.internal(_root);
	late final Translations$nextScene$alterExamples$alterRemove$community$en community = Translations$nextScene$alterExamples$alterRemove$community$en.internal(_root);
}

// Path: nextScene.dialog.exampleTypes
class Translations$nextScene$dialog$exampleTypes$en {
	Translations$nextScene$dialog$exampleTypes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Normal'
	String get normal => 'Normal';

	/// en: 'Alter+'
	String get alterAdd => 'Alter+';

	/// en: 'Alter−'
	String get alterRemove => 'Alter−';

	/// en: 'Int (+)'
	String get interruptFavorable => 'Int (+)';

	/// en: 'Int (−)'
	String get interruptUnfavorable => 'Int (−)';
}

// Path: nextScene.dialog.exampleResults
class Translations$nextScene$dialog$exampleResults$en {
	Translations$nextScene$dialog$exampleResults$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Wake up as expected.'
	String get normal => 'Wake up as expected.';

	/// en: '"Ally" → Friend knocks on door.'
	String get alterAdd => '"Ally" → Friend knocks on door.';

	/// en: '"Arctic" → Hot, stalls closed.'
	String get alterRemove => '"Arctic" → Hot, stalls closed.';

	/// en: '"Reinforcements" → Sheriff catches thief.'
	String get interruptFavorable => '"Reinforcements" → Sheriff catches thief.';

	/// en: '"Battle" → Assassin visits!'
	String get interruptUnfavorable => '"Battle" → Assassin visits!';
}

// Path: npcAction.dialog.modes
class Translations$npcAction$dialog$modes$en {
	Translations$npcAction$dialog$modes$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'passive'
	String get passive => 'passive';

	/// en: 'active'
	String get active => 'active';

	/// en: 'defensive'
	String get defensive => 'defensive';

	/// en: 'offensive'
	String get offensive => 'offensive';
}

// Path: randomEvent.actionHints.advanceTime
class Translations$randomEvent$actionHints$advanceTime$en {
	Translations$randomEvent$actionHints$advanceTime$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Update conditions'
	String get weather => 'Update conditions';

	/// en: 'If in settlement'
	String get news => 'If in settlement';
}

// Path: randomEvent.actionHints.closeThread
class Translations$randomEvent$actionHints$closeThread$en {
	Translations$randomEvent$actionHints$closeThread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Which thread ends'
	String get threadList => 'Which thread ends';

	/// en: 'Why did it end?'
	String get discoverMeaning => 'Why did it end?';
}

// Path: randomEvent.actionHints.convergeThread
class Translations$randomEvent$actionHints$convergeThread$en {
	Translations$randomEvent$actionHints$convergeThread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Which thread converges'
	String get threadList => 'Which thread converges';

	/// en: 'How are they connected?'
	String get discoverMeaning => 'How are they connected?';
}

// Path: randomEvent.actionHints.divergeThread
class Translations$randomEvent$actionHints$divergeThread$en {
	Translations$randomEvent$actionHints$divergeThread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Which thread diverges'
	String get threadList => 'Which thread diverges';

	/// en: 'What causes the split?'
	String get discoverMeaning => 'What causes the split?';
}

// Path: randomEvent.actionHints.immersion
class Translations$randomEvent$actionHints$immersion$en {
	Translations$randomEvent$actionHints$immersion$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sensory detail'
	String get immersion => 'Sensory detail';
}

// Path: randomEvent.actionHints.keyedEvent
class Translations$randomEvent$actionHints$keyedEvent$en {
	Translations$randomEvent$actionHints$keyedEvent$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your prepared events'
	String get keyedEventList => 'Your prepared events';

	/// en: 'Fallback if no keyed events'
	String get plotPoint => 'Fallback if no keyed events';
}

// Path: randomEvent.actionHints.newCharacter
class Translations$randomEvent$actionHints$newCharacter$en {
	Translations$randomEvent$actionHints$newCharacter$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll on NPC tables'
	String get npc => 'Roll on NPC tables';

	/// en: 'Roll 3d20'
	String get name => 'Roll 3d20';
}

// Path: randomEvent.actionHints.npcAction
class Translations$randomEvent$actionHints$npcAction$en {
	Translations$randomEvent$actionHints$npcAction$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Which NPC acts'
	String get characterList => 'Which NPC acts';

	/// en: 'What they do'
	String get npcAction => 'What they do';

	/// en: 'If NPC not present'
	String get companion => 'If NPC not present';
}

// Path: randomEvent.actionHints.remoteEvent
class Translations$randomEvent$actionHints$remoteEvent$en {
	Translations$randomEvent$actionHints$remoteEvent$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Where it happens'
	String get locationList => 'Where it happens';

	/// en: 'Alternative if no list'
	String get locationGrid => 'Alternative if no list';

	/// en: 'What happened there?'
	String get discoverMeaning => 'What happened there?';
}

// Path: settlement.results.detailTitles
class Translations$settlement$results$detailTitles$en {
	Translations$settlement$results$detailTitles$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settlement Establishment'
	String get establishment => 'Settlement Establishment';

	/// en: 'Settlement Artisan'
	String get artisan => 'Settlement Artisan';

	/// en: 'Settlement News'
	String get news => 'Settlement News';
}

// Path: treasure.tables.trinket
class Translations$treasure$tables$trinket$en {
	Translations$treasure$tables$trinket$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get qualities => [
		'Broken',
		'Damaged',
		'Worn',
		'Simple',
		'Exceptional',
		'Magic',
	];
	List<String> get materials => [
		'Wood',
		'Bone',
		'Leather',
		'Silver',
		'Gold',
		'Gem',
	];
	List<String> get types => [
		'Toy/Game',
		'Bottle',
		'Instrument',
		'Charm',
		'Tool',
		'Key',
	];
}

// Path: treasure.tables.treasure
class Translations$treasure$tables$treasure$en {
	Translations$treasure$tables$treasure$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get qualities => [
		'Dusty',
		'Worn',
		'Sturdy',
		'Fine',
		'New',
		'Ornate',
	];
	List<String> get containers => [
		'None',
		'Pouch',
		'Box',
		'Satchel',
		'Crate',
		'Chest',
	];
	List<String> get contents => [
		'Food',
		'Art',
		'Deed',
		'Silver Coins',
		'Gold Coins',
		'Gems',
	];
}

// Path: treasure.tables.document
class Translations$treasure$tables$document$en {
	Translations$treasure$tables$document$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get types => [
		'Song',
		'Picture',
		'Letter/Note',
		'Scroll',
		'Journal',
		'Book',
	];
	List<String> get contents => [
		'Lewd',
		'Common',
		'Map',
		'Prophecy',
		'Arcane',
		'Forbidden',
	];
	List<String> get subjects => [
		'Religion',
		'Art',
		'Science',
		'Creatures',
		'History',
		'Magic',
	];
}

// Path: treasure.tables.accessory
class Translations$treasure$tables$accessory$en {
	Translations$treasure$tables$accessory$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get qualities => [
		'Ruined',
		'Crude',
		'Simple',
		'Fine',
		'Crafted',
		'Magic',
	];
	List<String> get materials => [
		'Wood',
		'Bone',
		'Leather',
		'Silver',
		'Gold',
		'Gem',
	];
	List<String> get types => [
		'Headpiece',
		'Emblem',
		'Earring',
		'Bracelet',
		'Necklace',
		'Ring',
	];
}

// Path: treasure.tables.weapon
class Translations$treasure$tables$weapon$en {
	Translations$treasure$tables$weapon$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get qualities => [
		'Broken',
		'Improvised',
		'Rough',
		'Simple',
		'Martial',
		'Masterwork',
	];
	List<String> get materials => [
		'Wood',
		'Bone',
		'Steel',
		'Silver',
		'Mithral',
		'Adamantine',
	];
	List<String> get types => [
		'Axe/Hammer',
		'Halberd/Spear',
		'Sword/Dagger',
		'Staff/Wand',
		'Bow',
		'Exotic',
	];
}

// Path: treasure.tables.armor
class Translations$treasure$tables$armor$en {
	Translations$treasure$tables$armor$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get qualities => [
		'Broken',
		'Crude',
		'Rough',
		'Simple',
		'Martial',
		'Masterwork',
	];
	List<String> get materials => [
		'Cloth',
		'Leather',
		'Bone',
		'Steel',
		'Mithral',
		'Adamantine',
	];
	List<String> get types => [
		'Helmet',
		'Torso',
		'Arms',
		'Legs',
		'Shield',
		'Full Suit',
	];
}

// Path: wilderness.display.followUpHint
class Translations$wilderness$display$followUpHint$en {
	Translations$wilderness$display$followUpHint$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Roll Monster Encounter'
	String get monster => 'Roll Monster Encounter';

	/// en: 'Roll Natural Hazard'
	String get naturalHazard => 'Roll Natural Hazard';

	/// en: 'Roll Weather'
	String get weather => 'Roll Weather';

	/// en: 'Roll Challenge'
	String get challenge => 'Roll Challenge';

	/// en: 'Roll Dungeon'
	String get dungeon => 'Roll Dungeon';

	/// en: 'Roll Feature'
	String get feature => 'Roll Feature';

	/// en: 'Roll for details'
	String get other => 'Roll for details';
}

// Path: details.guidance.texts.negativeEmotion
class Translations$details$guidance$texts$negativeEmotion$en with DetailGuidanceText {
	Translations$details$guidance$texts$negativeEmotion$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" should evoke a negative emotion from your character.'
	@override String get description => 'The "thing" should evoke a negative emotion from your character.';

	/// en: 'What negative emotion does this evoke?'
	@override String get prompt => 'What negative emotion does this evoke?';

	@override List<String> get examples => [
		'A sword that is jagged, rusted, and bloodstained → Disgust',
		'A letter with a wax seal you recognize → Dread',
		'An empty room where someone should be → Worry',
	];
}

// Path: details.guidance.texts.disfavorsPc
class Translations$details$guidance$texts$disfavorsPc$en with DetailGuidanceText {
	Translations$details$guidance$texts$disfavorsPc$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Whatever this "thing" is, it works against your character.'
	@override String get description => 'Whatever this "thing" is, it works against your character.';

	/// en: 'How does this hurt or hinder you?'
	@override String get prompt => 'How does this hurt or hinder you?';

	@override List<String> get examples => [
		'A mushroom with poisonous spores',
		'A door that\'s locked from the other side',
		'A witness who saw you at the scene',
	];
}

// Path: details.guidance.texts.disfavorsThread
class Translations$details$guidance$texts$disfavorsThread$en with DetailGuidanceText {
	Translations$details$guidance$texts$disfavorsThread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" has a detail that works against one of your active threads/quests.'
	@override String get description => 'The "thing" has a detail that works against one of your active threads/quests.';

	/// en: 'Which thread does this hinder? How?'
	@override String get prompt => 'Which thread does this hinder? How?';

	@override List<String> get examples => [
		'A letter reveals the enemy has already fled',
		'The key you needed was destroyed in the fire',
		'Your contact has switched sides',
	];
}

// Path: details.guidance.texts.disfavorsNpc
class Translations$details$guidance$texts$disfavorsNpc$en with DetailGuidanceText {
	Translations$details$guidance$texts$disfavorsNpc$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" has a detail that works against an NPC on your Character list.'
	@override String get description => 'The "thing" has a detail that works against an NPC on your Character list.';

	/// en: 'Which NPC does this hurt? How?'
	@override String get prompt => 'Which NPC does this hurt? How?';

	@override List<String> get examples => [
		'A complication that benefits your rival',
		'News that threatens an ally\'s position',
		'An object that reveals an NPC\'s secret',
	];
}

// Path: details.guidance.texts.history
class Translations$details$guidance$texts$history$en with DetailGuidanceText {
	Translations$details$guidance$texts$history$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" connects to something from the past. Roll on the History table.'
	@override String get description => 'The "thing" connects to something from the past. Roll on the History table.';

	/// en: 'What past event does this connect to?'
	@override String get prompt => 'What past event does this connect to?';

	@override List<String> get examples => [
		'This symbol appeared in a previous scene',
		'You recognize this from your backstory',
		'This relates to an earlier thread',
	];
}

// Path: details.guidance.texts.property
class Translations$details$guidance$texts$property$en with DetailGuidanceText {
	Translations$details$guidance$texts$property$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" has notable properties. Roll on the Property table.'
	@override String get description => 'The "thing" has notable properties. Roll on the Property table.';

	/// en: 'What properties does this have?'
	@override String get prompt => 'What properties does this have?';

	@override List<String> get examples => [
		'Examine the object\'s Age, Durability, Value...',
		'Determine the NPC\'s Style, Power, Rarity...',
		'Describe the location\'s Size, Quality, Familiarity...',
	];
}

// Path: details.guidance.texts.favorsNpc
class Translations$details$guidance$texts$favorsNpc$en with DetailGuidanceText {
	Translations$details$guidance$texts$favorsNpc$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" has a detail that benefits an NPC on your Character list.'
	@override String get description => 'The "thing" has a detail that benefits an NPC on your Character list.';

	/// en: 'Which NPC does this help? How?'
	@override String get prompt => 'Which NPC does this help? How?';

	@override List<String> get examples => [
		'Information that clears an ally\'s name',
		'Resources that strengthen a friend\'s position',
		'A development that aids someone\'s goals',
	];
}

// Path: details.guidance.texts.favorsThread
class Translations$details$guidance$texts$favorsThread$en with DetailGuidanceText {
	Translations$details$guidance$texts$favorsThread$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" has a detail that advances one of your active threads/quests.'
	@override String get description => 'The "thing" has a detail that advances one of your active threads/quests.';

	/// en: 'Which thread does this advance? How?'
	@override String get prompt => 'Which thread does this advance? How?';

	@override List<String> get examples => [
		'A letter with a clue for finding the enemy',
		'A map showing the hidden entrance',
		'Evidence that confirms your suspicions',
	];
}

// Path: details.guidance.texts.favorsPc
class Translations$details$guidance$texts$favorsPc$en with DetailGuidanceText {
	Translations$details$guidance$texts$favorsPc$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Whatever this "thing" is, it benefits your character.'
	@override String get description => 'Whatever this "thing" is, it benefits your character.';

	/// en: 'How does this help or benefit you?'
	@override String get prompt => 'How does this help or benefit you?';

	@override List<String> get examples => [
		'A hidden passage that provides escape',
		'A document that proves your innocence',
		'A potion that\'s exactly what you needed',
	];
}

// Path: details.guidance.texts.positiveEmotion
class Translations$details$guidance$texts$positiveEmotion$en with DetailGuidanceText {
	Translations$details$guidance$texts$positiveEmotion$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The "thing" should evoke a positive emotion from your character.'
	@override String get description => 'The "thing" should evoke a positive emotion from your character.';

	/// en: 'What positive emotion does this evoke?'
	@override String get prompt => 'What positive emotion does this evoke?';

	@override List<String> get examples => [
		'A familiar crest on a shield → Relief, recognition',
		'A hidden compartment with supplies → Joy, hope',
		'A note from an old friend → Warmth, nostalgia',
	];
}

// Path: nextScene.alterExamples.alterAdd.ally
class Translations$nextScene$alterExamples$alterAdd$ally$en {
	Translations$nextScene$alterExamples$alterAdd$ally$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ally'
	String get focus => 'Ally';

	/// en: 'A friend unexpectedly shows up'
	String get text => 'A friend unexpectedly shows up';
}

// Path: nextScene.alterExamples.alterAdd.enemy
class Translations$nextScene$alterExamples$alterAdd$enemy$en {
	Translations$nextScene$alterExamples$alterAdd$enemy$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enemy'
	String get focus => 'Enemy';

	/// en: 'A rival appears in the scene'
	String get text => 'A rival appears in the scene';
}

// Path: nextScene.alterExamples.alterAdd.environment
class Translations$nextScene$alterExamples$alterAdd$environment$en {
	Translations$nextScene$alterExamples$alterAdd$environment$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Environment'
	String get focus => 'Environment';

	/// en: 'Weather or terrain becomes a factor'
	String get text => 'Weather or terrain becomes a factor';
}

// Path: nextScene.alterExamples.alterRemove.environmentArctic
class Translations$nextScene$alterExamples$alterRemove$environmentArctic$en {
	Translations$nextScene$alterExamples$alterRemove$environmentArctic$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Environment → Arctic'
	String get focus => 'Environment → Arctic';

	/// en: 'An extremely hot morning; clear skies instead of snow'
	String get text => 'An extremely hot morning; clear skies instead of snow';
}

// Path: nextScene.alterExamples.alterRemove.enemy
class Translations$nextScene$alterExamples$alterRemove$enemy$en {
	Translations$nextScene$alterExamples$alterRemove$enemy$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enemy'
	String get focus => 'Enemy';

	/// en: 'Your foe is absent or distracted'
	String get text => 'Your foe is absent or distracted';
}

// Path: nextScene.alterExamples.alterRemove.community
class Translations$nextScene$alterExamples$alterRemove$community$en {
	Translations$nextScene$alterExamples$alterRemove$community$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Community'
	String get focus => 'Community';

	/// en: 'The usual crowds are gone'
	String get text => 'The usual crowds are gone';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'about.title' => 'About Juice',
			'about.whatIsJuice.title' => 'What is Juice?',
			'about.whatIsJuice.body' => 'Juice is a solo roleplaying oracle designed to be travel-friendly and minimal, yet versatile and complete. It is a dense collection of generic tables that can be used to enhance your roleplaying experience.\n\nThere is a large focus on immersion and NPC interaction, as these are often the most enjoyable parts of a solo session.\n\nIf you are familiar with the Mythic system, this oracle will feel intuitive. It provides alternative variations of major Mythic components such as Fate Checks, Meaning Tables, Random Events, and Scene Transitions.',
			'about.creator.title' => 'Juice Oracle Creator',
			'about.creator.body' => ({required Object name}) => 'The Juice Oracle was created by ${name}, who has been iterating on this oracle for a long time to bring together the best concepts from various solo roleplaying systems.',
			'about.creator.getPdfs' => 'Get the Juice Oracle PDFs',
			'about.creator.license' => 'Juice Oracle is licensed under CC BY-NC-SA 4.0. Translations of the oracle tables use the same license.',
			'about.developer.title' => 'App Developer',
			'about.developer.body' => ({required Object name}) => 'This app was independently created by ${name}, an artist and software engineer who loves all types of games. Built just for fun to make the Juice Oracle more accessible!',
			'about.developer.github' => 'GitHub',
			'about.developer.source' => 'Source',
			'about.footer' => 'Happy adventuring!',
			'challenge.physicalSkills.0' => 'Medicine',
			'challenge.physicalSkills.1' => 'Survival',
			'challenge.physicalSkills.2' => 'Animal Handling',
			'challenge.physicalSkills.3' => 'Performance',
			'challenge.physicalSkills.4' => 'Intimidation',
			'challenge.physicalSkills.5' => 'Perception',
			'challenge.physicalSkills.6' => 'Sleight of Hand',
			'challenge.physicalSkills.7' => 'Stealth',
			'challenge.physicalSkills.8' => 'Acrobatics',
			'challenge.physicalSkills.9' => 'Athletics',
			'challenge.mentalSkills.0' => 'Tool',
			'challenge.mentalSkills.1' => 'Nature',
			'challenge.mentalSkills.2' => 'Investigate',
			'challenge.mentalSkills.3' => 'Persuasion',
			'challenge.mentalSkills.4' => 'Deception',
			'challenge.mentalSkills.5' => 'Language',
			'challenge.mentalSkills.6' => 'Religion',
			'challenge.mentalSkills.7' => 'Arcana',
			'challenge.mentalSkills.8' => 'History',
			'challenge.mentalSkills.9' => 'Insight',
			'challenge.types.physical' => 'Physical',
			'challenge.types.mental' => 'Mental',
			'challenge.dcMethods.random' => 'Random',
			'challenge.dcMethods.easy' => 'Easy',
			'challenge.dcMethods.hard' => 'Hard',
			'challenge.dcMethods.balanced' => 'Balanced',
			'challenge.chances.veryUnlikely' => 'Very Unlikely',
			'challenge.chances.unlikely' => 'Unlikely',
			'challenge.chances.possible' => 'Possible',
			'challenge.chances.evenOdds' => 'Even Odds',
			'challenge.chances.likely' => 'Likely',
			'challenge.chances.veryLikely' => 'Very Likely',
			'challenge.chances.almostCertain' => 'Almost Certain',
			'challenge.results.fullTitle' => 'Challenge',
			'challenge.results.dcTitle' => 'DC',
			'challenge.results.quickDcTitle' => 'Quick DC',
			'challenge.results.physicalTitle' => 'Physical Challenge',
			'challenge.results.mentalTitle' => 'Mental Challenge',
			'challenge.results.percentTitle' => '% Chance',
			'challenge.results.dc' => ({required Object dc}) => 'DC ${dc}',
			'challenge.results.dcMethod' => ({required Object method, required Object dice}) => '${method} (${dice})',
			'challenge.results.dcWithMethod' => ({required Object dc, required Object method}) => 'DC ${dc} (${method})',
			'challenge.results.skill' => ({required Object skill, required Object dc}) => '${skill} (DC ${dc})',
			'challenge.results.full' => ({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} (DC ${physicalDc}) OR ${mental} (DC ${mentalDc})',
			'challenge.results.percentRange' => ({required Object min, required Object max}) => '${min}-${max}%',
			'challenge.display.roll' => ({required Object roll}) => 'Roll: ${roll}',
			'challenge.display.method' => ({required Object method}) => '(${method})',
			'challenge.dialog.title' => 'Challenge',
			'challenge.dialog.procedureTitle' => 'Challenge Procedure',
			'challenge.dialog.procedure' => '1. Roll Physical + Mental challenge with DCs\n2. Create a situation where both make sense\n3. Choose ONE path - only need to pass one!\n4. Fail = Pay The Price (may lock out other option)',
			'challenge.dialog.fullChallenge' => 'Full Challenge',
			'challenge.dialog.fullChallengeHint' => 'Rolls 1 Physical + 1 Mental with separate DCs for each:',
			'challenge.dialog.randomDcs' => 'Random DCs',
			'challenge.dialog.randomDcsHint' => '1d10 each',
			'challenge.dialog.easyDcs' => 'Easy DCs',
			'challenge.dialog.easyDcsHint' => 'advantage',
			'challenge.dialog.hardDcs' => 'Hard DCs',
			'challenge.dialog.hardDcsHint' => 'disadvantage',
			'challenge.dialog.dcMethods' => 'DC Methods',
			'challenge.dialog.dcMethodsHint' => '5 ways to generate a DC:',
			'challenge.dialog.quickDc' => 'Quick DC',
			'challenge.dialog.randomDc' => 'Random DC',
			'challenge.dialog.balancedDc' => 'Balanced DC',
			'challenge.dialog.balancedDcHint' => '1d100 bell',
			'challenge.dialog.easyDc' => 'Easy DC',
			'challenge.dialog.hardDc' => 'Hard DC',
			'challenge.dialog.middleDcs' => 'middle DCs',
			'challenge.dialog.lowerDc' => 'lower DC',
			'challenge.dialog.higherDc' => 'higher DC',
			'challenge.dialog.individualSkills' => 'Individual Skills',
			'challenge.dialog.skillsHint' => ({required Object first, required Object second, required Object third}) => '${first}, ${second}, ${third}...',
			'challenge.dialog.examples' => 'Examples',
			'challenge.dialog.example' => ({required InlineSpan physical, required InlineSpan mental, required InlineSpan scenario}) => TextSpan(children: [ physical, const TextSpan(text: ' or '), mental, const TextSpan(text: ' - '), scenario, ]), 
			'challenge.dialog.scenarios.elusiveCreature' => 'Capture an elusive creature',
			'challenge.dialog.scenarios.natives' => 'Communicate with natives',
			'challenge.dialog.scenarios.martialArts' => 'Display martial arts/tai chi',
			'common.cancel' => 'Cancel',
			'common.close' => 'Close',
			'common.retry' => 'Retry',
			'common.clear' => 'Clear',
			'common.create' => 'Create',
			'common.switchTo' => 'Switch',
			'common.languageName' => 'English',
			'common.language' => 'Language',
			'common.languageSaveFailed' => 'Language setting not saved. Please try again.',
			'common.systemLanguage' => 'System default',
			'common.relativeTime.justNow' => 'Just now',
			'common.relativeTime.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n}m ago', other: '${n}m ago', ), 
			'common.relativeTime.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n}h ago', other: '${n}h ago', ), 
			'common.relativeTime.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n}d ago', other: '${n}d ago', ), 
			'common.dateAtTime' => ({required Object date, required Object time}) => '${date} at ${time}',
			'conversation.informationTypes.0' => 'A connection between a PC and',
			'conversation.informationTypes.1' => 'A connection between an antagonist and',
			'conversation.informationTypes.2' => 'A connection between an NPC and',
			'conversation.informationTypes.3' => 'A financial boon involving',
			'conversation.informationTypes.4' => 'A financial loss involving',
			'conversation.informationTypes.5' => 'A gain in influence involving',
			'conversation.informationTypes.6' => 'A loss of influence involving',
			'conversation.informationTypes.7' => 'A loss of opportunity involving',
			'conversation.informationTypes.8' => 'A material boon involving',
			'conversation.informationTypes.9' => 'A material loss involving',
			'conversation.informationTypes.10' => 'A mental boon involving',
			'conversation.informationTypes.11' => 'A mental loss involving',
			'conversation.informationTypes.12' => 'A negative change in',
			'conversation.informationTypes.13' => 'A physical boon involving',
			'conversation.informationTypes.14' => 'A physical loss involving',
			'conversation.informationTypes.15' => 'A positive change in',
			'conversation.informationTypes.16' => 'A significant insight related to',
			'conversation.informationTypes.17' => 'A spiritual boon involving',
			'conversation.informationTypes.18' => 'A spiritual loss involving',
			'conversation.informationTypes.19' => 'An additional opportunity involving',
			'conversation.informationTypes.20' => 'An alteration of',
			'conversation.informationTypes.21' => 'An ambush concerning',
			'conversation.informationTypes.22' => 'An emotional boon involving',
			'conversation.informationTypes.23' => 'An emotional loss involving',
			'conversation.informationTypes.24' => 'Historical/background knowledge about',
			'conversation.informationTypes.25' => 'Negative news about',
			'conversation.informationTypes.26' => 'Positive news about',
			'conversation.informationTypes.27' => 'The acquisition of an ability involving',
			'conversation.informationTypes.28' => 'The acquisition of authority involving',
			'conversation.informationTypes.29' => 'The identity of',
			'conversation.informationTypes.30' => 'The location of',
			'conversation.informationTypes.31' => 'The loss of an ability involving',
			'conversation.informationTypes.32' => 'The loss of authority involving',
			'conversation.informationTypes.33' => 'The truth is the exact opposite of what the PCs thought about',
			'conversation.informationTopics.0' => 'a beloved NPC',
			'conversation.informationTopics.1' => 'a benefactor for the PCs',
			'conversation.informationTopics.2' => 'a combative NPC',
			'conversation.informationTopics.3' => 'a dangerous location for the PCs',
			'conversation.informationTopics.4' => 'a despised NPC',
			'conversation.informationTopics.5' => 'a distant location',
			'conversation.informationTopics.6' => 'a group supportive to the PCs',
			'conversation.informationTopics.7' => 'a main antagonist',
			'conversation.informationTopics.8' => 'a necessary artifact for fulfilling a vow',
			'conversation.informationTopics.9' => 'a necessary object to complete a vow',
			'conversation.informationTopics.10' => 'a person with important information about a side quest',
			'conversation.informationTopics.11' => 'a person with important information about an important thread',
			'conversation.informationTopics.12' => 'a previously unknown character connected to the plot',
			'conversation.informationTopics.13' => 'a safe location for the PCs',
			'conversation.informationTopics.14' => 'a secret enemy hideout',
			'conversation.informationTopics.15' => 'a single PC',
			'conversation.informationTopics.16' => 'a special status for a main antagonist',
			'conversation.informationTopics.17' => 'a special status for a PC',
			'conversation.informationTopics.18' => 'a special status for an NPC',
			'conversation.informationTopics.19' => 'a traitor to the PCs',
			'conversation.informationTopics.20' => 'an enemy leader',
			'conversation.informationTopics.21' => 'an enemy servant',
			'conversation.informationTopics.22' => 'an enemy spy',
			'conversation.informationTopics.23' => 'an enemy stronghold',
			'conversation.informationTopics.24' => 'an enemy who is now an ally',
			'conversation.informationTopics.25' => 'an enemy\'s current plan',
			'conversation.informationTopics.26' => 'an enemy\'s future plan',
			'conversation.informationTopics.27' => 'an important thread',
			'conversation.informationTopics.28' => 'an oppositional group that is not a main antagonist',
			'conversation.informationTopics.29' => 'the current setting',
			'conversation.informationTopics.30' => 'the current short-term goal',
			'conversation.informationTopics.31' => 'the PCs as a whole',
			'conversation.informationTopics.32' => 'the road or passage to the next location',
			'conversation.informationTopics.33' => 'a foundational truth of the world',
			'conversation.informationLine' => ({required Object type, required Object topic}) => '${type} ${topic}',
			'conversation.companionResponses.0' => 'You must be joking if you think I\'ll do that.',
			'conversation.companionResponses.1' => 'I refuse to go along with that plan.',
			'conversation.companionResponses.2' => 'That would never work because... There must be a better way.',
			'conversation.companionResponses.3' => 'No way, that\'s too...',
			'conversation.companionResponses.4' => 'What benefit could... possibly bring us?',
			'conversation.companionResponses.5' => 'I\'m not comfortable with that idea.',
			'conversation.companionResponses.6' => 'We need to spend more time here doing...',
			'conversation.companionResponses.7' => 'Don\'t you think there\'s the risk of...?',
			'conversation.companionResponses.8' => 'Do we have enough... to do that?',
			'conversation.companionResponses.9' => 'It\'s one option, but I would prefer to...',
			'conversation.companionResponses.10' => 'You go ahead. I\'ll join you later.',
			'conversation.companionResponses.11' => 'I have my doubts, but maybe if we tweak it a bit...',
			'conversation.companionResponses.12' => 'I don\'t think that is right...',
			'conversation.companionResponses.13' => 'Yes, but first we have to...',
			'conversation.companionResponses.14' => 'There are other priorities to take care of first.',
			'conversation.companionResponses.15' => 'I\'m willing to give it a shot, but we need a backup plan.',
			'conversation.companionResponses.16' => 'Okay, I\'ll go along with it, but only if we take precautions.',
			'conversation.companionResponses.17' => 'I\'m in, but let\'s be careful not to overlook the consequences.',
			'conversation.companionResponses.18' => 'I don\'t see this ending well.',
			'conversation.companionResponses.19' => 'Can we also...?',
			'conversation.companionResponses.20' => 'Wait, what if we do the exact opposite?',
			'conversation.companionResponses.21' => 'What if we take a completely unexpected route to get to...?',
			'conversation.companionResponses.22' => 'I\'ve got a wild plan that just might work...',
			'conversation.companionResponses.23' => 'Yes, but how about we surprise them with...',
			'conversation.companionResponses.24' => 'We can do that, but we have to tone down the...',
			'conversation.companionResponses.25' => 'Who would that benefit?',
			'conversation.companionResponses.26' => 'What is the next step?',
			'conversation.companionResponses.27' => 'When should we...?',
			'conversation.companionResponses.28' => 'Where should we...?',
			'conversation.companionResponses.29' => 'How do you plan on...?',
			'conversation.companionResponses.30' => 'What do you want?',
			'conversation.companionResponses.31' => 'You just figured this out?',
			'conversation.companionResponses.32' => 'Did you consider...?',
			'conversation.companionResponses.33' => 'Ha!',
			'conversation.companionResponses.34' => 'That\'s a bit unfair.',
			'conversation.companionResponses.35' => 'That is a really bad idea!',
			'conversation.companionResponses.36' => 'There is something I need to tell you...',
			'conversation.companionResponses.37' => 'Why is this happening?',
			'conversation.companionResponses.38' => 'This is all very overwhelming!',
			'conversation.companionResponses.39' => 'Help!',
			'conversation.companionResponses.40' => 'Watch out!',
			'conversation.companionResponses.41' => 'Let\'s go!',
			'conversation.companionResponses.42' => 'I want to go home!',
			'conversation.companionResponses.43' => 'Now is not a good time!',
			'conversation.companionResponses.44' => 'Sure, I\'m on board with that.',
			'conversation.companionResponses.45' => 'Sounds good, I\'m in.',
			'conversation.companionResponses.46' => 'I\'m willing to give it a try.',
			'conversation.companionResponses.47' => 'Let\'s do it, no objections here.',
			'conversation.companionResponses.48' => 'Okay, I\'m with you on this one.',
			'conversation.companionResponses.49' => 'I\'m ready, let\'s go for it.',
			'conversation.dialogTopics.0' => 'A PC secret that has been made known',
			'conversation.dialogTopics.1' => 'A personal injury',
			'conversation.dialogTopics.2' => 'A recent change in the family of an NPC',
			'conversation.dialogTopics.3' => 'A recent change in their own family',
			'conversation.dialogTopics.4' => 'A recent inaction and the consequences',
			'conversation.dialogTopics.5' => 'A significant death',
			'conversation.dialogTopics.6' => 'A source of wealth',
			'conversation.dialogTopics.7' => 'A specific location',
			'conversation.dialogTopics.8' => 'An enemy secret that has been made known',
			'conversation.dialogTopics.9' => 'Common knowledge about an enemy',
			'conversation.dialogTopics.10' => 'Current events',
			'conversation.dialogTopics.11' => 'Famous people',
			'conversation.dialogTopics.12' => 'Famous places',
			'conversation.dialogTopics.13' => 'General knowledge of a region',
			'conversation.dialogTopics.14' => 'Important political connections',
			'conversation.dialogTopics.15' => 'Important social connections',
			'conversation.dialogTopics.16' => 'Information that has recently been discovered',
			'conversation.dialogTopics.17' => 'Ingenious or outlandish ideas',
			'conversation.dialogTopics.18' => 'Items of importance',
			'conversation.dialogTopics.19' => 'Legends of heroic deeds',
			'conversation.dialogTopics.20' => 'Legends of relics',
			'conversation.dialogTopics.21' => 'Local warbands',
			'conversation.dialogTopics.22' => 'Particular equipment of a trade, craft, or occupation',
			'conversation.dialogTopics.23' => 'Particular skills of a trade, craft, or occupation',
			'conversation.dialogTopics.24' => 'Powerful people',
			'conversation.dialogTopics.25' => 'Recent political changes',
			'conversation.dialogTopics.26' => 'Reported sightings of the First Born',
			'conversation.dialogTopics.27' => 'Rumors of a PC\'s past',
			'conversation.dialogTopics.28' => 'Rumors of an NPC\'s past',
			'conversation.dialogTopics.29' => 'Shifting political alliances',
			'conversation.dialogTopics.30' => 'Small jobs or side quests that need to be done',
			'conversation.dialogTopics.31' => 'The acquisition of knowledge',
			'conversation.dialogTopics.32' => 'The background of a PC',
			'conversation.dialogTopics.33' => 'The background of an NPC',
			'conversation.dialogTopics.34' => 'The background of the community',
			'conversation.dialogTopics.35' => 'The culture of the community',
			'conversation.dialogTopics.36' => 'The current leadership',
			'conversation.dialogTopics.37' => 'The distribution of wealth',
			'conversation.dialogTopics.38' => 'The failures of a PC',
			'conversation.dialogTopics.39' => 'The failures of an NPC',
			'conversation.dialogTopics.40' => 'The future of the community',
			'conversation.dialogTopics.41' => 'The most valuable experiences',
			'conversation.dialogTopics.42' => 'The quickest way to fame',
			'conversation.dialogTopics.43' => 'The value of experience',
			'conversation.dialogTopics.44' => 'Their own background',
			'conversation.dialogTopics.45' => 'Their own failures',
			'conversation.dialogTopics.46' => 'Upcoming events',
			'conversation.dialogTopics.47' => 'Useful contacts',
			'conversation.dialogTopics.48' => 'Where the power lies',
			'conversation.dialogTopics.49' => 'Why the leadership needs to change',
			'conversation.favor.stronglyOpposed' => 'Strongly Opposed',
			'conversation.favor.hesitant' => 'Hesitant',
			'conversation.favor.neutralQuestioning' => 'Neutral/Questioning',
			'conversation.favor.cautiousSupport' => 'Cautious Support',
			'conversation.favor.stronglyInFavor' => 'Strongly In Favor',
			'conversation.results.informationTitle' => 'NPC Information (2d100)',
			'conversation.results.companionTitle' => 'Companion Response (1d100)',
			'conversation.results.companionTitleInFavor' => 'Companion Response (1d100@+ In Favor)',
			'conversation.results.companionTitleOpposed' => 'Companion Response (1d100@- Opposed)',
			'conversation.results.dialogTopicTitle' => 'Dialog Topic (1d100)',
			'conversation.display.dialogTopic' => 'DIALOG TOPIC',
			'conversation.dialog.title' => 'Extended NPC Conversation',
			'conversation.dialog.sections' => 'Plot Knowledge • Companion Responses • Dialog Topics',
			'conversation.dialog.intro' => 'Alternative to the Dialog Grid mini-game. NPCs make the world feel alive!',
			'conversation.dialog.information' => 'Information',
			'conversation.dialog.informationHint' => 'Roll 2d100 to determine what an NPC is talking about. Could be a response to asking for info, or something overheard.',
			'conversation.dialog.rollInformation' => 'Roll Information',
			'conversation.dialog.rollInformationHint' => 'Type + Topic (2d100)',
			'conversation.dialog.companionResponse' => 'Companion Response',
			'conversation.dialog.companionResponseHint' => 'Responses to "the plan". Ordered such that bigger numbers are more in favor, smaller numbers are more opposed.',
			'conversation.dialog.attitudeBias' => 'Attitude Bias',
			'conversation.dialog.skewNone' => 'None',
			'conversation.dialog.skewOpposed' => '@- Opposed',
			'conversation.dialog.skewInFavor' => '@+ In Favor',
			'conversation.dialog.rollCompanionResponse' => 'Roll Companion Response',
			'conversation.dialog.rollCompanionResponseHint' => '1d100',
			'conversation.dialog.rollCompanionResponseHintOpposed' => '1d100 @- Opposed',
			'conversation.dialog.rollCompanionResponseHintInFavor' => '1d100 @+ In Favor',
			'conversation.dialog.dialogTopic' => 'Dialog Topic',
			'conversation.dialog.dialogTopicHint' => 'What are NPCs talking about? More topics than the standard table. Also usable for News, letters, books, writing on walls, etc.',
			'conversation.dialog.rollDialogTopic' => 'Roll Dialog Topic',
			'conversation.dialog.rollDialogTopicHint' => 'What NPCs are discussing (1d100)',
			'conversation.dialog.favorLevels' => 'Response Favor Levels',
			'conversation.dialog.favor.stronglyOpposed' => 'Strongly Opposed',
			'conversation.dialog.favor.hesitant' => 'Hesitant',
			'conversation.dialog.favor.neutralQuestioning' => 'Neutral / Questioning',
			'conversation.dialog.favor.cautiousSupport' => 'Cautious Support',
			'conversation.dialog.favor.stronglyInFavor' => 'Strongly In Favor',
			'conversation.dialog.tip' => 'Tip: Use the Dialog Grid (Dialog button) for a more interactive mini-game experience with position tracking.',
			'details.types.color' => 'Color',
			'details.types.property' => 'Property',
			'details.types.detail' => 'Detail',
			'details.types.history' => 'History',
			'details.colors.0.short' => 'Shade',
			'details.colors.0.full' => 'Shade Black',
			'details.colors.1.short' => 'Leather',
			'details.colors.1.full' => 'Leather Brown',
			'details.colors.2.short' => 'Highlight',
			'details.colors.2.full' => 'Highlight Yellow',
			'details.colors.3.short' => 'Forest',
			'details.colors.3.full' => 'Forest Green',
			'details.colors.4.short' => 'Cobalt',
			'details.colors.4.full' => 'Cobalt Blue',
			'details.colors.5.short' => 'Crimson',
			'details.colors.5.full' => 'Crimson Red',
			'details.colors.6.short' => 'Royal',
			'details.colors.6.full' => 'Royal Violet',
			'details.colors.7.short' => 'Metallic',
			'details.colors.7.full' => 'Metallic Silver',
			'details.colors.8.short' => 'Midas',
			'details.colors.8.full' => 'Midas Gold',
			'details.colors.9.short' => 'Holy',
			'details.colors.9.full' => 'Holy White',
			'details.properties.0' => 'Age',
			'details.properties.1' => 'Durability',
			'details.properties.2' => 'Familiarity',
			'details.properties.3' => 'Power',
			'details.properties.4' => 'Quality',
			'details.properties.5' => 'Rarity',
			'details.properties.6' => 'Size',
			'details.properties.7' => 'Style',
			'details.properties.8' => 'Value',
			'details.properties.9' => 'Weight',
			'details.intensities.0' => 'Minimal',
			'details.intensities.1' => 'Minor',
			'details.intensities.2' => 'Mundane',
			'details.intensities.3' => 'Moderate',
			'details.intensities.4' => 'Major',
			'details.intensities.5' => 'Maximum',
			'details.unknownIntensity' => 'Unknown',
			'details.modifiers.negativeEmotion' => 'Negative Emotion',
			'details.modifiers.disfavorsPc' => 'Disfavors PC',
			'details.modifiers.disfavorsThread' => 'Disfavors Thread',
			'details.modifiers.disfavorsNpc' => 'Disfavors NPC',
			'details.modifiers.history' => 'History',
			'details.modifiers.property' => 'Property',
			'details.modifiers.favorsNpc' => 'Favors NPC',
			'details.modifiers.favorsThread' => 'Favors Thread',
			'details.modifiers.favorsPc' => 'Favors PC',
			'details.modifiers.positiveEmotion' => 'Positive Emotion',
			'details.histories.0' => 'Backstory',
			'details.histories.1' => 'Past Thread',
			'details.histories.2' => 'Previous Thread',
			'details.histories.3' => 'Past Scene',
			'details.histories.4' => 'Previous Scene',
			'details.histories.5' => 'Current Thread',
			'details.histories.6' => 'Past Action',
			'details.histories.7' => 'Current Scene',
			'details.histories.8' => 'Previous Action',
			'details.histories.9' => 'Current Action',
			'details.guidance.texts.negativeEmotion.description' => 'The "thing" should evoke a negative emotion from your character.',
			'details.guidance.texts.negativeEmotion.prompt' => 'What negative emotion does this evoke?',
			'details.guidance.texts.negativeEmotion.examples.0' => 'A sword that is jagged, rusted, and bloodstained → Disgust',
			'details.guidance.texts.negativeEmotion.examples.1' => 'A letter with a wax seal you recognize → Dread',
			'details.guidance.texts.negativeEmotion.examples.2' => 'An empty room where someone should be → Worry',
			'details.guidance.texts.disfavorsPc.description' => 'Whatever this "thing" is, it works against your character.',
			'details.guidance.texts.disfavorsPc.prompt' => 'How does this hurt or hinder you?',
			'details.guidance.texts.disfavorsPc.examples.0' => 'A mushroom with poisonous spores',
			'details.guidance.texts.disfavorsPc.examples.1' => 'A door that\'s locked from the other side',
			'details.guidance.texts.disfavorsPc.examples.2' => 'A witness who saw you at the scene',
			'details.guidance.texts.disfavorsThread.description' => 'The "thing" has a detail that works against one of your active threads/quests.',
			'details.guidance.texts.disfavorsThread.prompt' => 'Which thread does this hinder? How?',
			'details.guidance.texts.disfavorsThread.examples.0' => 'A letter reveals the enemy has already fled',
			'details.guidance.texts.disfavorsThread.examples.1' => 'The key you needed was destroyed in the fire',
			'details.guidance.texts.disfavorsThread.examples.2' => 'Your contact has switched sides',
			'details.guidance.texts.disfavorsNpc.description' => 'The "thing" has a detail that works against an NPC on your Character list.',
			'details.guidance.texts.disfavorsNpc.prompt' => 'Which NPC does this hurt? How?',
			'details.guidance.texts.disfavorsNpc.examples.0' => 'A complication that benefits your rival',
			'details.guidance.texts.disfavorsNpc.examples.1' => 'News that threatens an ally\'s position',
			'details.guidance.texts.disfavorsNpc.examples.2' => 'An object that reveals an NPC\'s secret',
			'details.guidance.texts.history.description' => 'The "thing" connects to something from the past. Roll on the History table.',
			'details.guidance.texts.history.prompt' => 'What past event does this connect to?',
			'details.guidance.texts.history.examples.0' => 'This symbol appeared in a previous scene',
			'details.guidance.texts.history.examples.1' => 'You recognize this from your backstory',
			'details.guidance.texts.history.examples.2' => 'This relates to an earlier thread',
			'details.guidance.texts.property.description' => 'The "thing" has notable properties. Roll on the Property table.',
			'details.guidance.texts.property.prompt' => 'What properties does this have?',
			'details.guidance.texts.property.examples.0' => 'Examine the object\'s Age, Durability, Value...',
			'details.guidance.texts.property.examples.1' => 'Determine the NPC\'s Style, Power, Rarity...',
			'details.guidance.texts.property.examples.2' => 'Describe the location\'s Size, Quality, Familiarity...',
			'details.guidance.texts.favorsNpc.description' => 'The "thing" has a detail that benefits an NPC on your Character list.',
			'details.guidance.texts.favorsNpc.prompt' => 'Which NPC does this help? How?',
			'details.guidance.texts.favorsNpc.examples.0' => 'Information that clears an ally\'s name',
			'details.guidance.texts.favorsNpc.examples.1' => 'Resources that strengthen a friend\'s position',
			'details.guidance.texts.favorsNpc.examples.2' => 'A development that aids someone\'s goals',
			'details.guidance.texts.favorsThread.description' => 'The "thing" has a detail that advances one of your active threads/quests.',
			'details.guidance.texts.favorsThread.prompt' => 'Which thread does this advance? How?',
			'details.guidance.texts.favorsThread.examples.0' => 'A letter with a clue for finding the enemy',
			'details.guidance.texts.favorsThread.examples.1' => 'A map showing the hidden entrance',
			'details.guidance.texts.favorsThread.examples.2' => 'Evidence that confirms your suspicions',
			'details.guidance.texts.favorsPc.description' => 'Whatever this "thing" is, it benefits your character.',
			'details.guidance.texts.favorsPc.prompt' => 'How does this help or benefit you?',
			'details.guidance.texts.favorsPc.examples.0' => 'A hidden passage that provides escape',
			'details.guidance.texts.favorsPc.examples.1' => 'A document that proves your innocence',
			'details.guidance.texts.favorsPc.examples.2' => 'A potion that\'s exactly what you needed',
			'details.guidance.texts.positiveEmotion.description' => 'The "thing" should evoke a positive emotion from your character.',
			'details.guidance.texts.positiveEmotion.prompt' => 'What positive emotion does this evoke?',
			'details.guidance.texts.positiveEmotion.examples.0' => 'A familiar crest on a shield → Relief, recognition',
			'details.guidance.texts.positiveEmotion.examples.1' => 'A hidden compartment with supplies → Joy, hope',
			'details.guidance.texts.positiveEmotion.examples.2' => 'A note from an old friend → Warmth, nostalgia',
			'details.guidance.followUpRolls.thread' => 'Roll on your Thread list',
			'details.guidance.followUpRolls.npc' => 'Roll on your Character list',
			'details.guidance.followUpRolls.history' => 'Roll History (d10)',
			'details.guidance.followUpRolls.property' => 'Roll Property (d10 + d6)',
			'details.guidance.skewNotes.emotion' => 'Use the Immersion table\'s "and it causes" column for emotion ideas.',
			'details.guidance.skewNotes.history' => 'Advantage → More recent. Disadvantage → Further in the past.',
			'details.results.propertiesTitle' => 'Properties',
			'details.results.property' => ({required Object property, required Object intensity}) => '${property} (${intensity})',
			'details.results.properties' => ({required Object first, required Object second}) => '${first} + ${second}',
			'details.results.withEmoji' => ({required Object emoji, required Object text}) => '${emoji} ${text}',
			'details.results.followUp' => ({required Object detail, required Object followUp}) => '${detail} → ${followUp}',
			'details.dialog.title' => 'Details',
			'details.dialog.subtitle' => 'Front Page',
			'details.dialog.intro' => 'Add flavor to NPCs, items, settlements, or interpret oracle results.',
			'details.dialog.colorTitle' => 'Color',
			'details.dialog.colorDescription' => 'Eye/hair color, armor accents, banners, dragon species...',
			'details.dialog.rollColor' => 'Roll Color',
			'details.dialog.propertyTitle' => 'Property',
			'details.dialog.essential' => 'ESSENTIAL',
			'details.dialog.propertyQuote' => '"If you only take one table from this whole thing, take this one."',
			'details.dialog.property' => 'Property',
			'details.dialog.propertyExamples' => 'Age • Size • Value • Style • Power • Quality...',
			'details.dialog.intensity' => 'Intensity',
			'details.dialog.intensityScale' => 'Minimal → Minor → Mundane → Major → Max',
			'details.dialog.twoProperties' => 'Property ×2',
			'details.dialog.recommended' => 'Recommended',
			'details.dialog.oneProperty' => '×1',
			'details.dialog.single' => 'Single',
			'details.dialog.detailTitle' => 'Detail',
			'details.dialog.detailDescription' => 'Oracle threw a curveball? Ground meaning to a thread, character, or emotion.',
			'details.dialog.rollDetail' => 'Roll Detail',
			'details.dialog.rollDetailHint' => 'Emotion / Favors / Disfavors (PC, Thread, NPC)',
			'details.dialog.positive' => 'Positive',
			'details.dialog.favorable' => 'Favorable',
			'details.dialog.negative' => 'Negative',
			'details.dialog.unfavorable' => 'Unfavorable',
			'details.dialog.historyTitle' => 'History',
			'details.dialog.historyDescription' => 'Tie elements to the past: backstory, past scenes, previous actions, or threads.',
			'details.dialog.rollHistory' => 'Roll History',
			'details.dialog.rollHistoryHint' => 'Backstory → Past Thread → Current Action...',
			'details.dialog.recent' => 'Recent',
			'details.dialog.present' => 'Present',
			'details.dialog.distant' => 'Distant',
			'details.dialog.past' => 'Past',
			'dialogGenerator.fragments.fact' => 'Fact',
			'dialogGenerator.fragments.query' => 'Query',
			'dialogGenerator.fragments.need' => 'Need',
			'dialogGenerator.fragments.want' => 'Want',
			'dialogGenerator.fragments.action' => 'Action',
			'dialogGenerator.fragments.denial' => 'Denial',
			'dialogGenerator.fragments.support' => 'Support',
			'dialogGenerator.fragmentDescriptions.fact' => 'NPC states a fact or observation',
			'dialogGenerator.fragmentDescriptions.query' => 'NPC asks a question',
			'dialogGenerator.fragmentDescriptions.need' => 'NPC expresses a need or requirement',
			'dialogGenerator.fragmentDescriptions.want' => 'NPC expresses a desire or wish',
			'dialogGenerator.fragmentDescriptions.action' => 'NPC describes or suggests an action',
			'dialogGenerator.fragmentDescriptions.denial' => 'NPC denies, refuses, or disagrees',
			'dialogGenerator.fragmentDescriptions.support' => 'NPC offers support or agreement',
			'dialogGenerator.tones.neutral' => 'Neutral',
			'dialogGenerator.tones.defensive' => 'Defensive',
			'dialogGenerator.tones.aggressive' => 'Aggressive',
			'dialogGenerator.tones.helpful' => 'Helpful',
			'dialogGenerator.subjects.them' => 'Them',
			'dialogGenerator.subjects.me' => 'Me',
			'dialogGenerator.subjects.you' => 'You',
			'dialogGenerator.subjects.us' => 'Us',
			'dialogGenerator.tenses.past' => 'Past',
			'dialogGenerator.tenses.present' => 'Present',
			'dialogGenerator.results.title' => 'Dialog',
			'dialogGenerator.results.move' => ({required Object fragment, required Object tense, required Object tone, required Object subject}) => '→ ${fragment} (${tense}) [${tone} tone about ${subject}]',
			'dialogGenerator.results.doubles' => ({required Object tone, required Object subject}) => '[${tone} tone about ${subject}] DOUBLES - Conversation Ends',
			'dialogGenerator.results.movement' => ({required Object from, required Object arrow, required Object to}) => '${from} ${arrow} ${to}',
			'dialogGenerator.results.movementEnds' => 'Conversation ends (doubles)',
			'dialogGenerator.display.doubles' => 'DOUBLES!',
			'dialogGenerator.display.conversationEnds' => 'Conversation Ends',
			'dialogGenerator.display.conversationEndsHint' => 'The NPC wants to stop. They might be done talking, walk away, or retreat.',
			'dialogGenerator.display.aboutPast' => '📜 About the Past',
			'dialogGenerator.display.aboutPresent' => '📍 About the Present',
			'dialogGenerator.display.tone' => 'Tone',
			'dialogGenerator.display.subject' => 'Subject',
			'dialogGenerator.dialog.title' => 'NPC Dialog Grid',
			'dialogGenerator.dialog.intro' => 'A mini-game to generate NPC conversations.',
			'dialogGenerator.dialog.rules' => '• Tap any cell to set your starting position\n• Roll 2d10: 1st = Direction + Tone, 2nd = Subject\n• Doubles = Conversation ends\n• Edges wrap around',
			'dialogGenerator.dialog.gridLegend' => ({required InlineSpanBuilder past, required InlineSpanBuilder present}) => TextSpan(children: [ const TextSpan(text: 'Top 2 rows = '), past('Past'), const TextSpan(text: ' / Bottom 3 = '), present('Present'), ]), 
			'dialogGenerator.dialog.conversationActive' => 'Conversation Active',
			'dialogGenerator.dialog.conversationEnded' => 'Conversation Ended',
			'dialogGenerator.dialog.current' => 'Current: ',
			'dialogGenerator.dialog.roll' => 'Roll 2d10',
			'dialogGenerator.dialog.rollNew' => 'Roll (New)',
			'dialogGenerator.dialog.reset' => 'Reset to Fact (center)',
			_ => null,
		} ?? switch (path) {
			'dialogGenerator.dialog.firstDie' => '1st Die (Direction + Tone):',
			'dialogGenerator.dialog.secondDie' => '2nd Die (Subject):',
			'dialogGenerator.dialog.subjectLegend' => ({required Object them, required Object me, required Object you, required Object us}) => '1-2: ${them}  •  3-5: ${me}  •  6-8: ${you}  •  9-0: ${us}',
			'dice.results.advantage' => ({required Object dice}) => '${dice} (advantage)',
			'dice.results.disadvantage' => ({required Object dice}) => '${dice} (disadvantage)',
			'dice.results.skewed' => ({required Object dice, required Object skew}) => '${dice} (skew ${skew})',
			'dice.results.chose' => ({required Object chosen, required Object discarded}) => 'Chose ${chosen} over ${discarded}',
			'dice.dialog.title' => 'Roll Dice',
			'dice.dialog.subtitle.standard' => 'Standard polyhedral dice',
			'dice.dialog.subtitle.fate' => 'Fate dice for oracle checks',
			'dice.dialog.subtitle.ironsworn' => 'Ironsworn/Starforged dice',
			'dice.dialog.modes.standard' => 'Standard',
			'dice.dialog.modes.fate' => 'Fate',
			'dice.dialog.modes.ironsworn' => 'Ironsworn',
			'dice.dialog.modeSemantics' => ({required Object mode}) => '${mode} dice mode',
			'dice.dialog.quickRoll' => 'Quick Roll',
			'dice.dialog.customConfiguration' => 'Custom Configuration',
			'dice.dialog.standardPresets.d6' => 'Oracle, simple checks',
			'dice.dialog.standardPresets.twoD6' => 'PbtA, reaction rolls',
			'dice.dialog.standardPresets.d10' => 'Half-tables, icons row',
			'dice.dialog.standardPresets.d100' => 'Table lookups',
			'dice.dialog.standardPresets.d20' => 'D&D 5e checks',
			'dice.dialog.standardPresets.threeD6' => 'Stat generation',
			'dice.dialog.fatePresets.twoDF' => 'Fate Check (Juice)',
			'dice.dialog.fatePresets.fourDF' => 'Fate Core/Accelerated',
			'dice.dialog.fatePresets.oneDF' => 'Single Fate die',
			'dice.dialog.count' => 'Count',
			'dice.dialog.dieType' => 'Die Type',
			'dice.dialog.fateDice' => 'Fate Dice',
			'dice.dialog.fateInfo' => 'Fate dice have 3 faces: [+] Plus, [ ] Blank, [−] Minus. Juice uses 2dF for Fate Checks.',
			'dice.dialog.decrease' => ({required Object label}) => 'Decrease ${label}',
			'dice.dialog.increase' => ({required Object label}) => 'Increase ${label}',
			'dice.dialog.decreaseModifier' => 'Decrease modifier',
			'dice.dialog.increaseModifier' => 'Increase modifier',
			'dice.dialog.skew' => 'Skew',
			'dice.dialog.noSkew' => 'No skew',
			'dice.dialog.highSkew' => ({required Object skew}) => 'High (${skew})',
			'dice.dialog.lowSkew' => ({required Object skew}) => 'Low (${skew})',
			'dice.dialog.skewHint' => 'Skew shifts d6 results toward lower or higher values',
			'dice.dialog.advantage' => 'Advantage',
			'dice.dialog.disadvantage' => 'Disadvantage',
			'dice.dialog.modifier' => 'Modifier',
			'dice.dialog.rollPreview' => 'Roll Preview',
			'dice.dialog.roll' => 'Roll!',
			'dungeon.areaTypes.passage' => 'Passage',
			'dungeon.areaTypes.smallChamber3Doors' => 'Small Chamber: 3 Doors',
			'dungeon.areaTypes.largeChamber3Doors' => 'Large Chamber: 3 Doors',
			'dungeon.areaTypes.smallChamber2Doors' => 'Small Chamber: 2 Doors',
			'dungeon.areaTypes.smallChamber1Door' => 'Small Chamber: 1 Door',
			'dungeon.areaTypes.lockedDoor' => 'Locked Door',
			'dungeon.areaTypes.knownExpected' => 'Known / Expected',
			'dungeon.areaTypes.exitStairs' => 'Exit / Stairs',
			'dungeon.areaTypes.connection' => 'Connection to Previous Area',
			'dungeon.passages.0' => 'Dead End',
			'dungeon.passages.1' => 'Narrow Crawlspace',
			'dungeon.passages.2' => 'Bridge',
			'dungeon.passages.3' => 'Long',
			'dungeon.passages.4' => 'Wide',
			'dungeon.passages.5' => 'Expected',
			'dungeon.passages.6' => 'Right Angle Turn',
			'dungeon.passages.7' => 'Side Passage',
			'dungeon.passages.8' => '3-Way Intersection',
			'dungeon.passages.9' => '4-Way Intersection',
			'dungeon.conditions.0' => 'Partially Collapsed',
			'dungeon.conditions.1' => 'Holes in Floor',
			'dungeon.conditions.2' => 'Flooded',
			'dungeon.conditions.3' => 'Ashes / Burned',
			'dungeon.conditions.4' => 'Damaged',
			'dungeon.conditions.5' => 'Expected',
			'dungeon.conditions.6' => 'Stripped Bare',
			'dungeon.conditions.7' => 'Used as Campsite',
			'dungeon.conditions.8' => 'Converted to Other Use',
			'dungeon.conditions.9' => 'Pristine',
			'dungeon.names.types.0' => 'Catacombs',
			'dungeon.names.types.1' => 'Cavern',
			'dungeon.names.types.2' => 'Crypt',
			'dungeon.names.types.3' => 'Fortress',
			'dungeon.names.types.4' => 'Hideout',
			'dungeon.names.types.5' => 'Lair',
			'dungeon.names.types.6' => 'Mine',
			'dungeon.names.types.7' => 'Ruins',
			'dungeon.names.types.8' => 'Sanctuary',
			'dungeon.names.types.9' => 'Temple',
			'dungeon.names.descriptions.0' => 'Bloodstained',
			'dungeon.names.descriptions.1' => 'Chaotic',
			'dungeon.names.descriptions.2' => 'Endless',
			'dungeon.names.descriptions.3' => 'Fallen',
			'dungeon.names.descriptions.4' => 'Forbidden',
			'dungeon.names.descriptions.5' => 'Forgotten',
			'dungeon.names.descriptions.6' => 'Shattered',
			'dungeon.names.descriptions.7' => 'Shrouded',
			'dungeon.names.descriptions.8' => 'Silent',
			'dungeon.names.descriptions.9' => 'Unknown',
			'dungeon.names.subjects.0' => 'Blades',
			'dungeon.names.subjects.1' => 'Blight',
			'dungeon.names.subjects.2' => 'Darkness',
			'dungeon.names.subjects.3' => 'Fury',
			'dungeon.names.subjects.4' => 'Lies',
			'dungeon.names.subjects.5' => 'Madness',
			'dungeon.names.subjects.6' => 'Mist',
			'dungeon.names.subjects.7' => 'Prophecy',
			'dungeon.names.subjects.8' => 'Runes',
			'dungeon.names.subjects.9' => 'Terror',
			'dungeon.names.full' => ({required Object type, required Object description, required Object subject}) => '${type} of the ${description} ${subject}',
			'dungeon.encounters.monster' => 'Monster',
			'dungeon.encounters.naturalHazard' => 'Natural Hazard',
			'dungeon.encounters.challenge' => 'Challenge',
			'dungeon.encounters.immersion' => 'Immersion',
			'dungeon.encounters.safety' => 'Safety',
			'dungeon.encounters.known' => 'Known',
			'dungeon.encounters.trap' => 'Trap',
			'dungeon.encounters.feature' => 'Feature',
			'dungeon.encounters.key' => 'Key',
			'dungeon.encounters.treasure' => 'Treasure',
			'dungeon.monster.descriptors.0' => 'Agile',
			'dungeon.monster.descriptors.1' => 'Beast',
			'dungeon.monster.descriptors.2' => 'Clothed',
			'dungeon.monster.descriptors.3' => 'Composite',
			'dungeon.monster.descriptors.4' => 'Decayed',
			'dungeon.monster.descriptors.5' => 'Elemental',
			'dungeon.monster.descriptors.6' => 'Inscribed',
			'dungeon.monster.descriptors.7' => 'Intimidating',
			'dungeon.monster.descriptors.8' => 'Levitating',
			'dungeon.monster.descriptors.9' => 'Nightmarish',
			'dungeon.monster.abilities.0' => 'Climb',
			'dungeon.monster.abilities.1' => 'Detect',
			'dungeon.monster.abilities.2' => 'Drain',
			'dungeon.monster.abilities.3' => 'Entangle',
			'dungeon.monster.abilities.4' => 'Illusion',
			'dungeon.monster.abilities.5' => 'Immune',
			'dungeon.monster.abilities.6' => 'Magic',
			'dungeon.monster.abilities.7' => 'Paralyze',
			'dungeon.monster.abilities.8' => 'Pierce',
			'dungeon.monster.abilities.9' => 'Ranged',
			'dungeon.monster.full' => ({required Object descriptor, required Object ability}) => '${descriptor} creature with ${ability}',
			'dungeon.trap.actions.0' => 'Ambush',
			'dungeon.trap.actions.1' => 'Collapse',
			'dungeon.trap.actions.2' => 'Divert',
			'dungeon.trap.actions.3' => 'Imitate',
			'dungeon.trap.actions.4' => 'Lure',
			'dungeon.trap.actions.5' => 'Obscure',
			'dungeon.trap.actions.6' => 'Summon',
			'dungeon.trap.actions.7' => 'Surprise',
			'dungeon.trap.actions.8' => 'Surround',
			'dungeon.trap.actions.9' => 'Trigger',
			'dungeon.trap.subjects.0' => 'Alarm',
			'dungeon.trap.subjects.1' => 'Barrier',
			'dungeon.trap.subjects.2' => 'Decay',
			'dungeon.trap.subjects.3' => 'Denizen',
			'dungeon.trap.subjects.4' => 'Fall',
			'dungeon.trap.subjects.5' => 'Fire',
			'dungeon.trap.subjects.6' => 'Light',
			'dungeon.trap.subjects.7' => 'Path',
			'dungeon.trap.subjects.8' => 'Poison',
			'dungeon.trap.subjects.9' => 'Projectile',
			'dungeon.trap.full' => ({required Object action, required Object subject}) => '${action} trap with ${subject}',
			'dungeon.features.0' => 'Library',
			'dungeon.features.1' => 'Mural',
			'dungeon.features.2' => 'Mushrooms',
			'dungeon.features.3' => 'Prison',
			'dungeon.features.4' => 'Runes',
			'dungeon.features.5' => 'Shrine',
			'dungeon.features.6' => 'Storage',
			'dungeon.features.7' => 'Vault',
			'dungeon.features.8' => 'Well',
			'dungeon.features.9' => 'Workshop',
			'dungeon.detailKinds.passage' => 'Passage',
			'dungeon.detailKinds.condition' => 'Condition',
			'dungeon.detailKinds.encounter' => 'Encounter',
			'dungeon.detailKinds.feature' => 'Feature',
			'dungeon.detailKinds.naturalHazard' => 'Natural Hazard',
			'dungeon.phases.entering' => 'Entering',
			'dungeon.phases.exploring' => 'Exploring',
			'dungeon.trapOutcomes.avoid' => 'AVOID',
			'dungeon.trapOutcomes.locate' => 'LOCATE',
			'dungeon.trapOutcomes.trigger' => 'TRIGGER',
			'dungeon.trapOutcomeDescriptions.avoid' => 'You find the trap and completely bypass it. No issues.',
			'dungeon.trapOutcomeDescriptions.locate' => 'You find the trap but must disarm or bypass it.',
			'dungeon.trapOutcomeDescriptions.trigger' => 'You trigger the trap and suffer the consequences.',
			'dungeon.results.nameTitle' => 'Dungeon Name',
			'dungeon.results.phaseWithDice' => ({required Object phase, required Object dice}) => '${phase} (${dice})',
			'dungeon.results.areaTitle' => ({required Object phase}) => 'Dungeon Area (${phase})',
			'dungeon.results.fullAreaTitle' => 'Dungeon Area',
			'dungeon.results.detailTitle' => ({required Object kind}) => 'Dungeon ${kind}',
			'dungeon.results.detailWithDice' => ({required Object kind, required Object dice}) => '${kind} (${dice})',
			'dungeon.results.monsterTitle' => 'Dungeon Monster',
			'dungeon.results.trapTitle' => 'Dungeon Trap',
			'dungeon.results.encounterTitle' => 'Dungeon Encounter',
			'dungeon.results.trapProcedureTitle' => 'Trap Procedure',
			'dungeon.results.twoPassTitle.beforeDoubles' => 'Two-Pass Map (1d10@+ until 1st doubles)',
			'dungeon.results.twoPassTitle.afterDoubles' => 'Two-Pass Map (1d10@- after 1st doubles)',
			'dungeon.results.twoPassTitle.stop' => 'Two-Pass Map (2nd DOUBLES - STOP!)',
			'dungeon.results.withPassage' => ({required Object area, required Object passage}) => '${area}: ${passage}',
			'dungeon.results.doublesSwitch' => ({required Object text}) => '${text} (DOUBLES! Switch to Exploring)',
			'dungeon.results.doubles' => ({required Object text}) => '${text} (DOUBLES!)',
			'dungeon.results.withCondition' => ({required Object area, required Object condition}) => '${area} (${condition})',
			'dungeon.results.via' => ({required Object text, required Object passage}) => '${text} via ${passage}',
			'dungeon.results.secondDoubles' => ({required Object text, required Object deadEnd}) => '${text} [2nd DOUBLES - All unrevealed paths become ${deadEnd}]',
			'dungeon.results.firstDoubles' => ({required Object text}) => '${text} [DOUBLES - Switch to @- for remaining areas]',
			'dungeon.results.withDetail' => ({required Object encounter, required Object detail}) => '${encounter}: ${detail}',
			'dungeon.results.perceptionDc' => ({required Object dc}) => 'Perception DC ${dc}',
			'dungeon.results.perceptionDcEasy' => ({required Object dc}) => 'Perception DC ${dc} (Easy)',
			'dungeon.results.perceptionDcHard' => ({required Object dc}) => 'Perception DC ${dc} (Hard)',
			'dungeon.results.searching' => ({required Object pass, required Object fail}) => 'Searching (10 min, @+): Pass=${pass}, Fail=${fail}',
			'dungeon.results.passive' => ({required Object pass, required Object fail}) => 'Passive Perception: Pass=${pass}, Fail=${fail}',
			'dungeon.display.encounter' => ({required Object type}) => 'Encounter: ${type}',
			'dungeon.display.monster' => ({required Object monster}) => 'Monster: ${monster}',
			'dungeon.display.trap' => ({required Object trap}) => 'Trap: ${trap}',
			'dungeon.display.doubles' => '🎲 DOUBLES!',
			'dungeon.display.passage' => ({required Object passage}) => 'Passage: ${passage}',
			'dungeon.display.condition' => ({required Object condition}) => 'Condition: ${condition}',
			'dungeon.display.secretTreasure' => '⚡ Secret/Treasure!',
			'dungeon.display.dc' => ({required Object dc}) => 'DC ${dc}',
			'dungeon.dialog.title' => 'Dungeon Generator',
			'dungeon.dialog.resetTooltip' => 'Reset dungeon map',
			'dungeon.dialog.status.twoPassAfterDoubles' => '1d10@- (after 1st doubles)',
			'dungeon.dialog.status.twoPassBeforeDoubles' => '1d10@+ (until 1st doubles)',
			'dungeon.dialog.status.entering' => '1d10@- Entering (until doubles)',
			'dungeon.dialog.status.exploring' => '1d10@+ Exploring (after doubles)',
			'dungeon.dialog.firstDoubles' => '1st',
			'dungeon.dialog.secondDoubles' => '2nd',
			'dungeon.dialog.nameSection' => 'Dungeon Name',
			'dungeon.dialog.generateName' => 'Generate Name (3d10)',
			'dungeon.dialog.generateNameHint' => '[Dungeon] of the [Description] [Subject]',
			'dungeon.dialog.mapSection' => 'Map Generation',
			'dungeon.dialog.onePass' => 'One-Pass',
			'dungeon.dialog.twoPass' => 'Two-Pass',
			'dungeon.dialog.twoPassInfo' => 'Two-Pass: Pre-generate map, then explore\n• Start 1d10@+ → 1st doubles → 1d10@-\n• 2nd doubles → STOP (remaining = dead ends)\n• Roll encounters during exploration phase',
			'dungeon.dialog.onePassInfo' => 'One-Pass: Explore as you generate\n• Start 1d10@- → doubles → switch to 1d10@+\n• Roll encounters as you enter each room\n• Mimics "Skyrim" style: long way in, shortcut out',
			'dungeon.dialog.nextArea' => 'Next Area',
			'dungeon.dialog.layoutOnly' => ({required Object dice}) => 'Layout only (${dice})',
			'dungeon.dialog.areaAndPassage' => 'Area + Passage if applicable',
			'dungeon.dialog.secondDoublesStop' => ({required Object deadEnd}) => '🎲 2nd DOUBLES! STOP MAP GENERATION\nAll remaining paths → ${deadEnd}',
			'dungeon.dialog.firstDoublesSwitch' => '🎲 1st DOUBLES! Switching to @- for remaining areas',
			'dungeon.dialog.doublesExploring' => '🎲 DOUBLES! Switched to Exploring phase (@+)',
			'dungeon.dialog.fullArea' => 'Full Area + Condition',
			'dungeon.dialog.fullAreaTwoPassHint' => 'Area + Condition (no encounters)',
			'dungeon.dialog.fullAreaHint' => 'Area + Condition + Passage',
			'dungeon.dialog.passage' => 'Passage',
			'dungeon.dialog.passageHint' => ({required Object dice}) => 'Manual passage roll (${dice})',
			'dungeon.dialog.condition' => 'Condition',
			'dungeon.dialog.conditionHint' => ({required Object dice}) => 'Room state (${dice})',
			'dungeon.dialog.passageSettings' => 'Passage/Condition Settings',
			'dungeon.dialog.passageSettingsHint' => 'd6 = Linear/Unoccupied  •  d10 = Branching/Occupied\n@- = Smaller/Worse  •  @+ = Larger/Better',
			'dungeon.dialog.encounterSection' => 'Dungeon Encounter',
			'dungeon.dialog.encounterHeading' => '10m 1d6 (NH: d6); Trap: 10m AP@+ A/L, PP L/T',
			'dungeon.dialog.encounterSettingsHint' => 'd6 = Lingering 10+ min in unsafe area\nd10 = Entering area first time\n@+ = Better Encounters, @- = Worse',
			'dungeon.dialog.linger' => 'd6 Linger',
			'dungeon.dialog.entry' => 'd10 Entry',
			'dungeon.dialog.encounterType' => 'Encounter Type',
			'dungeon.dialog.encounterTypeHint' => ({required Object dice}) => 'What do you find? (${dice})',
			'dungeon.dialog.fullEncounter' => 'Full Encounter',
			'dungeon.dialog.fullEncounterHint' => 'Type + Monster/Trap/Feature if applicable',
			'dungeon.dialog.detailsSection' => 'Encounter Details',
			'dungeon.dialog.monster' => 'Monster (2d10)',
			'dungeon.dialog.monsterHint' => 'Descriptor + Ability',
			'dungeon.dialog.trap' => 'Trap (2d10)',
			'dungeon.dialog.trapHint' => 'Action + Subject',
			'dungeon.dialog.trapSearching' => 'Trap Procedure (Searching)',
			'dungeon.dialog.trapSearchingHint' => 'Trap + DC (10 min, @+): Pass=Avoid, Fail=Locate',
			'dungeon.dialog.trapPassive' => 'Trap Procedure (Passive)',
			'dungeon.dialog.trapPassiveHint' => 'Trap + DC (Passive): Pass=Locate, Fail=Trigger',
			'dungeon.dialog.feature' => 'Feature (1d10)',
			'dungeon.dialog.featureHint' => 'Library, Mural, Mushrooms, Prison...',
			'dungeon.dialog.trapProcedure' => 'Trap Procedure',
			'dungeon.dialog.trapProcedureSteps' => '1. BEFORE encounter: decide to search (10 min) or not\n2. If searching: Active Perception @+ vs DC\n   • Pass = AVOID (completely bypass)\n   • Fail = LOCATE (must disarm/bypass)\n3. If NOT searching: Passive Perception vs DC\n   • Pass = LOCATE (must disarm/bypass)\n   • Fail = TRIGGER (suffer consequences)\n\nNote: Lingering >10 min in non-Safety room = roll\nanother encounter (d6). Only 1 action per room is "free".',
			'dungeon.dialog.encounterReference' => 'Encounter Reference',
			'dungeon.dialog.encounterReferenceTable' => '1: Monster    6: Known\n2: Nat Hazard 7: Trap\n3: Challenge  8: Feature\n4: Immersion  9: Key\n5: Safety     0: Treasure',
			'expectationCheck.outcomes.labels.expectedIntensified' => 'Expected (Intensified)',
			'expectationCheck.outcomes.labels.expected' => 'Expected',
			'expectationCheck.outcomes.labels.nextMostExpected' => 'Next Most Expected',
			'expectationCheck.outcomes.labels.favorable' => 'Favorable',
			'expectationCheck.outcomes.labels.modifiedIdea' => 'Modified Idea',
			'expectationCheck.outcomes.labels.unfavorable' => 'Unfavorable',
			'expectationCheck.outcomes.labels.opposite' => 'Opposite',
			'expectationCheck.outcomes.labels.oppositeIntensified' => 'Opposite (Intensified)',
			'expectationCheck.outcomes.descriptions.expectedIntensified' => 'Your expectation is completely correct, with emphasis!',
			'expectationCheck.outcomes.descriptions.expected' => 'Your expectation is correct.',
			'expectationCheck.outcomes.descriptions.nextMostExpected' => 'Not your first expectation, but your second choice occurs.',
			'expectationCheck.outcomes.descriptions.favorable' => 'Your expectation is modified in a way that HELPS your character.',
			'expectationCheck.outcomes.descriptions.modifiedIdea' => 'Your expectation is altered by the Modifier + Idea below. Use them to twist what you expected.',
			'expectationCheck.outcomes.descriptions.unfavorable' => 'Your expectation is modified in a way that HURTS your character.',
			'expectationCheck.outcomes.descriptions.opposite' => 'The opposite of your expectation occurs.',
			'expectationCheck.outcomes.descriptions.oppositeIntensified' => 'The opposite of your expectation occurs, with emphasis!',
			'expectationCheck.outcomes.npcBehavior.expectedIntensified' => 'NPC does exactly what you expected, emphatically!',
			'expectationCheck.outcomes.npcBehavior.expected' => 'NPC does what you expected.',
			'expectationCheck.outcomes.npcBehavior.nextMostExpected' => 'NPC does your second-most-likely expectation.',
			'expectationCheck.outcomes.npcBehavior.favorable' => 'NPC behavior benefits you more than expected.',
			'expectationCheck.outcomes.npcBehavior.modifiedIdea' => 'The NPC\'s action is inspired by the Modifier + Idea. How does it twist their behavior?',
			'expectationCheck.outcomes.npcBehavior.unfavorable' => 'NPC behavior is less helpful than expected.',
			'expectationCheck.outcomes.npcBehavior.opposite' => 'NPC does the opposite of what you expected.',
			'expectationCheck.outcomes.npcBehavior.oppositeIntensified' => 'NPC does the opposite of what you expected, emphatically!',
			'expectationCheck.outcomes.guidance.favorable' => 'Your expectation is mostly correct, but with a twist that benefits you.',
			'expectationCheck.outcomes.guidance.unfavorable' => 'Your expectation is mostly correct, but with a twist that creates difficulty.',
			'expectationCheck.outcomes.guidance.modifiedIdea' => 'Something unexpected. Let these words inspire how your expectation twists.',
			'expectationCheck.outcomes.modifiedIdeaPrompts.0' => 'What new element does this add to the situation?',
			'expectationCheck.outcomes.modifiedIdeaPrompts.1' => 'How does this change what you expected to happen?',
			'expectationCheck.results.title' => 'Expectation Check',
			'expectationCheck.results.withMeaning' => ({required Object outcome, required Object meaning}) => '${outcome}: ${meaning}',
			'expectationCheck.display.twistedForYou' => 'Expectation twisted in your favor',
			'expectationCheck.display.twistedAgainstYou' => 'Expectation twisted against you',
			'expectationCheck.display.twistHeader' => 'Use this to twist your expectation:',
			'expectationCheck.display.modifier' => 'Modifier',
			'expectationCheck.display.idea' => 'Idea',
			'expectationCheck.display.askYourself' => 'Ask yourself:',
			'expectationCheck.dialog.title' => 'Expectation Check',
			'expectationCheck.dialog.intro' => 'Instead of asking "Is X true?", you assume X is true and test whether your expectation holds.',
			'expectationCheck.dialog.storyEvents' => 'Story Events',
			'expectationCheck.dialog.storyEventsExample' => '"The tavern is busy..."',
			'expectationCheck.dialog.npcBehavior' => 'NPC Behavior',
			'expectationCheck.dialog.npcBehaviorExample' => '"Guard will let me pass..."',
			'expectationCheck.dialog.outcomes' => '2dF Outcomes',
			'expectationCheck.dialog.chips.expectedIntensified' => 'Expected!',
			'expectationCheck.dialog.chips.expected' => 'Expected',
			'expectationCheck.dialog.chips.nextMost' => 'Next Most',
			'expectationCheck.dialog.chips.favorable' => 'Favorable*',
			'expectationCheck.dialog.chips.unfavorable' => 'Unfavorable*',
			'expectationCheck.dialog.chips.modifiedIdea' => 'Mod+Idea*',
			'expectationCheck.dialog.chips.opposite' => 'Opposite',
			'expectationCheck.dialog.chips.oppositeIntensified' => 'Opposite!',
			'expectationCheck.dialog.tooltips.favorable' => 'HELPS your character\'s situation.\nAsk: What modification benefits them?',
			'expectationCheck.dialog.tooltips.unfavorable' => 'HURTS your character\'s situation.\nAsk: What modification works against them?',
			'expectationCheck.dialog.tooltips.modifiedIdea' => 'Twist your expectation using the\nauto-rolled Modifier + Idea pair.',
			'expectationCheck.dialog.roll' => 'Roll 2dF',
			'expectationCheck.dialog.rollHint' => 'Test your expectation',
			'expectationCheck.dialog.tip' => 'Tip: Think of your most-likely AND next-most-likely outcomes before rolling!',
			'fateCheck.likelihoods.unlikely' => 'Unlikely',
			'fateCheck.likelihoods.evenOdds' => 'Even Odds',
			'fateCheck.likelihoods.likely' => 'Likely',
			'fateCheck.outcomes.labels.noAnd' => 'No, and...',
			'fateCheck.outcomes.labels.noBecause' => 'No, because...',
			'fateCheck.outcomes.labels.no' => 'No',
			'fateCheck.outcomes.labels.noBut' => 'No, but...',
			'fateCheck.outcomes.labels.unfavorable' => 'Unfavorable',
			'fateCheck.outcomes.labels.favorable' => 'Favorable',
			'fateCheck.outcomes.labels.yesBut' => 'Yes, but...',
			'fateCheck.outcomes.labels.yes' => 'Yes',
			'fateCheck.outcomes.labels.yesBecause' => 'Yes, because...',
			'fateCheck.outcomes.labels.yesAnd' => 'Yes, and...',
			'fateCheck.outcomes.descriptions.noAnd' => 'Strong No - with additional negative consequence',
			'fateCheck.outcomes.descriptions.noBecause' => 'No - discover WHY using the Intensity to scale the reason',
			'fateCheck.outcomes.descriptions.no' => 'Plain No answer (Likely/Unlikely mode)',
			'fateCheck.outcomes.descriptions.noBut' => 'No - but with a silver lining',
			'fateCheck.outcomes.descriptions.unfavorable' => 'The answer is whatever outcome would HURT your character most in this situation',
			'fateCheck.outcomes.descriptions.favorable' => 'The answer is whatever outcome would HELP your character most in this situation',
			'fateCheck.outcomes.descriptions.yesBut' => 'Yes - but with a complication',
			'fateCheck.outcomes.descriptions.yes' => 'Plain Yes answer (Likely/Unlikely mode)',
			'fateCheck.outcomes.descriptions.yesBecause' => 'Yes - discover WHY using the Intensity to scale the reason',
			'fateCheck.outcomes.descriptions.yesAnd' => 'Strong Yes - with additional benefit',
			'fateCheck.outcomes.guidance.favorable' => 'Consider your character\'s current goal. What answer would help them succeed?',
			'fateCheck.outcomes.guidance.unfavorable' => 'Consider your character\'s current goal. What answer would create the most difficulty?',
			'fateCheck.outcomes.guidance.yesBecause' => 'Yes! Now use the Intensity to craft a reason WHY. Higher = more significant reason.',
			'fateCheck.outcomes.guidance.noBecause' => 'No. Now use the Intensity to craft a reason WHY. Higher = more significant reason.',
			'fateCheck.outcomes.examples.favorable.0' => 'Looking for someone? → "No, not busy" (easy to spot them)',
			'fateCheck.outcomes.examples.favorable.1' => 'Trying to hide? → "Yes, busy" (easier to blend in)',
			'fateCheck.outcomes.examples.unfavorable.0' => 'Looking for someone? → "Yes, busy" (hard to find them)',
			'fateCheck.outcomes.examples.unfavorable.1' => 'Trying to hide? → "No, not busy" (you stand out)',
			'fateCheck.outcomes.examples.yesBecause.0' => 'Minor (1-2): "Yes, busier than usual - birthday party"',
			'fateCheck.outcomes.examples.yesBecause.1' => 'Major (5-6): "Yes, packed tight - popular band playing!"',
			'fateCheck.outcomes.examples.noBecause.0' => 'Minor (1-2): "No, quieter than normal - slow afternoon"',
			'fateCheck.outcomes.examples.noBecause.1' => 'Major (5-6): "No, completely empty - everyone fled town"',
			'fateCheck.triggers.labels.randomEvent' => 'Random Event!',
			'fateCheck.triggers.labels.invalidAssumption' => 'Invalid Assumption!',
			'fateCheck.triggers.descriptions.randomEvent' => 'Something unexpected happens. See the auto-rolled Random Event below.',
			'fateCheck.triggers.descriptions.invalidAssumption' => 'Something about your question was built on a false assumption. Re-examine what you thought was true.',
			'fateCheck.triggers.invalidAssumptionGuidance' => 'What did you assume to be true in your question? That assumption is wrong - discover why.',
			'fateCheck.triggers.invalidAssumptionExamples.0' => '"Is the tavern busy?" → The tavern is closed',
			'fateCheck.triggers.invalidAssumptionExamples.1' => '"Is the mushroom poisonous?" → It\'s not a mushroom at all',
			'fateCheck.intensities.0' => 'Minimal',
			'fateCheck.intensities.1' => 'Minor',
			'fateCheck.intensities.2' => 'Mundane',
			'fateCheck.intensities.3' => 'Moderate',
			'fateCheck.intensities.4' => 'Major',
			'fateCheck.intensities.5' => 'Maximum',
			'fateCheck.intensityUnknown' => 'Unknown',
			'fateCheck.becauseExamples.0' => 'Minimal: The reason is barely relevant, a trivial detail or weak justification.',
			'fateCheck.becauseExamples.1' => 'Minor: The reason is small, a slight influence or minor factor.',
			'fateCheck.becauseExamples.2' => 'Mundane: The reason is ordinary, a typical or expected cause.',
			'fateCheck.becauseExamples.3' => 'Moderate: The reason is significant, a clear and meaningful cause.',
			'fateCheck.becauseExamples.4' => 'Major: The reason is dramatic, a strong and impactful justification.',
			'fateCheck.becauseExamples.5' => 'Maximum: The reason is overwhelming, a total or game-changing cause.',
			'fateCheck.becausePrompts.0' => 'Because... it barely matters. (e.g. a passing comment, a weak wind, a minor distraction)',
			'fateCheck.becausePrompts.1' => 'Because... something small tipped the scales. (e.g. a subtle clue, a minor obstacle)',
			'fateCheck.becausePrompts.2' => 'Because... it was the expected outcome. (e.g. routine, average, what you thought would happen)',
			'fateCheck.becausePrompts.3' => 'Because... a clear reason stands out. (e.g. a strong clue, a direct cause, a meaningful event)',
			'fateCheck.becausePrompts.4' => 'Because... something dramatic happened. (e.g. a major twist, a powerful force, a big reveal)',
			'fateCheck.becausePrompts.5' => 'Because... the reason is overwhelming. (e.g. fate intervenes, a total reversal, a game-changer)',
			'fateCheck.results.title' => ({required Object likelihood}) => 'Fate Check (${likelihood})',
			'fateCheck.results.join' => ({required Object first, required Object second}) => '${first} + ${second}',
			'fateCheck.display.helpsCharacter' => 'What helps your character?',
			'fateCheck.display.hurtsCharacter' => 'What hurts your character?',
			'fateCheck.display.examples' => 'Examples:',
			'fateCheck.display.wrongAssumption' => 'What assumption was wrong?',
			'fateCheck.display.why' => ({required Object intensity, required Object value}) => 'Why? Intensity: ${intensity} (${value})',
			'fateCheck.display.scaleMin' => 'Minor',
			'fateCheck.display.scaleMax' => 'Major',
			'fateCheck.display.intensity' => ({required Object intensity}) => 'Intensity: ${intensity}',
			'fateCheck.display.focus' => ({required Object focus}) => 'Focus: ${focus}',
			'fateCheck.display.event' => ({required Object modifier, required Object idea}) => '${modifier} ${idea}',
			'fateCheck.fateRoll.positive' => ({required Object total}) => 'Positive (+${total})',
			'fateCheck.fateRoll.negative' => ({required Object total}) => 'Negative (${total})',
			'fateCheck.fateRoll.neutral' => 'Neutral (0)',
			'fateCheck.dialog.title' => 'Fate Check',
			'fateCheck.dialog.intro' => 'Ask a Yes/No question about the world. The dice will answer with intensity and nuance.',
			'fateCheck.dialog.howLikely' => 'How likely is it?',
			'fateCheck.dialog.unlikelyHint' => 'If either die is −, result is No-like',
			'fateCheck.dialog.evenOddsHint' => 'Standard 50/50 interpretation',
			'fateCheck.dialog.likelyHint' => 'If either die is +, result is Yes-like',
			'fateCheck.dialog.quickReference' => 'Quick Reference',
			'fateCheck.dialog.reference.yesAnd' => 'Yes And',
			'fateCheck.dialog.reference.yesBecause' => 'Yes Because*',
			'fateCheck.dialog.reference.yesBut' => 'Yes But',
			'fateCheck.dialog.reference.favorable' => 'Favorable*',
			'fateCheck.dialog.reference.randomEvent' => 'Random Event',
			'fateCheck.dialog.reference.invalid' => 'Invalid*',
			'fateCheck.dialog.reference.unfavorable' => 'Unfavorable*',
			'fateCheck.dialog.reference.noBut' => 'No But',
			'fateCheck.dialog.reference.noBecause' => 'No Because*',
			'fateCheck.dialog.reference.noAnd' => 'No And',
			'fateCheck.dialog.tooltips.because' => 'Use Intensity to scale the reason WHY',
			'fateCheck.dialog.tooltips.favorable' => 'Answer = what HELPS your character',
			'fateCheck.dialog.tooltips.invalid' => 'Your question has a false assumption',
			'fateCheck.dialog.tooltips.unfavorable' => 'Answer = what HURTS your character',
			'fateCheck.dialog.diceInfo' => '2dF (Primary + Secondary) + 1d6 Intensity',
			'home.appTitle' => 'JuiceRoll',
			'home.brandShort' => 'Juice',
			'home.aboutButton' => 'About Juice Roll',
			'home.loadingSession' => 'Loading session...',
			'home.sessionUnavailable' => 'Session data is unavailable',
			'home.storageErrorTooltip' => 'Session storage error',
			'home.sessionNotSaved' => 'Session Not Saved',
			'home.clearHistory.title' => 'Clear History?',
			'home.clearHistory.message' => 'This will remove all roll history for this session.',
			'home.newSession.title' => 'New Session',
			'home.newSession.nameLabel' => 'Session Name',
			'home.newSession.nameHint' => 'e.g., Dungeon Crawl',
			'home.newSession.notesLabel' => 'Notes (optional)',
			'home.newSession.notesHint' => 'e.g., Level 3 fighter',
			'home.snackbar.sessionCreated' => ({required Object name}) => 'Created session: ${name}',
			'home.snackbar.sessionDeleted' => ({required Object name}) => 'Deleted session: ${name}',
			'home.snackbar.sessionImported' => ({required Object name}) => 'Imported session: ${name}',
			'home.snackbar.sessionCopied' => 'Session copied to clipboard! Paste it somewhere safe to back up.',
			'home.snackbar.sessionCopyFailed' => 'Session could not be copied',
			'home.snackbar.noSessionInClipboard' => 'No valid session data found in clipboard',
			'home.snackbar.allSessionsCopied' => 'All sessions copied to the clipboard',
			'home.snackbar.sessionsCopyFailed' => 'Sessions could not be copied',
			'home.snackbar.noBackupInClipboard' => 'No valid Juice Roll backup found in the clipboard',
			'home.snackbar.sessionsImported' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Imported ${n} session', other: 'Imported ${n} sessions', ), 
			'home.selectSession' => ({required Object name}) => 'Select session: ${name}',
			'home.buttons.details' => 'Details',
			'home.buttons.immerse' => 'Immerse',
			'home.buttons.fate' => 'Fate',
			'home.buttons.scene' => 'Scene',
			'home.buttons.expect' => 'Expect',
			'home.buttons.scale' => 'Scale',
			'home.buttons.interrupt' => 'Interrupt',
			'home.buttons.meaning' => 'Meaning',
			'home.buttons.name' => 'Name',
			'home.buttons.random' => 'Random',
			'home.buttons.quest' => 'Quest',
			'home.buttons.challenge' => 'Challenge',
			'home.buttons.price' => 'Price',
			'home.buttons.wilderness' => 'Wilderness',
			'home.buttons.monster' => 'Monster',
			'home.buttons.npc' => 'NPC',
			'home.buttons.dialog' => 'Dialog',
			'home.buttons.settlement' => 'Settlement',
			'home.buttons.treasure' => 'Treasure',
			'home.buttons.dungeon' => 'Dungeon',
			'home.buttons.location' => 'Location',
			'home.buttons.npcTalk' => 'NPC Talk',
			'home.buttons.abstract' => 'Abstract',
			'home.buttons.dice' => 'Dice',
			'home.history.title' => 'Roll History',
			'home.history.clearButton' => 'Clear roll history',
			'home.history.clearTooltip' => 'Clear History',
			'home.history.empty' => 'No rolls yet',
			'home.history.emptyHint' => 'Tap an oracle button to begin',
			'home.history.loadingMore' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Loading more... (${n} remaining)', other: 'Loading more... (${n} remaining)', ), 
			'home.history.details.dice' => ({required Object dice}) => 'Dice: ${dice}',
			'home.history.details.total' => ({required Object total}) => 'Total: ${total}',
			'home.history.details.result' => ({required Object result}) => 'Result: ${result}',
			'home.history.details.rolledAt' => ({required Object time}) => 'Rolled at ${time}',
			'home.history.details.setPosition' => 'Set as Current Position',
			'home.history.details.positionSet' => ({required Object position}) => '📍 Set position: ${position}',
			'icons.results.title' => 'Abstract Icons',
			'icons.display.grid' => ({required Object row, required Object column}) => 'Grid: (${row}, ${column})',
			'icons.dialog.title' => 'Abstract Icons',
			'icons.dialog.tagline' => 'Visual Inspiration • Symbol Interpretation',
			'icons.dialog.intro' => 'Roll 1d10 + 1d6 to pick an icon. These abstract images can be used for inspiration instead of words. Inspired by Rory\'s Story Cubes.',
			'icons.dialog.iconGrid' => 'Icon Grid',
			'icons.dialog.gridSize' => '10 × 6 = 60 icons',
			'icons.dialog.rowDie' => '1d10 → Row',
			'icons.dialog.columnDie' => '1d6 → Col',
			'icons.dialog.uses' => 'Uses',
			'icons.dialog.useMeaning' => 'Alternative to word-based meaning tables',
			'icons.dialog.useInspiration' => 'Visual inspiration for scenes or encounters',
			'icons.dialog.useInterpret' => 'Interpret the symbol in your current context',
			'icons.dialog.useMultiple' => 'Use multiple icons for complex situations',
			'icons.dialog.roll' => 'Roll 1d10 + 1d6',
			'icons.dialog.gridReference' => 'Rows: 1-9, 0  •  Columns: 1-6',
			'immersion.senses.see' => 'See',
			'immersion.senses.hear' => 'Hear',
			'immersion.senses.smell' => 'Smell',
			'immersion.senses.feel' => 'Feel',
			'immersion.details.see.0' => 'Broken',
			'immersion.details.see.1' => 'Colorful',
			'immersion.details.see.2' => 'Discarded',
			'immersion.details.see.3' => 'Edible',
			'immersion.details.see.4' => 'Liquid',
			'immersion.details.see.5' => 'Natural',
			'immersion.details.see.6' => 'Odd',
			_ => null,
		} ?? switch (path) {
			'immersion.details.see.7' => 'Round',
			'immersion.details.see.8' => 'Shiny',
			'immersion.details.see.9' => 'Written',
			'immersion.details.hear.0' => 'Dripping',
			'immersion.details.hear.1' => 'Fire',
			'immersion.details.hear.2' => 'Footsteps',
			'immersion.details.hear.3' => 'Growling',
			'immersion.details.hear.4' => 'Laughter',
			'immersion.details.hear.5' => 'Music',
			'immersion.details.hear.6' => 'Scratching',
			'immersion.details.hear.7' => 'Silence',
			'immersion.details.hear.8' => 'Talking',
			'immersion.details.hear.9' => 'Wind',
			'immersion.details.smell.0' => 'Alcohol',
			'immersion.details.smell.1' => 'Blood',
			'immersion.details.smell.2' => 'Smoke',
			'immersion.details.smell.3' => 'Cooking',
			'immersion.details.smell.4' => 'Decay',
			'immersion.details.smell.5' => 'Dust',
			'immersion.details.smell.6' => 'Flowers',
			'immersion.details.smell.7' => 'Leather',
			'immersion.details.smell.8' => 'Oil',
			'immersion.details.smell.9' => 'Soil',
			'immersion.details.feel.0' => 'Cold',
			'immersion.details.feel.1' => 'Damp',
			'immersion.details.feel.2' => 'Flexible',
			'immersion.details.feel.3' => 'Furry',
			'immersion.details.feel.4' => 'Rough',
			'immersion.details.feel.5' => 'Sharp',
			'immersion.details.feel.6' => 'Slippery',
			'immersion.details.feel.7' => 'Smooth',
			'immersion.details.feel.8' => 'Sticky',
			'immersion.details.feel.9' => 'Warm',
			'immersion.where.0' => 'Above',
			'immersion.where.1' => 'Behind',
			'immersion.where.2' => 'In Front',
			'immersion.where.3' => 'In The Air',
			'immersion.where.4' => 'In The Distance',
			'immersion.where.5' => 'In The Next Room',
			'immersion.where.6' => 'In The Shadows',
			'immersion.where.7' => 'Next To You',
			'immersion.where.8' => 'On The Ground',
			'immersion.where.9' => 'Under',
			'immersion.negativeEmotions.0' => 'Despair',
			'immersion.negativeEmotions.1' => 'Panic',
			'immersion.negativeEmotions.2' => 'Fear',
			'immersion.negativeEmotions.3' => 'Disgust',
			'immersion.negativeEmotions.4' => 'Anger',
			'immersion.negativeEmotions.5' => 'Sadness',
			'immersion.negativeEmotions.6' => 'Arrogance',
			'immersion.negativeEmotions.7' => 'Confusion',
			'immersion.negativeEmotions.8' => 'Apathy',
			'immersion.negativeEmotions.9' => 'Deja Vu',
			'immersion.positiveEmotions.0' => 'Hope',
			'immersion.positiveEmotions.1' => 'Relief',
			'immersion.positiveEmotions.2' => 'Courage',
			'immersion.positiveEmotions.3' => 'Desire',
			'immersion.positiveEmotions.4' => 'Calm',
			'immersion.positiveEmotions.5' => 'Joy',
			'immersion.positiveEmotions.6' => 'Selflessness',
			'immersion.positiveEmotions.7' => 'Clarity',
			'immersion.positiveEmotions.8' => 'Nostalgia',
			'immersion.positiveEmotions.9' => 'Awe',
			'immersion.causes.0' => 'help is on the way',
			'immersion.causes.1' => 'it is getting closer',
			'immersion.causes.2' => 'it may be valuable',
			'immersion.causes.3' => 'of a childhood event',
			'immersion.causes.4' => 'of a recent memory',
			'immersion.causes.5' => 'the source is unknown',
			'immersion.causes.6' => 'then it is suddenly gone',
			'immersion.causes.7' => 'you recognize it',
			'immersion.causes.8' => 'you were warned about it',
			'immersion.causes.9' => 'you weren\'t expecting it',
			'immersion.results.sensoryTitle' => 'Sensory Detail',
			'immersion.results.emotionalTitle' => 'Emotional Atmosphere',
			'immersion.results.fullTitle' => 'Full Immersion',
			'immersion.results.sensory' => ({required Object sense, required Object detail, required Object where}) => 'You ${sense} something ${detail} ${where}',
			'immersion.results.emotional' => ({required Object emotion, required Object cause}) => 'It causes ${emotion} because ${cause}',
			'immersion.results.full' => ({required Object sense, required Object detail, required Object where, required Object emotion, required Object cause}) => 'You ${sense} something ${detail} ${where}, and it causes ${emotion} because ${cause}',
			'immersion.display.sensory' => ({required InlineSpan sense, required InlineSpan detail, required InlineSpan where}) => TextSpan(children: [ const TextSpan(text: 'You '), sense, const TextSpan(text: ' something '), detail, const TextSpan(text: ' '), where, ]), 
			'immersion.display.causes' => ({required InlineSpan emotion}) => TextSpan(children: [ const TextSpan(text: 'It causes '), emotion, ]), 
			'immersion.display.because' => ({required InlineSpan cause}) => TextSpan(children: [ const TextSpan(text: 'because '), cause, ]), 
			'immersion.display.versus' => ({required Object emotion}) => '(vs ${emotion})',
			'immersion.display.positive' => 'Positive',
			'immersion.display.negative' => 'Negative',
			'immersion.display.closer' => 'Closer',
			'immersion.display.further' => 'Further',
			'immersion.dialog.title' => 'Immersion',
			'immersion.dialog.subtitle' => 'Be your character',
			'immersion.dialog.intro' => 'See what they see, feel what they feel. Perfect when you\'re "stuck" — provides hints about the environment.',
			'immersion.dialog.fullTitle' => 'Full Immersion',
			'immersion.dialog.complete' => 'COMPLETE',
			'immersion.dialog.fullQuote' => '"You [sense] something [detail] [where], and it causes [emotion] because [cause]"',
			'immersion.dialog.fullHint' => '5d10 + 1dF → Complete sensory experience',
			'immersion.dialog.sensoryTitle' => 'Sensory Detail',
			'immersion.dialog.sense' => 'Sense',
			'immersion.dialog.senseValues' => 'See (1-3), Hear (4-6), Smell (7-8), Feel (9-0)',
			'immersion.dialog.detail' => 'Detail',
			'immersion.dialog.detailValues' => 'Based on sense (Broken, Colorful, Shiny...)',
			'immersion.dialog.where' => 'Where',
			'immersion.dialog.whereValues' => 'Above, Behind, In The Distance, Next To You...',
			'immersion.dialog.diceReference' => ({required Object label}) => '${label} → ',
			'immersion.dialog.sensoryHint' => '3d10 → "You [sense] something [detail] [where]"',
			'immersion.dialog.closer' => 'Closer',
			'immersion.dialog.nearYou' => 'Near you',
			'immersion.dialog.further' => 'Further',
			'immersion.dialog.farAway' => 'Far away',
			'immersion.dialog.distantSenses' => 'Distant Senses Only',
			'immersion.dialog.distantSensesHint' => 'd6 → See or Hear only (exploration/scouting)',
			'immersion.dialog.emotionalTitle' => 'Emotional Atmosphere',
			'immersion.dialog.polarity' => 'polarity: (−/blank) negative, (+) positive',
			'immersion.dialog.opposites' => 'Emotions paired as opposites: Despair↔Hope, Fear↔Courage, Anger↔Calm...',
			'immersion.dialog.basicSix' => 'Basic 6: Joy, Sadness, Fear, Anger, Disgust, Surprise',
			'immersion.dialog.emotionalHint' => '2d10 + 1dF → "It causes [emotion] because [cause]"',
			'immersion.dialog.positive' => 'Positive',
			'immersion.dialog.hopeful' => 'Hopeful',
			'immersion.dialog.negative' => 'Negative',
			'immersion.dialog.darker' => 'Darker',
			'immersion.dialog.basicEmotions' => 'Basic Emotions Only',
			'immersion.dialog.basicEmotionsHint' => 'd6 → Joy, Sadness, Fear, Anger, Disgust, Surprise',
			'immersion.dialog.example' => '"You see something discarded behind you, and it causes joy because you were warned about it"',
			'ironsworn.outcomes.strongHit' => 'Strong Hit',
			'ironsworn.outcomes.weakHit' => 'Weak Hit',
			'ironsworn.outcomes.miss' => 'Miss',
			'ironsworn.outcomeDescriptions.strongHit' => 'Your action score beats both challenge dice. You succeed!',
			'ironsworn.outcomeDescriptions.weakHit' => 'Your action score beats one challenge die. Success with a cost or complication.',
			'ironsworn.outcomeDescriptions.miss' => 'Your action score beats neither die. You fail or face a serious setback.',
			'ironsworn.odds.almostCertain' => 'Almost Certain',
			'ironsworn.odds.likely' => 'Likely',
			'ironsworn.odds.fiftyFifty' => '50/50',
			'ironsworn.odds.unlikely' => 'Unlikely',
			'ironsworn.odds.smallChance' => 'Small Chance',
			'ironsworn.oddsShort.almostCertain' => 'AC',
			'ironsworn.oddsShort.likely' => 'L',
			'ironsworn.oddsShort.fiftyFifty' => '50/50',
			'ironsworn.oddsShort.unlikely' => 'UL',
			'ironsworn.oddsShort.smallChance' => 'SC',
			'ironsworn.yesOnRange' => ({required Object from}) => 'Yes on ${from}-100',
			'ironsworn.results.actionTitle' => 'Action Roll',
			'ironsworn.results.actionTitleWithBonus' => ({required Object bonus}) => 'Action Roll ${bonus}',
			'ironsworn.results.progressTitle' => 'Progress Roll',
			'ironsworn.results.oracleTitle' => 'Oracle Roll',
			'ironsworn.results.oracleTableTitle' => ({required Object table}) => 'Oracle: ${table}',
			'ironsworn.results.yesNoTitle' => ({required Object odds}) => 'Ask the Oracle (${odds})',
			'ironsworn.results.cursedTitle' => 'Cursed Oracle Roll',
			'ironsworn.results.cursedTableTitle' => ({required Object table}) => 'Cursed Oracle: ${table}',
			'ironsworn.results.momentumBurnTitle' => 'Action Roll (Momentum Burn)',
			'ironsworn.results.withMatch' => ({required Object outcome}) => '${outcome} with a Match!',
			'ironsworn.results.oracleMatch' => ({required Object roll}) => '${roll} (Match - Twist!)',
			'ironsworn.results.answers.yes' => 'Yes',
			'ironsworn.results.answers.no' => 'No',
			'ironsworn.results.answers.extremeYes' => 'Yes! (Extreme/Twist)',
			'ironsworn.results.answers.extremeNo' => 'No! (Extreme/Twist)',
			'ironsworn.results.cursedMatch' => ({required Object roll}) => '${roll} + Match',
			'ironsworn.results.cursedTriggered' => ({required Object roll}) => '${roll} + CURSED!',
			'ironsworn.results.cursedMatchTriggered' => ({required Object roll}) => '${roll} + Match + CURSED!',
			'ironsworn.results.burnUpgraded' => ({required Object original, required Object burned}) => '${original} → ${burned} (Momentum Burned!)',
			'ironsworn.results.burnKept' => ({required Object outcome, required Object momentum}) => '${outcome} (Momentum: ${momentum})',
			'ironsworn.display.versus' => 'vs',
			'ironsworn.display.progress' => 'Progress',
			'ironsworn.display.yes' => 'YES',
			'ironsworn.display.no' => 'NO',
			'ironsworn.display.extremeResult' => 'Extreme Result!',
			'ironsworn.display.cursedDie' => 'Cursed d10:',
			'ironsworn.display.curseTriggered' => 'CURSE TRIGGERED!',
			'ironsworn.display.curseHint' => 'Draw from curse deck or consult curse table',
			'ironsworn.display.burned' => 'Burned!',
			'ironsworn.display.match' => 'Match!',
			'ironsworn.dialog.rollKinds.action' => 'Action',
			'ironsworn.dialog.rollKinds.progress' => 'Progress',
			'ironsworn.dialog.rollKinds.oracle' => 'Oracle',
			'ironsworn.dialog.rollKinds.yesNo' => 'Yes/No',
			'ironsworn.dialog.rollKinds.cursed' => 'Cursed',
			'ironsworn.dialog.rollKindHints.action' => '1d6 + stat vs 2d10',
			'ironsworn.dialog.rollKindHints.progress' => 'Progress vs 2d10',
			'ironsworn.dialog.rollKindHints.oracle' => 'd6/d20/d100 lookup',
			'ironsworn.dialog.rollKindHints.yesNo' => 'Ask the Oracle',
			'ironsworn.dialog.rollKindHints.cursed' => 'Sundered Isles d10',
			'ironsworn.dialog.stat' => 'Stat',
			'ironsworn.dialog.adds' => 'Adds',
			'ironsworn.dialog.actionInfo' => 'Roll 1d6 + Stat + Adds vs 2d10 challenge dice.\n• Strong Hit: Beat both dice\n• Weak Hit: Beat one die\n• Miss: Beat neither\n• Match: Both challenge dice show same value',
			'ironsworn.dialog.momentumBurn' => 'Momentum Burn',
			'ironsworn.dialog.decreaseMomentum' => 'Decrease momentum',
			'ironsworn.dialog.increaseMomentum' => 'Increase momentum',
			'ironsworn.dialog.momentumHint' => 'Burn momentum to replace action score with momentum value.',
			'ironsworn.dialog.progressScore' => 'Progress Score',
			'ironsworn.dialog.progressInfo' => 'Compare your progress score (0-10) vs 2d10 challenge dice.\nUsed for Fulfill Your Vow, Reach a Milestone, etc.\n• Strong Hit: Beat both dice\n• Weak Hit: Beat one die\n• Miss: Beat neither',
			'ironsworn.dialog.oracleDice.d6' => 'Simple oracles',
			'ironsworn.dialog.oracleDice.d20' => 'Character oracles',
			'ironsworn.dialog.oracleDice.d100' => 'Standard oracles',
			'ironsworn.dialog.oracleInfo' => 'Roll for Ironsworn/Starforged oracle tables.\n• d6: Simple result tables (1-6)\n• d20: Character/creature oracles\n• d100: Standard percentile oracles',
			'ironsworn.dialog.selectOdds' => 'Select Odds',
			'ironsworn.dialog.yesOnThreshold' => ({required Object threshold}) => 'Yes on ${threshold}+',
			'ironsworn.dialog.yesNoInfo' => 'Ask the Oracle a yes/no question.\nRoll d100 and compare against the threshold based on odds.',
			'ironsworn.dialog.sunderedIsles' => 'Sundered Isles',
			'ironsworn.dialog.cursedTagline' => 'Cursed Die adds danger to oracle rolls',
			'ironsworn.dialog.cursedInfo' => 'Roll d100 for the oracle + d10 cursed die.\n• 10 on cursed die = Curse triggers!\n• Draw from your curse deck or consult curse table.\nUsed in Sundered Isles for supernatural peril.',
			'ironsworn.dialog.preview.action' => ({required Object dice}) => '${dice} vs 2d10',
			'ironsworn.dialog.preview.actionWithMomentum' => ({required Object dice, required Object momentum}) => '${dice} vs 2d10 (M:${momentum})',
			'ironsworn.dialog.preview.progress' => ({required Object progress}) => '${progress} vs 2d10',
			'ironsworn.dialog.preview.yesNo' => ({required Object odds}) => 'd100 ${odds}',
			'ironsworn.dialog.preview.cursed' => 'd100 + Cursed d10',
			'location.directions.north' => 'North',
			'location.directions.northEast' => 'North-East',
			'location.directions.east' => 'East',
			'location.directions.southEast' => 'South-East',
			'location.directions.south' => 'South',
			'location.directions.southWest' => 'South-West',
			'location.directions.west' => 'West',
			'location.directions.northWest' => 'North-West',
			'location.directions.center' => 'Center',
			'location.distances.center' => 'Center',
			'location.distances.close' => 'Close',
			'location.distances.far' => 'Far',
			'location.compassLetters.north' => 'N',
			'location.compassLetters.east' => 'E',
			'location.compassLetters.south' => 'S',
			'location.compassLetters.west' => 'W',
			'location.here' => 'Here (Center)',
			'location.compass' => ({required Object direction, required Object distance}) => '${direction}, ${distance}',
			'location.zoom' => ({required Object row, required Object column}) => 'Grid position [${row},${column}]',
			'location.results.title' => 'Location Grid',
			'location.display.grid' => ({required Object row, required Object column}) => 'Grid [${row},${column}]',
			'location.dialog.title' => 'Location Grid',
			'location.dialog.intro' => 'A 5×5 bullseye grid. Roll 1d100 to get both a direction and a distance.',
			'location.dialog.compassTitle' => 'Compass Method',
			'location.dialog.compassDescription' => 'Imagine your PC at the center. Roll to get:\n• Direction (N, S, E, W, NE, NW, SE, SW)\n• Distance (Close or Far based on ring)',
			'location.dialog.compassUseFor' => 'Next town, hex population, travel days, roads',
			'location.dialog.zoomTitle' => 'Zoom Method',
			'location.dialog.zoomDescription' => 'Use iterative zooming:\n1. Grid overlays world map → roll to zoom in\n2. Grid overlays region → roll again\n3. Grid overlays settlement → roll for building\n4. Keep zooming until you have your answer',
			'location.dialog.zoomUseFor' => 'Remote Events, hidden treasure locations',
			'location.dialog.roll' => 'Roll 1d100',
			'meaning.adjectives.0' => 'Ancient',
			'meaning.adjectives.1' => 'Betray',
			'meaning.adjectives.2' => 'Conceal',
			'meaning.adjectives.3' => 'Dangerous',
			'meaning.adjectives.4' => 'Helpful',
			'meaning.adjectives.5' => 'Loud',
			'meaning.adjectives.6' => 'Powerful',
			'meaning.adjectives.7' => 'Reveal',
			'meaning.adjectives.8' => 'Transform',
			'meaning.adjectives.9' => 'Unexpected',
			'meaning.adjectives.10' => 'Artificial',
			'meaning.adjectives.11' => 'Burning',
			'meaning.adjectives.12' => 'Communicate',
			'meaning.adjectives.13' => 'Deceive',
			'meaning.adjectives.14' => 'Dirty',
			'meaning.adjectives.15' => 'Disagreeable',
			'meaning.adjectives.16' => 'Oppose',
			'meaning.adjectives.17' => 'Peaceful',
			'meaning.adjectives.18' => 'Reassuring',
			'meaning.adjectives.19' => 'Specialized',
			'meaning.nouns.0' => 'Burden',
			'meaning.nouns.1' => 'Complexity',
			'meaning.nouns.2' => 'Conflict',
			'meaning.nouns.3' => 'Control',
			'meaning.nouns.4' => 'Direction',
			'meaning.nouns.5' => 'Happiness',
			'meaning.nouns.6' => 'Memory',
			'meaning.nouns.7' => 'Move',
			'meaning.nouns.8' => 'Shadow',
			'meaning.nouns.9' => 'Trust',
			'meaning.nouns.10' => 'Assist',
			'meaning.nouns.11' => 'Break',
			'meaning.nouns.12' => 'Command',
			'meaning.nouns.13' => 'Delay',
			'meaning.nouns.14' => 'Duration',
			'meaning.nouns.15' => 'Failure',
			'meaning.nouns.16' => 'Fight',
			'meaning.nouns.17' => 'Leave',
			'meaning.nouns.18' => 'Sacrifice',
			'meaning.nouns.19' => 'Threshold',
			'meaning.phrase' => ({required Object adjective, required Object noun}) => '${adjective} ${noun}',
			'meaning.results.title' => 'Discover Meaning',
			'monster.monsters.0.0' => 'Wolf',
			'monster.monsters.0.1' => 'Ice Mephit',
			'monster.monsters.0.2' => 'Winter Wolf',
			'monster.monsters.0.3' => 'Yeti',
			'monster.monsters.0.4' => 'Werebear',
			'monster.monsters.1.0' => 'Skeleton',
			'monster.monsters.1.1' => 'Warhorse Skeleton',
			'monster.monsters.1.2' => 'Wight',
			'monster.monsters.1.3' => 'Nightmare',
			'monster.monsters.1.4' => 'Wraith',
			'monster.monsters.2.0' => 'Drow',
			'monster.monsters.2.1' => 'Giant Spider',
			'monster.monsters.2.2' => 'Quaggoth',
			'monster.monsters.2.3' => 'Phase Spider',
			'monster.monsters.2.4' => 'Drider',
			'monster.monsters.3.0' => 'Goblin',
			'monster.monsters.3.1' => 'Worg',
			'monster.monsters.3.2' => 'Hobgoblin',
			'monster.monsters.3.3' => 'Bugbear',
			'monster.monsters.3.4' => 'Hobgoblin Captain',
			'monster.monsters.4.0' => 'Orc',
			'monster.monsters.4.1' => 'Orog',
			'monster.monsters.4.2' => 'Orc Eye of Gruumsh',
			'monster.monsters.4.3' => 'Troll',
			'monster.monsters.4.4' => 'Orc War Chief',
			'monster.monsters.5.0' => 'Kobold',
			'monster.monsters.5.1' => 'Giant Weasel',
			'monster.monsters.5.2' => 'Winged Kobold',
			'monster.monsters.5.3' => 'Stirge',
			'monster.monsters.5.4' => 'Young Dragon',
			'monster.monsters.6.0' => 'Lizardfolk',
			'monster.monsters.6.1' => 'Giant Lizard',
			'monster.monsters.6.2' => 'Lizardfolk Shaman',
			'monster.monsters.6.3' => 'Giant Crocodile',
			'monster.monsters.6.4' => 'Lizard King',
			'monster.monsters.7.0' => 'Zombie',
			'monster.monsters.7.1' => 'Ghoul',
			'monster.monsters.7.2' => 'Mummy',
			'monster.monsters.7.3' => 'Ogre Zombie',
			'monster.monsters.7.4' => 'Vampire Spawn',
			'monster.monsters.8.0' => 'Yuan-ti Pureblood',
			'monster.monsters.8.1' => 'Cockatrice',
			'monster.monsters.8.2' => 'Yuan-ti Malison',
			'monster.monsters.8.3' => 'Basilisk',
			'monster.monsters.8.4' => 'Medusa',
			'monster.monsters.9.0' => 'Gnoll',
			'monster.monsters.9.1' => 'Giant Hyena',
			'monster.monsters.9.2' => 'Gnoll Pack Lord',
			'monster.monsters.9.3' => 'Jackalwere',
			'monster.monsters.9.4' => 'Lamia',
			'monster.monsters.10.0' => 'Twig Blight',
			'monster.monsters.10.1' => 'Needle Blight',
			'monster.monsters.10.2' => 'Vine Blight',
			'monster.monsters.10.3' => 'Shambling Mound',
			'monster.monsters.10.4' => 'Green Hag',
			'monster.monsters.11.0' => 'Bandit',
			'monster.monsters.11.1' => 'Thug',
			'monster.monsters.11.2' => 'Scout',
			'monster.monsters.11.3' => 'Veteran',
			'monster.monsters.11.4' => 'Bandit Captain',
			'monster.halfCr' => ({required Object name}) => '${name} (½ CR)',
			'monster.doubleCr' => ({required Object name}) => '${name} (2× CR)',
			'monster.difficulties.easy' => 'Easy (1-4)',
			'monster.difficulties.medium' => 'Medium (5-8)',
			'monster.difficulties.hard' => 'Hard (9-0)',
			'monster.difficulties.boss' => 'Boss (Doubles)',
			'monster.results.encounterTitle' => 'Monster Encounter',
			'monster.results.tracksTitle' => 'Monster Tracks',
			'monster.results.tracks' => ({required Object tracks, required Object modifier}) => '${tracks} (modifier: ${modifier})',
			'monster.results.deadly' => ({required Object monster}) => '${monster} 💀',
			'monster.results.doubles' => ({required Object monster}) => '${monster} (Doubles!)',
			'monster.results.boss' => ({required Object name}) => '1× ${name} (Boss)',
			'monster.results.count' => ({required Object count, required Object name}) => '${count}× ${name}',
			'monster.results.listSeparator' => ', ',
			'monster.results.noMonsters' => 'No monsters',
			'monster.results.summaryBoss' => ({required Object name}) => '1 ${name} (Boss)',
			'monster.results.summaryCount' => ({required Object count, required Object name}) => '${count} ${name}',
			'monster.results.noMonstersAppeared' => 'No monsters appeared',
			'monster.display.fullEncounter' => 'FULL ENCOUNTER',
			'monster.display.encounter' => 'ENCOUNTER',
			'monster.display.tracks' => 'TRACKS',
			'monster.display.rowDice' => ({required Object dice}) => 'Row ${dice}: ',
			'monster.display.difficultyDice' => ({required Object dice}) => 'Diff ${dice}: ',
			'monster.display.forestBlights' => 'FOREST→BLIGHTS',
			'monster.display.doubles' => 'DOUBLES!',
			'monster.display.deadly' => 'DEADLY',
			'monster.display.noMonsters' => 'No monsters appeared (all rolled 0)',
			'monster.display.modifier' => ({required Object modifier}) => 'Modifier: ${modifier}',
			'monster.dialog.title' => 'Monster Encounter',
			'monster.dialog.environment' => ({required Object name, required Object formula}) => 'Environment: ${name} (${formula})',
			'monster.dialog.fromWilderness' => ({required Object area}) => 'From wilderness: ${area}',
			'monster.dialog.selectEnvironment' => 'Select Environment',
			'monster.dialog.environmentOption' => ({required Object number, required Object name, required Object formula}) => '${number}. ${name} (${formula})',
			'monster.dialog.fullEncounter' => 'Full Encounter (By Environment)',
			'monster.dialog.fullEncounterHint' => ({required Object formula}) => 'Row (${formula}) + Difficulty (2d10) + Counts (1d6-1@)',
			'monster.dialog.quickRolls' => 'Quick Rolls',
			'monster.dialog.deadlyExplanation' => 'Deadly if: Total CR > Total Level ÷ (2 if level > 4, else 4), or any single CR > Level',
			'monster.dialog.rollEncounter' => 'Roll Encounter',
			'monster.dialog.rollEncounterHint' => '2d10 for row + difficulty\ndoubles = boss',
			'monster.dialog.rollTracks' => 'Roll Tracks',
			'monster.dialog.rollTracksHint' => '1d6-1@ with disadvantage',
			'monster.dialog.byDifficulty' => 'By Difficulty',
			'monster.dialog.boss' => 'Boss',
			'monster.dialog.easyHint' => 'Lower CR monsters',
			'monster.dialog.mediumHint' => 'Standard CR',
			'monster.dialog.hardHint' => 'Higher CR monsters',
			'monster.dialog.bossHint' => 'Legendary monster',
			'monster.dialog.specialRows' => 'Special Rows',
			'monster.dialog.naturePlants' => '* (Nature/Plants)',
			'monster.dialog.naturePlantsHint' => 'Blights, hags, plant creatures',
			'monster.dialog.humanoids' => '** (Humanoids)',
			'monster.dialog.humanoidsHint' => 'Bandits, scouts, veterans',
			'names.syllables.column1.0' => 'a',
			'names.syllables.column1.1' => 'e',
			'names.syllables.column1.2' => 'i',
			'names.syllables.column1.3' => 'o',
			'names.syllables.column1.4' => 'u',
			'names.syllables.column1.5' => 'de',
			'names.syllables.column1.6' => 'ka',
			'names.syllables.column1.7' => 'li',
			'names.syllables.column1.8' => 'ma',
			'names.syllables.column1.9' => 'ro',
			'names.syllables.column1.10' => 'be',
			'names.syllables.column1.11' => 'da',
			'names.syllables.column1.12' => 'ki',
			'names.syllables.column1.13' => 'le',
			'names.syllables.column1.14' => 'mi',
			'names.syllables.column1.15' => 'ne',
			'names.syllables.column1.16' => 'ru',
			'names.syllables.column1.17' => 'si',
			'names.syllables.column1.18' => 'ta',
			'names.syllables.column1.19' => 'to',
			'names.syllables.column1Alt.0' => 'fa',
			'names.syllables.column1Alt.1' => 'pe',
			'names.syllables.column1Alt.2' => 'vi',
			'names.syllables.column1Alt.3' => 'no',
			'names.syllables.column1Alt.4' => 'su',
			'names.syllables.column2.0' => 'hal',
			'names.syllables.column2.1' => 'ris',
			'names.syllables.column2.2' => 'del',
			'names.syllables.column2.3' => 'mor',
			'names.syllables.column2.4' => 'bar',
			'names.syllables.column2.5' => 'net',
			'names.syllables.column2.6' => 'kel',
			'names.syllables.column2.7' => 'lim',
			'names.syllables.column2.8' => 'tur',
			'names.syllables.column2.9' => 'pen',
			'names.syllables.column2.10' => 'rond',
			'names.syllables.column2.11' => 'kay',
			'names.syllables.column2.12' => 'jam',
			'names.syllables.column2.13' => 'vash',
			'names.syllables.column2.14' => 'zab',
			'names.syllables.column2.15' => 'yos',
			'names.syllables.column2.16' => 'gran',
			'names.syllables.column2.17' => 'ched',
			'names.syllables.column2.18' => 'sark',
			'names.syllables.column2.19' => 'kic',
			'names.syllables.column3.0' => 'an',
			'names.syllables.column3.1' => 'ar',
			'names.syllables.column3.2' => 'er',
			'names.syllables.column3.3' => 'ian',
			'names.syllables.column3.4' => 'ic',
			'names.syllables.column3.5' => 'in',
			'names.syllables.column3.6' => 'o',
			'names.syllables.column3.7' => 'on',
			'names.syllables.column3.8' => 'or',
			'names.syllables.column3.9' => 'us',
			'names.syllables.column3.10' => 'a',
			'names.syllables.column3.11' => 'aea',
			'names.syllables.column3.12' => 'aya',
			'names.syllables.column3.13' => 'elle',
			'names.syllables.column3.14' => 'ene',
			'names.syllables.column3.15' => 'ess',
			'names.syllables.column3.16' => 'ette',
			'names.syllables.column3.17' => 'ice',
			'names.syllables.column3.18' => 'id',
			'names.syllables.column3.19' => 'osa',
			'names.suffixes.o' => 'o',
			'names.suffixes.a' => 'a',
			'names.suffixes.i' => 'i',
			'names.styles.neutral' => 'Neutral',
			'names.styles.masculine' => 'Masculine (@-)',
			'names.styles.feminine' => 'Feminine (@+)',
			'names.methods.simple' => 'Simple (3d20)',
			'names.methods.column1' => 'Column 1 Only',
			'names.methods.pattern' => 'Pattern',
			'names.results.title' => ({required Object method}) => 'Name Generator (${method})',
			'names.results.patternTitle' => ({required Object style, required Object pattern}) => 'Name Generator (${style}, Pattern: ${pattern})',
			'names.display.masculine' => '♂ Masc',
			'names.display.feminine' => '♀ Fem',
			'names.display.pattern' => ({required Object pattern}) => 'Pattern: ${pattern}',
			'names.display.column' => ({required Object column}) => 'C${column}',
			'names.display.suffix' => 'SUFFIX',
			'names.display.methodSimple' => 'Method: 3d20 across columns 1-2-3',
			'names.display.methodColumn1' => 'Method: 3d20 on column 1 only',
			'names.dialog.title' => 'Name Generator',
			'names.dialog.simpleMethod' => 'Simple Method',
			'names.dialog.simpleMethodHint' => 'Quick random names using 3d20',
			'names.dialog.allColumns' => '3d20 (Columns 1,2,3)',
			'names.dialog.allColumnsHint' => 'Roll on all three columns',
			'names.dialog.column1Only' => '3d20 (Column 1 Only)',
			'names.dialog.column1OnlyHint' => 'Roll on column 1 three times',
			'names.dialog.patternMethod' => 'Pattern Method',
			'names.dialog.patternMethodHint' => 'Use pattern column for structured names',
			'names.dialog.neutral' => 'Neutral',
			'names.dialog.neutralHint' => 'Roll 1d20 for pattern',
			'names.dialog.masculine' => 'Masculine',
			'names.dialog.masculineHint' => '@- (disadvantage)',
			'names.dialog.feminine' => 'Feminine',
			'names.dialog.feminineHint' => '@+ (advantage)',
			'names.dialog.examples' => 'Examples',
			'names.dialog.examplesText' => '• Simple: Tolimaea, Mayosid, Nenetar\n• Masculine: Osuma, Likel, Risan\n• Feminine: Nedeli, Eyosi, Kisora',
			'nextScene.sceneTypes.normal' => 'Normal',
			'nextScene.sceneTypes.alterAdd' => 'Alter (Add Focus)',
			'nextScene.sceneTypes.alterRemove' => 'Alter (Remove Focus)',
			'nextScene.sceneTypes.interruptFavorable' => 'Interrupt (Favorable)',
			'nextScene.sceneTypes.interruptUnfavorable' => 'Interrupt (Unfavorable)',
			'nextScene.sceneDescriptions.normal' => 'The scene proceeds as expected.',
			'nextScene.sceneDescriptions.alterAdd' => 'The scene is modified - add an element. Roll on the Focus table.',
			'nextScene.sceneDescriptions.alterRemove' => 'The scene is modified - remove an element. Roll on the Focus table.',
			'nextScene.sceneDescriptions.interruptFavorable' => 'The expected scene is interrupted by something favorable. Roll on the Plot Point table.',
			'nextScene.sceneDescriptions.interruptUnfavorable' => 'The expected scene is interrupted by something unfavorable. Roll on the Plot Point table.',
			'nextScene.followUps.focus' => 'Focus',
			'nextScene.followUps.plotPoint' => 'Plot Point',
			'nextScene.focuses.0' => 'Enemy',
			'nextScene.focuses.1' => 'Monster',
			'nextScene.focuses.2' => 'Event',
			'nextScene.focuses.3' => 'Environment',
			'nextScene.focuses.4' => 'Community',
			'nextScene.focuses.5' => 'Person',
			'nextScene.focuses.6' => 'Information',
			'nextScene.focuses.7' => 'Location',
			'nextScene.focuses.8' => 'Object',
			'nextScene.focuses.9' => 'Ally',
			'nextScene.alterGuidance.alterAdd' => 'Introduce or emphasize this element in the scene.',
			'nextScene.alterGuidance.alterRemove' => 'Diminish or remove this element\'s influence from the scene.',
			'nextScene.alterExamples.alterAdd.ally.focus' => 'Ally',
			'nextScene.alterExamples.alterAdd.ally.text' => 'A friend unexpectedly shows up',
			_ => null,
		} ?? switch (path) {
			'nextScene.alterExamples.alterAdd.enemy.focus' => 'Enemy',
			'nextScene.alterExamples.alterAdd.enemy.text' => 'A rival appears in the scene',
			'nextScene.alterExamples.alterAdd.environment.focus' => 'Environment',
			'nextScene.alterExamples.alterAdd.environment.text' => 'Weather or terrain becomes a factor',
			'nextScene.alterExamples.alterRemove.environmentArctic.focus' => 'Environment → Arctic',
			'nextScene.alterExamples.alterRemove.environmentArctic.text' => 'An extremely hot morning; clear skies instead of snow',
			'nextScene.alterExamples.alterRemove.enemy.focus' => 'Enemy',
			'nextScene.alterExamples.alterRemove.enemy.text' => 'Your foe is absent or distracted',
			'nextScene.alterExamples.alterRemove.community.focus' => 'Community',
			'nextScene.alterExamples.alterRemove.community.text' => 'The usual crowds are gone',
			'nextScene.results.title' => 'Next Scene',
			'nextScene.results.focusTitle' => 'Focus',
			'nextScene.results.withFollowUp' => ({required Object scene, required Object followUp}) => '${scene} → ${followUp}',
			'nextScene.display.rollFollowUp' => ({required Object table}) => '→ Roll ${table}',
			'nextScene.display.focusLabel' => 'Focus: ',
			'nextScene.display.addFocus' => ({required Object focus}) => 'Add "${focus}" to the scene',
			'nextScene.display.removeFocus' => ({required Object focus}) => 'Remove "${focus}" from the scene',
			'nextScene.display.examples' => 'Examples:',
			'nextScene.display.exampleFocus' => ({required Object focus}) => '${focus}: ',
			'nextScene.dialog.title' => 'Next Scene',
			'nextScene.dialog.intro' => 'Challenge your expected next scene. Roll 2dF to see if the scene proceeds normally, is altered, or is interrupted.',
			'nextScene.dialog.rollTransition' => 'Roll Scene Transition',
			'nextScene.dialog.quickRoll' => 'Quick Roll (2dF)',
			'nextScene.dialog.quickRollHint' => 'Scene type only, roll follow-up manually',
			'nextScene.dialog.fullRoll' => 'Full Roll (Auto)',
			'nextScene.dialog.fullRollHint' => 'Auto-rolls Focus (Alter) or Plot Point (Interrupt)',
			'nextScene.dialog.fullRollSimpleHint' => 'Auto-rolls Modifier+Idea (Alter) or Plot Point (Interrupt)',
			'nextScene.dialog.followUpTables' => 'Follow-up Tables',
			'nextScene.dialog.focus' => 'Focus',
			'nextScene.dialog.modPlusIdea' => 'Mod + Idea',
			'nextScene.dialog.transitions' => '2dF Scene Transitions',
			'nextScene.dialog.alterAdd' => 'Alter (Add)',
			'nextScene.dialog.alterAddHint' => 'Roll Focus: Introduce or emphasize this element in the scene',
			'nextScene.dialog.alterRemove' => 'Alter (Remove)',
			'nextScene.dialog.alterRemoveHint' => 'Roll Focus: Diminish or remove this element\'s influence from the scene',
			'nextScene.dialog.interruptFavorable' => 'Interrupt (+)',
			'nextScene.dialog.interruptUnfavorable' => 'Interrupt (−)',
			'nextScene.dialog.anyBlank' => 'Any ○',
			'nextScene.dialog.normalOutcome' => '= Normal (proceeds as expected)',
			'nextScene.dialog.simpleMode' => 'Simple Mode: Use Modifier + Idea instead of Focus for Alter',
			'nextScene.dialog.exampleTitle' => 'Example: PC rents a room, expects to wake in morning',
			'nextScene.dialog.exampleTypes.normal' => 'Normal',
			'nextScene.dialog.exampleTypes.alterAdd' => 'Alter+',
			'nextScene.dialog.exampleTypes.alterRemove' => 'Alter−',
			'nextScene.dialog.exampleTypes.interruptFavorable' => 'Int (+)',
			'nextScene.dialog.exampleTypes.interruptUnfavorable' => 'Int (−)',
			'nextScene.dialog.exampleResults.normal' => 'Wake up as expected.',
			'nextScene.dialog.exampleResults.alterAdd' => '"Ally" → Friend knocks on door.',
			'nextScene.dialog.exampleResults.alterRemove' => '"Arctic" → Hot, stalls closed.',
			'nextScene.dialog.exampleResults.interruptFavorable' => '"Reinforcements" → Sheriff catches thief.',
			'nextScene.dialog.exampleResults.interruptUnfavorable' => '"Battle" → Assassin visits!',
			'npcAction.personalities.0' => 'Cautious',
			'npcAction.personalities.1' => 'Curious',
			'npcAction.personalities.2' => 'Careless',
			'npcAction.personalities.3' => 'Organized',
			'npcAction.personalities.4' => 'Reserved',
			'npcAction.personalities.5' => 'Outgoing',
			'npcAction.personalities.6' => 'Critical',
			'npcAction.personalities.7' => 'Compassionate',
			'npcAction.personalities.8' => 'Confident',
			'npcAction.personalities.9' => 'Sensitive',
			'npcAction.needs.0' => 'Sustenance',
			'npcAction.needs.1' => 'Shelter',
			'npcAction.needs.2' => 'Recovery',
			'npcAction.needs.3' => 'Security',
			'npcAction.needs.4' => 'Stability',
			'npcAction.needs.5' => 'Friendship',
			'npcAction.needs.6' => 'Acceptance',
			'npcAction.needs.7' => 'Status',
			'npcAction.needs.8' => 'Recognition',
			'npcAction.needs.9' => 'Fulfillment',
			'npcAction.motives.history' => 'History',
			'npcAction.motives.family' => 'Family',
			'npcAction.motives.experience' => 'Experience',
			'npcAction.motives.flaws' => 'Flaws',
			'npcAction.motives.reputation' => 'Reputation',
			'npcAction.motives.superiors' => 'Superiors',
			'npcAction.motives.wealth' => 'Wealth',
			'npcAction.motives.equipment' => 'Equipment',
			'npcAction.motives.treasure' => 'Treasure',
			'npcAction.motives.focus' => 'Focus',
			'npcAction.actions.0' => 'Ambiguous Action',
			'npcAction.actions.1' => 'Talks',
			'npcAction.actions.2' => 'Continues',
			'npcAction.actions.3' => 'Act: PC Interest',
			'npcAction.actions.4' => 'Next Most Logical',
			'npcAction.actions.5' => 'Gives Something',
			'npcAction.actions.6' => 'End Encounter',
			'npcAction.actions.7' => 'Act: Self Interest',
			'npcAction.actions.8' => 'Takes Something',
			'npcAction.actions.9' => 'Enters Combat',
			'npcAction.combatActions.0' => 'Defend',
			'npcAction.combatActions.1' => 'Shift Focus',
			'npcAction.combatActions.2' => 'Seize',
			'npcAction.combatActions.3' => 'Intimidate',
			'npcAction.combatActions.4' => 'Advantage',
			'npcAction.combatActions.5' => 'Coordinate',
			'npcAction.combatActions.6' => 'Lure',
			'npcAction.combatActions.7' => 'Destroy',
			'npcAction.combatActions.8' => 'Precision',
			'npcAction.combatActions.9' => 'Power',
			'npcAction.columns.personality' => 'Personality',
			'npcAction.columns.need' => 'Need',
			'npcAction.columns.motive' => 'Motive/Topic',
			'npcAction.columns.action' => 'Action',
			'npcAction.columns.combat' => 'Combat',
			'npcAction.needSkews.none' => 'None',
			'npcAction.needSkews.primitive' => '@- Primitive',
			'npcAction.needSkews.complex' => '@+ Complex',
			'npcAction.results.columnTitle' => ({required Object column}) => 'NPC ${column}',
			'npcAction.results.titleWithOptions' => ({required Object title, required Object options}) => '${title} (${options})',
			'npcAction.results.passive' => 'Passive',
			'npcAction.results.active' => 'Active',
			'npcAction.results.motiveTitle' => 'NPC Motive',
			'npcAction.results.simpleProfileTitle' => 'NPC Simple Profile',
			'npcAction.results.fullProfileTitle' => 'NPC Full Profile',
			'npcAction.results.titleWithNeedSkew' => ({required Object title, required Object skew}) => '${title} (Need: ${skew})',
			'npcAction.results.dualPersonalityTitle' => 'Dual Personality',
			'npcAction.results.complexTitle' => 'Complex NPC',
			'npcAction.results.dualPersonality' => ({required Object primary, required Object secondary}) => '${primary}, yet ${secondary}',
			'npcAction.results.samePersonality' => ({required Object personality}) => 'Very ${personality}',
			'npcAction.results.followUp' => ({required Object from, required Object to}) => '${from} → ${to}',
			'npcAction.results.profile' => ({required Object personality, required Object need, required Object motive}) => '${personality} / ${need} / ${motive}',
			'npcAction.results.namedProfile' => ({required Object name, required Object profile}) => '${name}: ${profile}',
			'npcAction.results.property' => ({required Object intensity, required Object property}) => '${intensity} ${property}',
			'npcAction.results.properties' => ({required Object first, required Object second}) => '${first} + ${second}',
			'npcAction.display.motive' => 'Motive',
			'npcAction.display.profileBadge' => 'NPC PROFILE',
			'npcAction.display.complexBadge' => 'COMPLEX NPC',
			'npcAction.display.dicePersonality' => 'Pers',
			'npcAction.display.diceNeed' => 'Need',
			'npcAction.display.diceMotive' => 'Mot',
			'npcAction.display.diceColor' => 'Col',
			'npcAction.display.diceProperties' => 'Prop',
			'npcAction.display.personality' => 'Personality',
			'npcAction.display.need' => 'Need',
			'npcAction.display.color' => 'Color',
			'npcAction.display.properties' => 'Properties',
			'npcAction.display.rowLabel' => ({required Object label}) => '${label}:',
			'npcAction.display.propertyList' => ({required Object first, required Object second}) => '${first}, ${second}',
			'npcAction.dialog.title' => 'NPC',
			'npcAction.dialog.headerFormula' => 'Disp: d10A/6P; Ctx: @+A/-P',
			'npcAction.dialog.headerHits' => 'WH: Ctx change; SH: Ctx change & +/-1',
			'npcAction.dialog.creation' => 'NPC Creation',
			'npcAction.dialog.needSkewHint' => 'Need Skew (for people use @+, for monsters use @-)',
			'npcAction.dialog.complexInfo' => 'Complex NPCs (sidekicks, important characters):\nName + 2 Personalities + Need + Motive + Color + 2 Properties.\nUse @+ for people, @- for monsters.',
			'npcAction.dialog.complexPerson' => 'Complex NPC (Person)',
			'npcAction.dialog.complexPersonHint' => 'Name + 2 Personalities + Need@+ + Motive + Color + Properties',
			'npcAction.dialog.complexMonster' => 'Complex NPC (Monster)',
			'npcAction.dialog.complexMonsterHint' => 'Name + 2 Personalities + Need@- + Motive + Color + Properties',
			'npcAction.dialog.profileOnly' => 'Profile Only (No Name)',
			'npcAction.dialog.profileOnlyHint' => ({required Object need}) => '2 Personalities + ${need} + Motive + Color + Properties',
			'npcAction.dialog.need' => 'Need',
			'npcAction.dialog.needWithSkew' => ({required Object skew}) => 'Need ${skew}',
			'npcAction.dialog.dieWithSkew' => ({required Object die, required Object skew}) => '${die} ${skew}',
			'npcAction.dialog.individualRolls' => 'Individual Rolls',
			'npcAction.dialog.personality' => 'Personality',
			'npcAction.dialog.personalityHint' => 'd10 - Roll 2 for primary/secondary traits',
			'npcAction.dialog.dualPersonality' => 'Dual Personality',
			'npcAction.dialog.dualPersonalityHint' => '2d10 - "Primary, yet Secondary" (e.g., "Confident, yet Reserved")',
			'npcAction.dialog.motive' => 'Motive / Topic',
			'npcAction.dialog.motiveHint' => 'd10 - Auto-rolls History/Focus tables',
			'npcAction.dialog.actionTable' => 'Action Table',
			'npcAction.dialog.actionInfo' => 'Disposition (static): Passive=d6, Active=d10\nContext (changeable): Active=@+, Passive=@-',
			'npcAction.dialog.dispositionLabel' => 'Disp: ',
			'npcAction.dialog.contextLabel' => 'Ctx: ',
			'npcAction.dialog.passiveD6' => 'Passive (d6)',
			'npcAction.dialog.activeD10' => 'Active (d10)',
			'npcAction.dialog.passiveDisadvantage' => 'Passive (@-)',
			'npcAction.dialog.activeAdvantage' => 'Active (@+)',
			'npcAction.dialog.rollAction' => 'Roll Action',
			'npcAction.dialog.rollHint' => ({required Object dice, required Object first, required Object second}) => '${dice} - ${first} / ${second}',
			'npcAction.dialog.modes.passive' => 'passive',
			'npcAction.dialog.modes.active' => 'active',
			'npcAction.dialog.modes.defensive' => 'defensive',
			'npcAction.dialog.modes.offensive' => 'offensive',
			'npcAction.dialog.combatTable' => 'Combat Table',
			'npcAction.dialog.combatInfo' => 'Focus: Passive=d6 (warnings), Active=d10 (full combat)\nObjective: Defensive=@-, Offensive=@+',
			'npcAction.dialog.focusLabel' => 'Focus: ',
			'npcAction.dialog.objectiveLabel' => 'Obj: ',
			'npcAction.dialog.defensive' => 'Defensive (@-)',
			'npcAction.dialog.offensive' => 'Offensive (@+)',
			'npcAction.dialog.rollCombat' => 'Roll Combat',
			'npcAction.dialog.socialCheckTitle' => 'Social Check Effects:',
			'npcAction.dialog.socialCheckEffects' => '• Weak Hit: Change Context (Active<->Passive)\n• Strong Hit: Change Context AND +/-1 to roll',
			'payThePrice.consequences.0' => 'Action has Unintended Effect',
			'payThePrice.consequences.1' => 'Current Situation Worsens',
			'payThePrice.consequences.2' => 'Delayed / Disadvantaged',
			'payThePrice.consequences.3' => 'Forced to Act Against Intentions',
			'payThePrice.consequences.4' => 'New Danger / Foe Revealed',
			'payThePrice.consequences.5' => 'Person / Community Exposed to Danger',
			'payThePrice.consequences.6' => 'Separated from Person / Thing',
			'payThePrice.consequences.7' => 'Something of Value Lost / Destroyed',
			'payThePrice.consequences.8' => 'Surprise Complication',
			'payThePrice.consequences.9' => 'Trusted Person Betrays You',
			'payThePrice.majorTwists.0' => 'Actions Benefit Enemy',
			'payThePrice.majorTwists.1' => 'Assumption Is False',
			'payThePrice.majorTwists.2' => 'Dark Secret Revealed',
			'payThePrice.majorTwists.3' => 'Enemy Gains New Allies',
			'payThePrice.majorTwists.4' => 'Enemy Shares a Common Goal',
			'payThePrice.majorTwists.5' => 'It was all a Diversion',
			'payThePrice.majorTwists.6' => 'Secret Alliance Revealed',
			'payThePrice.majorTwists.7' => 'Someone Returns Unexpectedly',
			'payThePrice.majorTwists.8' => 'Unrelated Situations Connected',
			'payThePrice.majorTwists.9' => 'You are too late',
			'payThePrice.results.consequenceTitle' => 'Pay the Price',
			'payThePrice.results.majorTwistTitle' => 'Major Plot Twist',
			'payThePrice.display.consequenceBadge' => 'PAY THE PRICE',
			'payThePrice.display.majorTwistBadge' => 'MAJOR PLOT TWIST',
			'payThePrice.dialog.title' => 'Pay the Price',
			'payThePrice.dialog.intro' => 'So you failed a challenge. Time to Pay The Price! Use this to determine the effect of your failure.',
			'payThePrice.dialog.rollConsequence' => 'Pay The Price',
			'payThePrice.dialog.rollConsequenceHint' => 'Standard consequence (1d10)',
			'payThePrice.dialog.possibleOutcomes' => 'Possible Outcomes:',
			'payThePrice.dialog.outcomeChips.0' => 'Unintended Effect',
			'payThePrice.dialog.outcomeChips.1' => 'Situation Worsens',
			'payThePrice.dialog.outcomeChips.2' => 'Delayed',
			'payThePrice.dialog.outcomeChips.3' => 'Act Against Intentions',
			'payThePrice.dialog.outcomeChips.4' => 'New Danger',
			'payThePrice.dialog.outcomeChips.5' => 'Community in Danger',
			'payThePrice.dialog.outcomeChips.6' => 'Separated',
			'payThePrice.dialog.outcomeChips.7' => 'Value Lost',
			'payThePrice.dialog.outcomeChips.8' => 'Complication',
			'payThePrice.dialog.outcomeChips.9' => 'Betrayal',
			'payThePrice.dialog.majorTwistHint' => 'For "Miss with a Match" or Critical Fail, use the Major Plot Twist:',
			'payThePrice.dialog.rollMajorTwist' => 'Major Plot Twist',
			'payThePrice.dialog.rollMajorTwistHint' => 'Critical failure consequence (1d10)',
			'payThePrice.dialog.possibleTwists' => 'Possible Twists:',
			'payThePrice.dialog.twistChips.0' => 'Benefits Enemy',
			'payThePrice.dialog.twistChips.1' => 'Assumption False',
			'payThePrice.dialog.twistChips.2' => 'Dark Secret',
			'payThePrice.dialog.twistChips.3' => 'Enemy Allies',
			'payThePrice.dialog.twistChips.4' => 'Common Goal',
			'payThePrice.dialog.twistChips.5' => 'Diversion',
			'payThePrice.dialog.twistChips.6' => 'Secret Alliance',
			'payThePrice.dialog.twistChips.7' => 'Someone Returns',
			'payThePrice.dialog.twistChips.8' => 'Connected',
			'payThePrice.dialog.twistChips.9' => 'Too Late',
			'plotPoint.categories.action' => 'Action',
			'plotPoint.categories.tension' => 'Tension',
			'plotPoint.categories.mystery' => 'Mystery',
			'plotPoint.categories.social' => 'Social',
			'plotPoint.categories.personal' => 'Personal',
			'plotPoint.events.action.0' => 'Abduction',
			'plotPoint.events.action.1' => 'Barrier',
			'plotPoint.events.action.2' => 'Battle',
			'plotPoint.events.action.3' => 'Chase',
			'plotPoint.events.action.4' => 'Collateral',
			'plotPoint.events.action.5' => 'Crash',
			'plotPoint.events.action.6' => 'Culmination',
			'plotPoint.events.action.7' => 'Distraction',
			'plotPoint.events.action.8' => 'Harm',
			'plotPoint.events.action.9' => 'Intensify',
			'plotPoint.events.tension.0' => 'Choice',
			'plotPoint.events.tension.1' => 'Depletion',
			'plotPoint.events.tension.2' => 'Enemy',
			'plotPoint.events.tension.3' => 'Intimidation',
			'plotPoint.events.tension.4' => 'Night',
			'plotPoint.events.tension.5' => 'Public',
			'plotPoint.events.tension.6' => 'Recurrence',
			'plotPoint.events.tension.7' => 'Remote',
			'plotPoint.events.tension.8' => 'Shady',
			'plotPoint.events.tension.9' => 'Trapped',
			'plotPoint.events.mystery.0' => 'Alternate',
			'plotPoint.events.mystery.1' => 'Behavior',
			'plotPoint.events.mystery.2' => 'Connected',
			'plotPoint.events.mystery.3' => 'Information',
			'plotPoint.events.mystery.4' => 'Intercept',
			'plotPoint.events.mystery.5' => 'Lucky',
			'plotPoint.events.mystery.6' => 'Reappearance',
			'plotPoint.events.mystery.7' => 'Revelation',
			'plotPoint.events.mystery.8' => 'Secret',
			'plotPoint.events.mystery.9' => 'Source',
			'plotPoint.events.social.0' => 'Agreement',
			'plotPoint.events.social.1' => 'Gathering',
			'plotPoint.events.social.2' => 'Government',
			'plotPoint.events.social.3' => 'Inadequate',
			'plotPoint.events.social.4' => 'Injustice',
			'plotPoint.events.social.5' => 'Misbehave',
			'plotPoint.events.social.6' => 'Outcast',
			'plotPoint.events.social.7' => 'Outside',
			'plotPoint.events.social.8' => 'Reinforcements',
			'plotPoint.events.social.9' => 'Savior',
			'plotPoint.events.personal.0' => 'Animosity',
			'plotPoint.events.personal.1' => 'Connection',
			'plotPoint.events.personal.2' => 'Dependent',
			'plotPoint.events.personal.3' => 'Ethical',
			'plotPoint.events.personal.4' => 'Flee',
			'plotPoint.events.personal.5' => 'Friend',
			'plotPoint.events.personal.6' => 'Help',
			'plotPoint.events.personal.7' => 'Home',
			'plotPoint.events.personal.8' => 'Humiliation',
			'plotPoint.events.personal.9' => 'Offer',
			'plotPoint.results.title' => 'Interrupt / Plot Point',
			'plotPoint.results.summary' => ({required Object category, required Object event}) => '${category}: ${event}',
			'quest.objectives.0' => 'Attain',
			'quest.objectives.1' => 'Create',
			'quest.objectives.2' => 'Deliver',
			'quest.objectives.3' => 'Destroy',
			'quest.objectives.4' => 'Fetch',
			'quest.objectives.5' => 'Infiltrate',
			'quest.objectives.6' => 'Investigate',
			'quest.objectives.7' => 'Negotiate',
			'quest.objectives.8' => 'Protect',
			'quest.objectives.9' => 'Survive',
			'quest.descriptions.0' => 'Abandoned',
			'quest.descriptions.1' => 'Cold',
			'quest.descriptions.2' => 'Colorful',
			'quest.descriptions.3' => 'Connected',
			'quest.descriptions.4' => 'Dark',
			'quest.descriptions.5' => 'Friendly',
			'quest.descriptions.6' => 'Hidden',
			'quest.descriptions.7' => 'Mystical',
			'quest.descriptions.8' => 'Remote',
			'quest.descriptions.9' => 'Wounded',
			'quest.focuses.enemy' => 'Enemy',
			'quest.focuses.monster' => 'Monster',
			'quest.focuses.event' => 'Event',
			'quest.focuses.environment' => 'Environment',
			'quest.focuses.community' => 'Community',
			'quest.focuses.person' => 'Person',
			'quest.focuses.information' => 'Information',
			'quest.focuses.location' => 'Location',
			'quest.focuses.object' => 'Object',
			'quest.focuses.ally' => 'Ally',
			'quest.prepositions.0' => 'Around',
			'quest.prepositions.1' => 'Behind',
			'quest.prepositions.2' => 'In Front Of',
			'quest.prepositions.3' => 'Near',
			'quest.prepositions.4' => 'On Top Of',
			'quest.prepositions.5' => 'At',
			'quest.prepositions.6' => 'From',
			'quest.prepositions.7' => 'Inside Of',
			'quest.prepositions.8' => 'Outside Of',
			'quest.prepositions.9' => 'Under',
			'quest.locations.community' => 'Community',
			'quest.locations.dungeonFeature' => 'Dungeon Feature',
			'quest.locations.dungeon' => 'Dungeon',
			'quest.locations.environment' => 'Environment',
			'quest.locations.event' => 'Event',
			'quest.locations.naturalHazard' => 'Natural Hazard',
			'quest.locations.outpost' => 'Outpost',
			'quest.locations.settlement' => 'Settlement',
			'quest.locations.transportation' => 'Transportation',
			'quest.locations.wildernessFeature' => 'Wilderness Feature',
			'quest.sentence' => ({required Object objective, required Object description, required Object focus, required Object preposition, required Object location}) => '${objective} the ${description} ${focus} ${preposition} the ${location}',
			'quest.expanded' => ({required Object value, required Object entry}) => '${value} (${entry})',
			'quest.results.title' => 'Quest',
			'quest.display.hook' => 'Quest Hook',
			'quest.display.objective' => 'Objective',
			'quest.display.chipCaption' => ({required Object caption}) => '(${caption})',
			'randomEvent.focuses.advanceTime' => 'Advance Time',
			'randomEvent.focuses.closeThread' => 'Close Thread',
			'randomEvent.focuses.convergeThread' => 'Converge Thread',
			'randomEvent.focuses.divergeThread' => 'Diverge Thread',
			'randomEvent.focuses.immersion' => 'Immersion',
			'randomEvent.focuses.keyedEvent' => 'Keyed Event',
			'randomEvent.focuses.newCharacter' => 'New Character',
			'randomEvent.focuses.npcAction' => 'NPC Action',
			'randomEvent.focuses.plotArmor' => 'Plot Armor',
			'randomEvent.focuses.remoteEvent' => 'Remote Event',
			'randomEvent.focusDescriptions.advanceTime' => 'Time in-game has advanced. Day turns to night, seasons change, guards change patrol, rituals complete. Do bookkeeping: roll weather, check torches, eat rations. If in a settlement, roll News.',
			'randomEvent.focusDescriptions.closeThread' => 'Roll on your thread list. That thread has ended without your intervention. Determine WHY it ended and what it means for the story, then remove it.',
			'randomEvent.focusDescriptions.convergeThread' => 'Roll on your thread list. Something moves you closer to that thread, intertwining with your current storyline. What connection was just revealed?',
			'randomEvent.focusDescriptions.divergeThread' => 'Roll on your thread list. Something moves you away from that thread. If current thread: perhaps it splits into two. What obstacle or distraction appeared?',
			'randomEvent.focusDescriptions.immersion' => 'Roll on the Immersion table and incorporate the sensory details into what is currently happening. What do you see, hear, smell, or feel?',
			'randomEvent.focusDescriptions.keyedEvent' => 'Something you WANT to happen, happens! Check your Keyed Event list. No keyed events prepared? Roll a Plot Point instead.',
			'randomEvent.focusDescriptions.newCharacter' => 'A new NPC is present in the scene. Roll on NPC and Name tables, add to your character list. Could be person, creature, or important item.',
			'randomEvent.focusDescriptions.npcAction' => 'Roll on your Character list. That NPC performs an action. If not present: flashback, scene change, or default to your companion.',
			'randomEvent.focusDescriptions.plotArmor' => '✨ Whatever issue you are dealing with is SOLVED. ✨ This is your lifeline in an unforgiving world. No follow-up needed—accept this gift!',
			'randomEvent.focusDescriptions.remoteEvent' => 'Something happens in a far away place that you don\'t yet know about. Roll Locations list or Location Grid. Add to News for next Settlement visit.',
			'randomEvent.focusPrompts.advanceTime' => 'What has changed while time passed?',
			'randomEvent.focusPrompts.closeThread' => 'Why did this thread end? What does it mean for the story?',
			'randomEvent.focusPrompts.convergeThread' => 'What connection between these threads was just revealed?',
			'randomEvent.focusPrompts.divergeThread' => 'What obstacle or distraction pulls you away?',
			'randomEvent.focusPrompts.immersion' => 'What sensory detail draws your attention right now?',
			'randomEvent.focusPrompts.keyedEvent' => 'Which prepared event happens now?',
			'randomEvent.focusPrompts.newCharacter' => 'Who or what appears in the scene?',
			'randomEvent.focusPrompts.npcAction' => 'What does this character do? Why now?',
			'randomEvent.focusPrompts.plotArmor' => 'How is your current problem suddenly solved?',
			'randomEvent.focusPrompts.remoteEvent' => 'What happens far away that you don\'t yet know about?',
			'randomEvent.focusGuidance.advanceTime' => 'This is a bookkeeping prompt—don\'t just skip it! Time passing affects the world: weather changes, NPCs complete tasks, villains progress their plans.',
			'randomEvent.focusGuidance.closeThread' => 'New threads will naturally form through play. It\'s only natural for threads to end without your intervention as time passes. This keeps your list manageable.',
			'randomEvent.focusGuidance.convergeThread' => 'Sometimes, seemingly unrelated storylines become more connected than you first thought. When this is revealed, it can produce an exciting and complex plot.',
			'randomEvent.focusGuidance.divergeThread' => 'Bad things happen. Sometimes your character gets distracted, outside forces intervene, or you come to a fork in the road. If current thread: maybe it splits into two threads.',
			'randomEvent.focusGuidance.immersion' => 'Roll for a sense (See, Hear, Smell, Feel), a location (behind, in front, etc.), and optionally "what it causes" from the Emotion table. The darker emotions often present more interesting situations to overcome.',
			'randomEvent.focusGuidance.keyedEvent' => 'Think of it like a timer—things you want to happen eventually. Examples: "Random Zombie Attack", "The BBEG appears", "Earthquake!"',
			'randomEvent.focusGuidance.newCharacter' => 'Characters don\'t need to be people—could be a sentient sword, a dragon, or an extremely important plot-based item. NPCs make the world come alive!',
			'randomEvent.focusGuidance.npcAction' => 'The NPC should act on their own—they aren\'t sitting around idle. Consider their personality, needs, and motives from the NPC tables.',
			'randomEvent.focusGuidance.plotArmor' => 'This is rare—accept the gift! The oracle leans towards challenges and setbacks. Plot Armor is your lifeline. No need to explain it—just take the win.',
			'randomEvent.focusGuidance.remoteEvent' => 'The rest of the world is still progressing forward. This event may become known or relevant later—track it for future News rolls.',
			'randomEvent.actions.weather' => 'Roll Weather',
			'randomEvent.actions.news' => 'Roll News',
			'randomEvent.actions.threadList' => 'Roll on Thread List',
			'randomEvent.actions.discoverMeaning' => 'Discover Meaning',
			'randomEvent.actions.immersion' => 'Roll Immersion',
			'randomEvent.actions.keyedEventList' => 'Check Keyed Events',
			'randomEvent.actions.plotPoint' => 'Roll Plot Point',
			'randomEvent.actions.npc' => 'Generate NPC',
			'randomEvent.actions.name' => 'Generate Name',
			'randomEvent.actions.characterList' => 'Roll on Character List',
			'randomEvent.actions.npcAction' => 'NPC Action',
			'randomEvent.actions.companion' => 'Use Companion',
			'randomEvent.actions.locationList' => 'Roll on Location List',
			'randomEvent.actions.locationGrid' => 'Location Grid',
			'randomEvent.actionHints.advanceTime.weather' => 'Update conditions',
			'randomEvent.actionHints.advanceTime.news' => 'If in settlement',
			'randomEvent.actionHints.closeThread.threadList' => 'Which thread ends',
			'randomEvent.actionHints.closeThread.discoverMeaning' => 'Why did it end?',
			'randomEvent.actionHints.convergeThread.threadList' => 'Which thread converges',
			'randomEvent.actionHints.convergeThread.discoverMeaning' => 'How are they connected?',
			'randomEvent.actionHints.divergeThread.threadList' => 'Which thread diverges',
			'randomEvent.actionHints.divergeThread.discoverMeaning' => 'What causes the split?',
			'randomEvent.actionHints.immersion.immersion' => 'Sensory detail',
			'randomEvent.actionHints.keyedEvent.keyedEventList' => 'Your prepared events',
			'randomEvent.actionHints.keyedEvent.plotPoint' => 'Fallback if no keyed events',
			'randomEvent.actionHints.newCharacter.npc' => 'Roll on NPC tables',
			'randomEvent.actionHints.newCharacter.name' => 'Roll 3d20',
			'randomEvent.actionHints.npcAction.characterList' => 'Which NPC acts',
			'randomEvent.actionHints.npcAction.npcAction' => 'What they do',
			'randomEvent.actionHints.npcAction.companion' => 'If NPC not present',
			'randomEvent.actionHints.remoteEvent.locationList' => 'Where it happens',
			'randomEvent.actionHints.remoteEvent.locationGrid' => 'Alternative if no list',
			'randomEvent.actionHints.remoteEvent.discoverMeaning' => 'What happened there?',
			'randomEvent.keyedEventExamples.0' => 'Random Zombie Attack',
			'randomEvent.keyedEventExamples.1' => 'The BBEG appears',
			'randomEvent.keyedEventExamples.2' => 'Earthquake!',
			'randomEvent.keyedEventExamples.3' => 'The Ritual is Complete',
			'randomEvent.modifierIdeaGuidance' => 'Use this result to alter the current scene or determine what happens next. Interpret the pairing creatively based on your current context.',
			'randomEvent.tables.modifier' => 'Modifier',
			'randomEvent.tables.idea' => 'Idea',
			'randomEvent.tables.event' => 'Event',
			'randomEvent.tables.person' => 'Person',
			'randomEvent.tables.object' => 'Object',
			'randomEvent.modifiers.0' => 'Change',
			'randomEvent.modifiers.1' => 'Continue',
			'randomEvent.modifiers.2' => 'Decrease',
			'randomEvent.modifiers.3' => 'Extra',
			'randomEvent.modifiers.4' => 'Increase',
			'randomEvent.modifiers.5' => 'Mundane',
			'randomEvent.modifiers.6' => 'Mysterious',
			'randomEvent.modifiers.7' => 'Start',
			'randomEvent.modifiers.8' => 'Stop',
			'randomEvent.modifiers.9' => 'Strange',
			'randomEvent.ideas.0' => 'Attention',
			'randomEvent.ideas.1' => 'Communication',
			'randomEvent.ideas.2' => 'Danger',
			'randomEvent.ideas.3' => 'Element',
			'randomEvent.ideas.4' => 'Food',
			'randomEvent.ideas.5' => 'Home',
			'randomEvent.ideas.6' => 'Resource',
			'randomEvent.ideas.7' => 'Rumor',
			'randomEvent.ideas.8' => 'Secret',
			'randomEvent.ideas.9' => 'Vow',
			'randomEvent.events.0' => 'Ambush',
			'randomEvent.events.1' => 'Anomaly',
			'randomEvent.events.2' => 'Blessing',
			'randomEvent.events.3' => 'Caravan',
			'randomEvent.events.4' => 'Curse',
			'randomEvent.events.5' => 'Discovery',
			'randomEvent.events.6' => 'Escape',
			'randomEvent.events.7' => 'Journey',
			'randomEvent.events.8' => 'Prophecy',
			'randomEvent.events.9' => 'Ritual',
			'randomEvent.people.0' => 'Criminal',
			'randomEvent.people.1' => 'Entertainer',
			'randomEvent.people.2' => 'Expert',
			'randomEvent.people.3' => 'Mage',
			'randomEvent.people.4' => 'Mercenary',
			'randomEvent.people.5' => 'Noble',
			'randomEvent.people.6' => 'Priest',
			'randomEvent.people.7' => 'Ranger',
			'randomEvent.people.8' => 'Soldier',
			'randomEvent.people.9' => 'Transporter',
			'randomEvent.objects.0' => 'Arrow',
			'randomEvent.objects.1' => 'Candle',
			'randomEvent.objects.2' => 'Cauldron',
			'randomEvent.objects.3' => 'Chain',
			'randomEvent.objects.4' => 'Claw',
			'randomEvent.objects.5' => 'Hook',
			'randomEvent.objects.6' => 'Hourglass',
			'randomEvent.objects.7' => 'Quill',
			'randomEvent.objects.8' => 'Rose',
			'randomEvent.objects.9' => 'Skull',
			'randomEvent.categoryDescriptions.idea' => 'Abstract concepts—things to think about, motivations, or intangible elements.',
			'randomEvent.categoryDescriptions.event' => 'Something that happens—plot triggers, occurrences, or changes in the story.',
			'randomEvent.categoryDescriptions.person' => 'An NPC archetype—consider rolling on the NPC tables for more detail.',
			'randomEvent.categoryDescriptions.object' => 'A symbolic item—could be literal or represent something thematically.',
			'randomEvent.phrase' => ({required Object modifier, required Object idea}) => '${modifier} ${idea}',
			'randomEvent.results.eventTitle' => 'Random Event',
			'randomEvent.results.focusTitle' => 'Random Event Focus',
			'randomEvent.results.event' => ({required Object focus, required Object phrase}) => '${focus}: ${phrase}',
			'randomEvent.display.simpleModeTip' => 'Simple Mode: Use this in place of the Random Event Focus table.',
			'randomEvent.dialog.title' => 'Random Tables',
			'randomEvent.dialog.intro' => '"Discover Meaning" provides abstract concepts. These tables provide something more concrete for nouns.',
			'randomEvent.dialog.simpleMode' => 'Simple Mode / Alter Scene',
			'randomEvent.dialog.modifierPlusIdea' => 'Modifier + Idea',
			'randomEvent.dialog.modifierPlusIdeaHint' => 'Replaces Random Event table • 2d10',
			'randomEvent.dialog.individualTables' => 'Individual Tables (d10)',
			'randomEvent.dialog.modifierPlusCategory' => 'Modifier + Category',
			'randomEvent.dialog.randomCategory' => 'Random',
			'randomEvent.dialog.randomCategoryHint' => ({required Object idea, required Object event, required Object person, required Object object}) => '1-3: ${idea}, 4-6: ${event}\n7-8: ${person}, 9-0: ${object}',
			'randomEvent.dialog.eventHint' => 'Scene triggers',
			'randomEvent.dialog.personHint' => 'NPC generation',
			'randomEvent.dialog.objectHint' => 'Items & things',
			'randomEvent.dialog.plusCategory' => ({required Object category}) => '+ ${category}',
			'randomEvent.dialog.modifierPlus' => ({required Object category}) => 'Modifier + ${category}',
			'randomEvent.dialog.examples' => ({required Object words}) => '${words}...',
			'randomEvent.dialog.exampleSeparator' => ', ',
			'randomEvent.dialog.focusHeader' => 'Random Event Focus',
			'randomEvent.dialog.focusHint' => 'For double blanks on Fate Check (primary die left)',
			'randomEvent.dialog.focusOnly' => 'Focus Only',
			_ => null,
		} ?? switch (path) {
			'randomEvent.dialog.fullEvent' => 'Full Event',
			'randomEvent.dialog.focusReference' => 'Event Focus Reference',
			'randomEvent.dialog.focusReferenceCompact' => '1 Advance Time  2 Close Thread  3 Converge  4 Diverge  5 Immersion\n6 Keyed Event  7 New Character  8 NPC Action  9 Plot Armor  0 Remote',
			'randomEvent.dialog.tip' => 'Tip: Use Color + Object for naming Establishments!',
			'results.dice.advantage' => 'ADV',
			'results.dice.disadvantage' => 'DIS',
			'results.dice.skew' => ({required Object skew}) => 'SKEW ${skew}',
			'results.dice.discarded' => 'Discarded: ',
			'results.rollTag' => ({required Object label, required Object roll}) => '${label}: ${roll}',
			'scale.results.title' => 'Scale',
			'scale.results.scaledValueTitle' => 'Scaled Value',
			'scale.results.scaledValue' => ({required Object base, required Object scaled, required Object modifier}) => '${base} → ${scaled} (${modifier})',
			'scale.guidance.noChange' => 'The value stays as expected. No adjustment needed.',
			'scale.guidance.increase' => 'The value is higher than expected. Consider why it might be more.',
			'scale.guidance.decrease' => 'The value is lower than expected. Consider why it might be less.',
			'scale.examples.noChange.0' => 'Shop price: Fair market value',
			'scale.examples.noChange.1' => 'Monster HP: Standard for this type',
			'scale.examples.noChange.2' => 'Travel time: Normal conditions',
			'scale.examples.plus10.0' => 'Shop price: Slightly marked up, popular item',
			'scale.examples.plus10.1' => 'Monster HP: Well-fed, healthy specimen',
			'scale.examples.plus10.2' => 'Travel time: Minor detour or delay',
			'scale.examples.plus25.0' => 'Shop price: Premium quality or limited stock',
			'scale.examples.plus25.1' => 'Monster HP: Stronger than usual, battle-scarred',
			'scale.examples.plus25.2' => 'Travel time: Bad weather slowing progress',
			'scale.examples.plus50.0' => 'Shop price: Rare item, high demand',
			'scale.examples.plus50.1' => 'Monster HP: Alpha of the pack, veteran',
			'scale.examples.plus50.2' => 'Travel time: Significant obstacles',
			'scale.examples.plus100.0' => 'Shop price: Extreme scarcity or luxury goods',
			'scale.examples.plus100.1' => 'Monster HP: Legendary specimen, ancient',
			'scale.examples.plus100.2' => 'Travel time: Major complications, double the journey',
			'scale.examples.minus10.0' => 'Shop price: Small discount, friendly merchant',
			'scale.examples.minus10.1' => 'Monster HP: Slightly weakened',
			'scale.examples.minus10.2' => 'Travel time: Good weather, clear roads',
			'scale.examples.minus25.0' => 'Shop price: Sale or bulk discount',
			'scale.examples.minus25.1' => 'Monster HP: Wounded, not at full strength',
			'scale.examples.minus25.2' => 'Travel time: Favorable conditions, shortcuts',
			'scale.examples.minus50.0' => 'Shop price: Desperate seller, damaged goods',
			'scale.examples.minus50.1' => 'Monster HP: Badly injured, half dead',
			'scale.examples.minus50.2' => 'Travel time: Excellent conditions, fast travel',
			'scale.examples.minus100.0' => 'Shop price: Free! Gift or stolen goods',
			'scale.examples.minus100.1' => 'Monster HP: Already dying, no fight left',
			'scale.examples.minus100.2' => 'Travel time: Instantaneous, teleportation?',
			'scale.display.examples' => 'Examples:',
			'sessions.defaultName' => 'Default Session',
			'sessions.selector.title' => 'Sessions',
			'sessions.selector.importButton' => 'Import',
			'sessions.selector.backupOptions' => 'Session backup options',
			'sessions.selector.backupAll' => 'Backup All Sessions',
			'sessions.selector.importBackup' => 'Import Session Backup',
			'sessions.selector.newSession' => 'New Session',
			'sessions.selector.newSessionSubtitle' => 'Start a fresh adventure',
			'sessions.selector.settingsTooltip' => 'Settings',
			'sessions.selector.detailsTooltip' => 'Details',
			'sessions.selector.rollsAndDate' => ({required num n, required Object date}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} rolls • ${date}', other: '${n} rolls • ${date}', ), 
			'sessions.selector.sessionCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} session', other: '${n} sessions', ), 
			'sessions.delete.title' => 'Delete Session?',
			'sessions.delete.confirmCurrent' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'This is your current session. Deleting it will create a new empty session. Are you sure you want to delete "${name}" with ${n} rolls?', other: 'This is your current session. Deleting it will create a new empty session. Are you sure you want to delete "${name}" with ${n} rolls?', ), 
			'sessions.delete.confirm' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Are you sure you want to delete "${name}"? This will permanently remove all ${n} rolls.', other: 'Are you sure you want to delete "${name}"? This will permanently remove all ${n} rolls.', ), 
			'sessions.delete.button' => 'Delete',
			'sessions.details.nameLabel' => 'Session Name',
			'sessions.details.statsTitle' => 'Session Stats',
			'sessions.details.rolls' => 'Rolls',
			'sessions.details.maxRolls' => 'Max Rolls',
			'sessions.details.unlimited' => 'Unlimited',
			'sessions.details.created' => 'Created',
			'sessions.details.lastPlayed' => 'Last Played',
			'sessions.details.notesTitle' => 'Notes',
			'sessions.details.notesHint' => 'Add notes about this session...',
			'sessions.details.noNotes' => 'No notes yet',
			'sessions.details.export' => 'Export',
			'sessions.details.settings' => 'Settings',
			'sessions.details.currentSession' => 'This is your current session',
			'sessions.details.save' => 'Save',
			'sessions.details.updated' => 'Session updated',
			'sessions.details.notUpdated' => 'Session was not updated',
			'sessions.settings.title' => 'Session Settings',
			'sessions.settings.historyTitle' => 'History Settings',
			'sessions.settings.maxRollsTitle' => 'Max Rolls in History',
			'sessions.settings.maxRollsSubtitle' => 'Keep only the newest rolls in this session',
			'sessions.settings.maxRollsLabel' => 'Maximum Rolls',
			'sessions.settings.maxRollsHint' => 'e.g., 1000',
			'sessions.settings.rollsSuffix' => 'rolls',
			'sessions.settings.lowerLimitWarning' => 'Saving a lower limit permanently removes older rolls.',
			'sessions.settings.unlimitedHistory' => 'Unlimited history (no limit)',
			'sessions.settings.usageTitle' => 'Current Usage',
			'sessions.settings.rollsInHistory' => 'Rolls in History',
			'sessions.settings.currentLimit' => 'Current Limit',
			'sessions.settings.unlimited' => 'Unlimited',
			'sessions.settings.usage' => 'Usage',
			'sessions.settings.usagePercent' => ({required Object percent}) => '${percent}%',
			'sessions.settings.save' => 'Save',
			'sessions.settings.saved' => 'Session settings saved',
			'sessions.settings.notSaved' => 'Session settings were not saved',
			'sessions.persistenceError.loadFailed' => 'Session data could not be loaded. Your stored data was left unchanged.',
			'sessions.persistenceError.sessionNotFound' => 'The selected session could not be found.',
			'sessions.persistenceError.switchFailed' => 'The selected session could not be loaded.',
			'sessions.persistenceError.createFailed' => 'The new session could not be saved.',
			'sessions.persistenceError.deleteFailed' => 'The session could not be deleted.',
			'sessions.persistenceError.updateFailed' => 'The session changes could not be saved.',
			'sessions.persistenceError.settingsFailed' => 'The session settings could not be saved.',
			'sessions.persistenceError.importFailed' => 'The session could not be imported.',
			'sessions.persistenceError.backupFailed' => 'Sessions could not be copied to the clipboard.',
			'sessions.persistenceError.backupImportFailed' => 'The session backup could not be imported.',
			'sessions.persistenceError.detailsLoadFailed' => 'The session could not be loaded.',
			'sessions.persistenceError.saveFailed' => 'Session changes could not be saved. Retry before closing the app.',
			'settlement.namePrefixes.0' => 'Frost',
			'settlement.namePrefixes.1' => 'High',
			'settlement.namePrefixes.2' => 'Long',
			'settlement.namePrefixes.3' => 'Lost',
			'settlement.namePrefixes.4' => 'Raven',
			'settlement.namePrefixes.5' => 'Shield',
			'settlement.namePrefixes.6' => 'Storm',
			'settlement.namePrefixes.7' => 'Sword',
			'settlement.namePrefixes.8' => 'Thorn',
			'settlement.namePrefixes.9' => 'Wolf',
			'settlement.nameSuffixes.0' => 'Barrow',
			'settlement.nameSuffixes.1' => 'Brook',
			'settlement.nameSuffixes.2' => 'Fall',
			'settlement.nameSuffixes.3' => 'Haven',
			'settlement.nameSuffixes.4' => 'Ridge',
			'settlement.nameSuffixes.5' => 'River',
			'settlement.nameSuffixes.6' => 'Rock',
			'settlement.nameSuffixes.7' => 'Stead',
			'settlement.nameSuffixes.8' => 'Stone',
			'settlement.nameSuffixes.9' => 'Wood',
			'settlement.name' => ({required Object prefix, required Object suffix}) => '${prefix}${suffix}',
			'settlement.establishments.stable' => 'Stable',
			'settlement.establishments.tavern' => 'Tavern',
			'settlement.establishments.inn' => 'Inn',
			'settlement.establishments.entertainment' => 'Entertainment',
			'settlement.establishments.generalStore' => 'General Store',
			'settlement.establishments.artisan' => 'Artisan',
			'settlement.establishments.courier' => 'Courier',
			'settlement.establishments.temple' => 'Temple',
			'settlement.establishments.guildHall' => 'Guild Hall',
			'settlement.establishments.magicShop' => 'Magic Shop',
			'settlement.establishmentDescriptions.stable' => 'Rent/buy horses, pay for transportation to another area.',
			'settlement.establishmentDescriptions.tavern' => 'Food, drink, stories, rumors. Great for NPC info and side quests.',
			'settlement.establishmentDescriptions.inn' => 'Spend the night and rest safely. Sometimes combined with Tavern.',
			'settlement.establishmentDescriptions.entertainment' => 'Market, bath house, casino, brothel, etc.',
			'settlement.establishmentDescriptions.generalStore' => 'Basics and common items. Stock up on rations and torches.',
			'settlement.establishmentDescriptions.artisan' => 'Specialist craftsperson. Better quality, repairs, custom orders.',
			'settlement.establishmentDescriptions.courier' => 'Send messages, money, packages. Receive news from other settlements.',
			'settlement.establishmentDescriptions.temple' => 'Pray, receive blessings, remove curses. Library access for history.',
			'settlement.establishmentDescriptions.guildHall' => 'Quest distribution, guild services. May offer food and lodging.',
			'settlement.establishmentDescriptions.magicShop' => 'Potions, arcane books, dark secrets, trinkets, artificers.',
			'settlement.artisans.artist' => 'Artist',
			'settlement.artisans.baker' => 'Baker',
			'settlement.artisans.tailor' => 'Tailor',
			'settlement.artisans.tanner' => 'Tanner',
			'settlement.artisans.archer' => 'Archer',
			'settlement.artisans.blacksmith' => 'Blacksmith',
			'settlement.artisans.carpenter' => 'Carpenter',
			'settlement.artisans.apothecary' => 'Apothecary',
			'settlement.artisans.jeweler' => 'Jeweler',
			'settlement.artisans.scribe' => 'Scribe',
			'settlement.artisanDescriptions.artist' => 'Painter, calligrapher, cartologist (maps), glassblower.',
			'settlement.artisanDescriptions.baker' => 'Delicious meals, breads, rations.',
			'settlement.artisanDescriptions.tailor' => 'Clothing, costumes, light armor.',
			'settlement.artisanDescriptions.tanner' => 'Leather armor (medium), accessories, saddles.',
			'settlement.artisanDescriptions.archer' => 'Bows, bowstrings, arrows, quivers.',
			'settlement.artisanDescriptions.blacksmith' => 'Weapons, heavy armor, metal accessories.',
			'settlement.artisanDescriptions.carpenter' => 'Wagons, structures, furniture, wood items.',
			'settlement.artisanDescriptions.apothecary' => 'Medicine, herbs, pharmacy. Knowledge of flora.',
			'settlement.artisanDescriptions.jeweler' => 'Gems, appraisal, cutting, magic infusion, engravings.',
			'settlement.artisanDescriptions.scribe' => 'Formal letters, magical scrolls, legal documents, forgery.',
			'settlement.news.war' => 'War',
			'settlement.news.sickness' => 'Sickness',
			'settlement.news.naturalDisaster' => 'Natural Disaster',
			'settlement.news.crime' => 'Crime',
			'settlement.news.succession' => 'Succession',
			'settlement.news.remoteEvent' => 'Remote Event',
			'settlement.news.arrival' => 'Arrival',
			'settlement.news.mail' => 'Mail',
			'settlement.news.sale' => 'Sale',
			'settlement.news.celebration' => 'Celebration',
			'settlement.newsDescriptions.war' => 'Battle, civil war, trade war, gang rivalry, shop competition, debate.',
			'settlement.newsDescriptions.sickness' => 'Plague, celebrity illness, crop fungus, dying trees.',
			'settlement.newsDescriptions.naturalDisaster' => 'Fire, earthquake, flood, tornado.',
			'settlement.newsDescriptions.crime' => 'Assassination, theft, racketeering, smuggling.',
			'settlement.newsDescriptions.succession' => 'Death, term ended, coming of age, election, retirement.',
			'settlement.newsDescriptions.remoteEvent' => 'News from far away. Update on a previous Remote Event.',
			'settlement.newsDescriptions.arrival' => 'Someone/something is coming. King? Army? Music group? Adventurers?',
			'settlement.newsDescriptions.mail' => 'You\'ve got mail! Letter or package. Good or bad news?',
			'settlement.newsDescriptions.sale' => 'Shop or market sale today. Act quick for discount!',
			'settlement.newsDescriptions.celebration' => 'Festival or event. Holiday? Birthday? Anniversary?',
			'settlement.artisanEstablishment' => ({required Object artisan, required Object establishment}) => '${artisan} (${establishment})',
			'settlement.establishmentName' => ({required Object color, required Object object}) => 'The ${color} ${object}',
			'settlement.settlementTypes.village' => 'Village',
			'settlement.settlementTypes.city' => 'City',
			'settlement.detailKinds.establishment' => 'Establishment',
			'settlement.detailKinds.artisan' => 'Artisan',
			'settlement.detailKinds.news' => 'News',
			'settlement.countSkews.village' => '@- (disadvantage)',
			'settlement.countSkews.city' => '@+ (advantage)',
			'settlement.results.nameTitle' => 'Settlement Name',
			'settlement.results.detailTitles.establishment' => 'Settlement Establishment',
			'settlement.results.detailTitles.artisan' => 'Settlement Artisan',
			'settlement.results.detailTitles.news' => 'Settlement News',
			'settlement.results.countTitle' => 'Establishment Count',
			'settlement.results.count' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} establishment', other: '${n} establishments', ), 
			'settlement.results.establishmentsTitle' => 'Settlement Establishments',
			'settlement.results.listSeparator' => ', ',
			'settlement.results.fullTitle' => 'Settlement',
			'settlement.results.fullSummary' => ({required Object name, required Object establishment, required Object news}) => '${name} - ${establishment} - ${news}',
			'settlement.results.completeSummary' => ({required Object type, required Object name, required Object establishments, required Object news}) => '${type} of ${name}\nEstablishments: ${establishments}\nNews: ${news}',
			'settlement.results.establishmentNameTitle' => 'Establishment Name',
			'settlement.results.propertiesTitle' => 'Settlement Properties',
			'settlement.results.propertiesSummary' => ({required Object first, required Object second}) => '${first} + ${second}',
			'settlement.results.simpleNpcTitle' => 'Simple NPC',
			'settlement.results.simpleNpcSummary' => ({required Object name, required Object personality, required Object need, required Object motive}) => '${name}: ${personality}, ${need}, ${motive}',
			'settlement.display.nameParts' => ({required Object prefix, required Object suffix}) => '${prefix} + ${suffix}',
			'settlement.display.property' => ({required Object intensity, required Object property}) => '${intensity} ${property}',
			'settlement.display.establishmentsHeader' => ({required Object count}) => 'Establishments (${count}):',
			'settlement.display.news' => ({required Object news}) => 'News: ${news}',
			'settlement.display.has' => ({required Object establishment}) => 'Has: ${establishment}',
			'settlement.display.simpleNpcDice' => ({required Object nameDice, required Object profileDice}) => 'Name: ${nameDice}, Profile: ${profileDice}',
			'settlement.dialog.title' => 'Settlement',
			'settlement.dialog.intro' => 'Settlements are places to rest, stock up on supplies, collect quests, or chat with NPCs.',
			'settlement.dialog.generateSection' => 'Generate Settlement',
			'settlement.dialog.village' => 'Village',
			'settlement.dialog.villageSubtitle' => 'Smaller, rural',
			'settlement.dialog.villageMechanics' => '1d6@- count\nd6 establishments',
			'settlement.dialog.city' => 'City',
			'settlement.dialog.citySubtitle' => 'Larger, urban',
			'settlement.dialog.cityMechanics' => '1d6@+ count\nd10 establishments',
			'settlement.dialog.roll' => 'Roll',
			'settlement.dialog.individualSection' => 'Individual Rolls',
			'settlement.dialog.name' => 'Name (2d10)',
			'settlement.dialog.nameHint' => 'Also usable for NPC last names',
			'settlement.dialog.villageEstablishment' => 'Establishment (d6)',
			'settlement.dialog.villageEstablishmentHint' => 'Village: Stable, Tavern, Inn, Entertainment, General Store, Artisan',
			'settlement.dialog.cityEstablishment' => 'Establishment (d10)',
			'settlement.dialog.cityEstablishmentHint' => 'City: +Courier, Temple, Guild Hall, Magic Shop',
			'settlement.dialog.artisan' => 'Artisan (d10)',
			'settlement.dialog.artisanHint' => 'Artist, Baker, Tailor, Tanner, Archer, Blacksmith, Carpenter, Apothecary, Jeweler, Scribe',
			'settlement.dialog.namingSection' => 'Naming & Description',
			'settlement.dialog.namingTip' => 'Use Color + Object for establishment names (e.g., "The Crimson Hourglass"). The color helps mark on maps, the object is their emblem.',
			'settlement.dialog.establishmentName' => 'Establishment Name',
			'settlement.dialog.establishmentNameHint' => 'Color + Object → "The [Color] [Object]"',
			'settlement.dialog.properties' => 'Settlement Properties',
			'settlement.dialog.propertiesHint' => 'Two properties with intensity (e.g., "Major Style" + "Minimal Weight")',
			'settlement.dialog.simpleNpc' => 'Simple NPC',
			'settlement.dialog.simpleNpcHint' => 'Name + Personality + Need + Motive (for establishment owners)',
			'settlement.dialog.newsSection' => 'News',
			'settlement.dialog.newsTip' => 'Roll when entering a settlement or on "Advance Time" random event. With a Courier, ask for news from other settlements.',
			'settlement.dialog.news' => 'News (d10)',
			'settlement.dialog.newsHint' => 'War, Sickness, Disaster, Crime, Succession, Remote Event, Arrival, Mail, Sale, Celebration',
			'treasure.categories.trinket' => 'Trinket',
			'treasure.categories.treasure' => 'Treasure',
			'treasure.categories.document' => 'Document',
			'treasure.categories.accessory' => 'Accessory',
			'treasure.categories.weapon' => 'Weapon',
			'treasure.categories.armor' => 'Armor',
			'treasure.columns.category' => 'Category',
			'treasure.columns.quality' => 'Quality',
			'treasure.columns.material' => 'Material',
			'treasure.columns.type' => 'Type',
			'treasure.columns.container' => 'Container',
			'treasure.columns.contents' => 'Contents',
			'treasure.columns.content' => 'Content',
			'treasure.columns.subject' => 'Subject',
			'treasure.tables.trinket.qualities.0' => 'Broken',
			'treasure.tables.trinket.qualities.1' => 'Damaged',
			'treasure.tables.trinket.qualities.2' => 'Worn',
			'treasure.tables.trinket.qualities.3' => 'Simple',
			'treasure.tables.trinket.qualities.4' => 'Exceptional',
			'treasure.tables.trinket.qualities.5' => 'Magic',
			'treasure.tables.trinket.materials.0' => 'Wood',
			'treasure.tables.trinket.materials.1' => 'Bone',
			'treasure.tables.trinket.materials.2' => 'Leather',
			'treasure.tables.trinket.materials.3' => 'Silver',
			'treasure.tables.trinket.materials.4' => 'Gold',
			'treasure.tables.trinket.materials.5' => 'Gem',
			'treasure.tables.trinket.types.0' => 'Toy/Game',
			'treasure.tables.trinket.types.1' => 'Bottle',
			'treasure.tables.trinket.types.2' => 'Instrument',
			'treasure.tables.trinket.types.3' => 'Charm',
			'treasure.tables.trinket.types.4' => 'Tool',
			'treasure.tables.trinket.types.5' => 'Key',
			'treasure.tables.treasure.qualities.0' => 'Dusty',
			'treasure.tables.treasure.qualities.1' => 'Worn',
			'treasure.tables.treasure.qualities.2' => 'Sturdy',
			'treasure.tables.treasure.qualities.3' => 'Fine',
			'treasure.tables.treasure.qualities.4' => 'New',
			'treasure.tables.treasure.qualities.5' => 'Ornate',
			'treasure.tables.treasure.containers.0' => 'None',
			'treasure.tables.treasure.containers.1' => 'Pouch',
			'treasure.tables.treasure.containers.2' => 'Box',
			'treasure.tables.treasure.containers.3' => 'Satchel',
			'treasure.tables.treasure.containers.4' => 'Crate',
			'treasure.tables.treasure.containers.5' => 'Chest',
			'treasure.tables.treasure.contents.0' => 'Food',
			'treasure.tables.treasure.contents.1' => 'Art',
			'treasure.tables.treasure.contents.2' => 'Deed',
			'treasure.tables.treasure.contents.3' => 'Silver Coins',
			'treasure.tables.treasure.contents.4' => 'Gold Coins',
			'treasure.tables.treasure.contents.5' => 'Gems',
			'treasure.tables.document.types.0' => 'Song',
			'treasure.tables.document.types.1' => 'Picture',
			'treasure.tables.document.types.2' => 'Letter/Note',
			'treasure.tables.document.types.3' => 'Scroll',
			'treasure.tables.document.types.4' => 'Journal',
			'treasure.tables.document.types.5' => 'Book',
			'treasure.tables.document.contents.0' => 'Lewd',
			'treasure.tables.document.contents.1' => 'Common',
			'treasure.tables.document.contents.2' => 'Map',
			'treasure.tables.document.contents.3' => 'Prophecy',
			'treasure.tables.document.contents.4' => 'Arcane',
			'treasure.tables.document.contents.5' => 'Forbidden',
			'treasure.tables.document.subjects.0' => 'Religion',
			'treasure.tables.document.subjects.1' => 'Art',
			'treasure.tables.document.subjects.2' => 'Science',
			'treasure.tables.document.subjects.3' => 'Creatures',
			'treasure.tables.document.subjects.4' => 'History',
			'treasure.tables.document.subjects.5' => 'Magic',
			'treasure.tables.accessory.qualities.0' => 'Ruined',
			'treasure.tables.accessory.qualities.1' => 'Crude',
			'treasure.tables.accessory.qualities.2' => 'Simple',
			'treasure.tables.accessory.qualities.3' => 'Fine',
			'treasure.tables.accessory.qualities.4' => 'Crafted',
			'treasure.tables.accessory.qualities.5' => 'Magic',
			'treasure.tables.accessory.materials.0' => 'Wood',
			'treasure.tables.accessory.materials.1' => 'Bone',
			'treasure.tables.accessory.materials.2' => 'Leather',
			'treasure.tables.accessory.materials.3' => 'Silver',
			'treasure.tables.accessory.materials.4' => 'Gold',
			'treasure.tables.accessory.materials.5' => 'Gem',
			'treasure.tables.accessory.types.0' => 'Headpiece',
			'treasure.tables.accessory.types.1' => 'Emblem',
			'treasure.tables.accessory.types.2' => 'Earring',
			'treasure.tables.accessory.types.3' => 'Bracelet',
			'treasure.tables.accessory.types.4' => 'Necklace',
			'treasure.tables.accessory.types.5' => 'Ring',
			'treasure.tables.weapon.qualities.0' => 'Broken',
			'treasure.tables.weapon.qualities.1' => 'Improvised',
			'treasure.tables.weapon.qualities.2' => 'Rough',
			'treasure.tables.weapon.qualities.3' => 'Simple',
			'treasure.tables.weapon.qualities.4' => 'Martial',
			'treasure.tables.weapon.qualities.5' => 'Masterwork',
			'treasure.tables.weapon.materials.0' => 'Wood',
			'treasure.tables.weapon.materials.1' => 'Bone',
			'treasure.tables.weapon.materials.2' => 'Steel',
			'treasure.tables.weapon.materials.3' => 'Silver',
			'treasure.tables.weapon.materials.4' => 'Mithral',
			'treasure.tables.weapon.materials.5' => 'Adamantine',
			'treasure.tables.weapon.types.0' => 'Axe/Hammer',
			'treasure.tables.weapon.types.1' => 'Halberd/Spear',
			'treasure.tables.weapon.types.2' => 'Sword/Dagger',
			'treasure.tables.weapon.types.3' => 'Staff/Wand',
			'treasure.tables.weapon.types.4' => 'Bow',
			'treasure.tables.weapon.types.5' => 'Exotic',
			'treasure.tables.armor.qualities.0' => 'Broken',
			'treasure.tables.armor.qualities.1' => 'Crude',
			'treasure.tables.armor.qualities.2' => 'Rough',
			'treasure.tables.armor.qualities.3' => 'Simple',
			'treasure.tables.armor.qualities.4' => 'Martial',
			'treasure.tables.armor.qualities.5' => 'Masterwork',
			'treasure.tables.armor.materials.0' => 'Cloth',
			'treasure.tables.armor.materials.1' => 'Leather',
			'treasure.tables.armor.materials.2' => 'Bone',
			'treasure.tables.armor.materials.3' => 'Steel',
			'treasure.tables.armor.materials.4' => 'Mithral',
			'treasure.tables.armor.materials.5' => 'Adamantine',
			'treasure.tables.armor.types.0' => 'Helmet',
			'treasure.tables.armor.types.1' => 'Torso',
			'treasure.tables.armor.types.2' => 'Arms',
			'treasure.tables.armor.types.3' => 'Legs',
			'treasure.tables.armor.types.4' => 'Shield',
			'treasure.tables.armor.types.5' => 'Full Suit',
			'treasure.descriptions.item' => ({required Object quality, required Object material, required Object type}) => '${quality} ${material} ${type}',
			'treasure.descriptions.treasure' => ({required Object quality, required Object container, required Object contents}) => '${quality} ${container} full of ${contents}',
			'treasure.descriptions.treasureNoContainer' => ({required Object quality, required Object contents}) => '${quality} ${contents}',
			'treasure.descriptions.document' => ({required Object type, required Object content, required Object subject}) => '${type} ${content} ${subject}',
			'treasure.results.itemCreationTitle' => 'Item Creation',
			'treasure.results.itemLine' => ({required Object category, required Object item}) => '${category}: ${item}',
			'treasure.results.propertyLine' => ({required Object property}) => '• ${property}',
			'treasure.results.colorLine' => ({required Object color}) => '• Color: ${color}',
			'treasure.results.rollDetail' => ({required Object label, required Object value, required Object roll}) => '${label}: ${value} (${roll})',
			'treasure.display.properties' => 'Properties',
			'treasure.display.property' => ({required Object intensity, required Object property}) => '${intensity} ${property}',
			'treasure.dialog.title' => 'Treasure',
			'treasure.dialog.procedureTitle' => 'Item Creation Procedure:',
			'treasure.dialog.procedureSteps' => '1. Roll 4d6 on Object/Treasure table\n2. Roll two properties (1d10+1d6 each)\n3. Optionally roll color for appearance/elemental',
			'treasure.dialog.includeColor' => 'Include Color (appearance/elemental)',
			'treasure.dialog.createFullItem' => 'Create Full Item',
			'treasure.dialog.fullItemFormula' => ({required Object skew}) => '4d6 + 2 Properties${skew}',
			'treasure.dialog.fullItemFormulaWithColor' => ({required Object skew}) => '4d6 + 2 Properties + Color${skew}',
			'treasure.dialog.skew' => 'Skew:',
			'treasure.dialog.skewHint' => '@+ = Better, @- = Worse',
			'treasure.dialog.skewNone' => 'None',
			'treasure.dialog.skewWorse' => '@- Worse',
			'treasure.dialog.skewBetter' => '@+ Better',
			'treasure.dialog.roll4d6' => 'Roll 4d6',
			'treasure.dialog.randomTreasure' => 'Random Treasure (4d6)',
			'treasure.dialog.randomTreasureHint' => ({required Object skew}) => 'Category + Properties${skew}',
			'treasure.dialog.byCategory' => 'By Category (3d6)',
			'treasure.dialog.byCategoryHint' => 'Pick a specific category and roll 3d6 for properties:',
			'treasure.dialog.categoryColumns' => ({required Object first, required Object second, required Object third}) => '${first} + ${second} + ${third}',
			'treasure.dialog.examples' => 'Examples',
			'treasure.dialog.basicExamplesTitle' => 'Basic 4d6:',
			'treasure.dialog.basicExamples' => '2,5,4,2: New satchel full of art.\n6,1,5,3: Broken Mithral gloves.\n4,4,1,1: Fine wooden headpiece (crown).',
			'treasure.dialog.fullExamplesTitle' => 'Full Item Creation:',
			'treasure.dialog.fullExamples' => '4,3,4,5 → "Accessory: Simple Silver Necklace"\n  Property: 9,5 → Major Value\n  Property: 5,4 → Moderate Power\n(A normal-looking necklace that grants power!)',
			'wilderness.environments.0' => 'Arctic',
			'wilderness.environments.1' => 'Mountains',
			'wilderness.environments.2' => 'Cavern',
			'wilderness.environments.3' => 'Hills',
			'wilderness.environments.4' => 'Grassland',
			'wilderness.environments.5' => 'Forest',
			'wilderness.environments.6' => 'Swamp',
			'wilderness.environments.7' => 'Water',
			'wilderness.environments.8' => 'Coast',
			'wilderness.environments.9' => 'Desert',
			'wilderness.types.0' => 'Snowy',
			'wilderness.types.1' => 'Rocky',
			'wilderness.types.2' => 'Expansive',
			'wilderness.types.3' => 'Windy',
			'wilderness.types.4' => 'Scrub',
			'wilderness.types.5' => 'Tropical',
			'wilderness.types.6' => 'Dark',
			'wilderness.types.7' => 'Exotic',
			'wilderness.types.8' => 'Sandy',
			'wilderness.types.9' => 'Arid',
			'wilderness.encounters.naturalHazard' => 'Natural Hazard',
			'wilderness.encounters.monster' => 'Monster',
			'wilderness.encounters.weather' => 'Weather',
			'wilderness.encounters.challenge' => 'Challenge',
			'wilderness.encounters.dungeon' => 'Dungeon',
			'wilderness.encounters.riverRoad' => 'River/Road',
			'wilderness.encounters.feature' => 'Feature',
			'wilderness.encounters.settlementCamp' => 'Settlement/Camp',
			'wilderness.encounters.advancePlot' => 'Advance Plot',
			'wilderness.encounters.destinationLost' => 'Destination/Lost',
			'wilderness.settlementCampRich' => ({required InlineSpanBuilder italic}) => TextSpan(children: [ italic('Settlement'), const TextSpan(text: '/Camp'), ]), 
			'wilderness.weather.0' => 'Blizzard',
			'wilderness.weather.1' => 'Snow Flurries',
			'wilderness.weather.2' => 'Freezing Cold',
			'wilderness.weather.3' => 'Thunder Storm',
			'wilderness.weather.4' => 'Heavy Rain',
			'wilderness.weather.5' => 'Light Rain',
			'wilderness.weather.6' => 'Heavy Clouds',
			'wilderness.weather.7' => 'High Winds',
			'wilderness.weather.8' => 'Clear Skies',
			'wilderness.weather.9' => 'Scorching Heat',
			'wilderness.naturalHazards.0' => 'Creature Tracks',
			'wilderness.naturalHazards.1' => 'Dust Storm',
			'wilderness.naturalHazards.2' => 'Flood',
			'wilderness.naturalHazards.3' => 'Fog',
			'wilderness.naturalHazards.4' => 'Rockslide',
			'wilderness.naturalHazards.5' => 'Unstable Ground',
			'wilderness.naturalHazards.6' => 'Crevice',
			'wilderness.naturalHazards.7' => 'Escarpment',
			'wilderness.naturalHazards.8' => 'River Crossing',
			'wilderness.naturalHazards.9' => 'Thick Plants',
			'wilderness.features.0' => 'Bones',
			'wilderness.features.1' => 'Cairn',
			'wilderness.features.2' => 'Chasm',
			'wilderness.features.3' => 'Circle',
			'wilderness.features.4' => 'Spring',
			'wilderness.features.5' => 'Grave',
			'wilderness.features.6' => 'Monument',
			'wilderness.features.7' => 'Tower',
			'wilderness.features.8' => 'Tree',
			'wilderness.features.9' => 'Well',
			'wilderness.area' => ({required Object type, required Object environment}) => '${type} ${environment}',
			'wilderness.results.areaTitle' => 'Wilderness Area',
			'wilderness.results.transitionTitle' => 'Wilderness Transition',
			'wilderness.results.positionSetTitle' => 'Set Wilderness Position',
			'wilderness.results.encounterTitle' => 'Wilderness Encounter',
			'wilderness.results.weatherTitle' => 'Weather',
			'wilderness.results.monsterLevelTitle' => 'Monster Level',
			'wilderness.results.monsterLevel' => ({required Object level, required Object modifier, required Object advantage}) => 'Level ${level} (+${modifier}@${advantage})',
			'wilderness.results.areaWithModifier' => ({required Object area, required Object modifier}) => '${area} (+${modifier})',
			'wilderness.followUp.challenge' => ({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} DC${physicalDc} / ${mental} DC${mentalDc}',
			'wilderness.display.positionSet' => 'POSITION SET',
			'wilderness.display.transition' => 'TRANSITION',
			'wilderness.display.initialize' => 'INITIALIZE',
			'wilderness.display.encounter' => 'ENCOUNTER',
			'wilderness.display.lost' => 'LOST',
			'wilderness.display.nowLost' => 'Now Lost!',
			'wilderness.display.found' => 'Found!',
			'wilderness.display.boss' => ({required Object name}) => 'Boss: ${name}',
			'wilderness.display.followUpHint.monster' => 'Roll Monster Encounter',
			'wilderness.display.followUpHint.naturalHazard' => 'Roll Natural Hazard',
			'wilderness.display.followUpHint.weather' => 'Roll Weather',
			'wilderness.display.followUpHint.challenge' => 'Roll Challenge',
			'wilderness.display.followUpHint.dungeon' => 'Roll Dungeon',
			'wilderness.display.followUpHint.feature' => 'Roll Feature',
			'wilderness.display.followUpHint.other' => 'Roll for details',
			'wilderness.dialog.title' => 'Wilderness',
			'wilderness.dialog.resetTitle' => 'Reset Wilderness?',
			'wilderness.dialog.resetMessage' => 'This will clear the current wilderness state. You will need to initialize a new starting area.',
			'wilderness.dialog.reset' => 'Reset',
			'wilderness.dialog.resetDone' => 'Wilderness state reset',
			'wilderness.dialog.environment' => 'Environment',
			'wilderness.dialog.type' => 'Type',
			'wilderness.dialog.initializeRandom' => 'Initialize Random Area',
			'wilderness.dialog.initializeRandomHint' => 'Start in a random environment (1d10 + 1dF)',
			'wilderness.dialog.hidePicker' => 'Hide Picker',
			'wilderness.dialog.setKnownPosition' => 'Set Known Position...',
			'wilderness.dialog.setKnownPositionHint' => 'Start from an existing location',
			'wilderness.dialog.transition' => 'Transition to Next Area',
			'wilderness.dialog.transitionHint' => 'Move to adjacent area (2dF env + 1dF type)',
			'wilderness.dialog.changePosition' => 'Change Position...',
			'wilderness.dialog.changePositionHint' => 'Set to a different location',
			'wilderness.dialog.setPosition' => 'Set Position',
			'wilderness.dialog.encounters' => 'Encounters',
			'wilderness.dialog.dangerous' => 'Dangerous',
			'wilderness.dialog.disadvantage' => 'Disadvantage',
			'wilderness.dialog.mapGuide' => 'Map/Guide',
			'wilderness.dialog.advantage' => 'Advantage',
			_ => null,
		} ?? switch (path) {
			'wilderness.dialog.rollEncounter' => 'Roll Encounter',
			'wilderness.dialog.rollEncounterHint' => ({required Object dice}) => 'What happens? (${dice})',
			'wilderness.dialog.lostBanner' => 'LOST - using d6 for encounters',
			'wilderness.dialog.foundDone' => 'No longer lost - using d10',
			'wilderness.dialog.markFound' => 'Mark Found',
			'wilderness.dialog.lost' => 'LOST',
			'wilderness.dialog.weather' => 'Weather',
			'wilderness.dialog.hazard' => 'Hazard',
			'wilderness.dialog.feature' => 'Feature',
			'wilderness.dialog.monsterLevel' => 'Monster Level',
			'wilderness.dialog.rollMonsterLevel' => 'Roll Monster Level',
			'wilderness.dialog.rollMonsterLevelHint' => ({required Object environment, required Object formula}) => 'Based on ${environment} (${formula})',
			'wilderness.dialog.rollMonsterLevelDefaultHint' => '1d6+modifier with advantage/disadvantage',
			_ => null,
		};
	}
}
