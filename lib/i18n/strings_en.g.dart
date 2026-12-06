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
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$results$en results = Translations$results$en.internal(_root);
	late final Translations$sessions$en sessions = Translations$sessions$en.internal(_root);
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

// Path: sessions
class Translations$sessions$en {
	Translations$sessions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$sessions$selector$en selector = Translations$sessions$selector$en.internal(_root);
	late final Translations$sessions$delete$en delete = Translations$sessions$delete$en.internal(_root);
	late final Translations$sessions$details$en details = Translations$sessions$details$en.internal(_root);
	late final Translations$sessions$settings$en settings = Translations$sessions$settings$en.internal(_root);
	late final Translations$sessions$persistenceError$en persistenceError = Translations$sessions$persistenceError$en.internal(_root);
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
			'about.developer.title' => 'App Developer',
			'about.developer.body' => ({required Object name}) => 'This app was independently created by ${name}, an artist and software engineer who loves all types of games. Built just for fun to make the Juice Oracle more accessible!',
			'about.developer.github' => 'GitHub',
			'about.developer.source' => 'Source',
			'about.footer' => 'Happy adventuring!',
			'common.cancel' => 'Cancel',
			'common.close' => 'Close',
			'common.retry' => 'Retry',
			'common.clear' => 'Clear',
			'common.create' => 'Create',
			'common.switchTo' => 'Switch',
			'common.languageName' => 'English',
			'common.language' => 'Language',
			'common.systemLanguage' => 'System default',
			'common.relativeTime.justNow' => 'Just now',
			'common.relativeTime.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n}m ago', other: '${n}m ago', ), 
			'common.relativeTime.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n}h ago', other: '${n}h ago', ), 
			'common.relativeTime.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n}d ago', other: '${n}d ago', ), 
			'common.dateAtTime' => ({required Object date, required Object time}) => '${date} at ${time}',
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
			'results.dice.advantage' => 'ADV',
			'results.dice.disadvantage' => 'DIS',
			'results.dice.skew' => ({required Object skew}) => 'SKEW ${skew}',
			'results.dice.discarded' => 'Discarded: ',
			'results.rollTag' => ({required Object label, required Object roll}) => '${label}: ${roll}',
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
			_ => null,
		};
	}
}
