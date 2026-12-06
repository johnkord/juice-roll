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
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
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

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Cancel',
			'common.close' => 'Close',
			'common.retry' => 'Retry',
			'common.clear' => 'Clear',
			'common.create' => 'Create',
			'common.switchTo' => 'Switch',
			'common.languageName' => 'English',
			'common.language' => 'Language',
			'common.systemLanguage' => 'System default',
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
			_ => null,
		};
	}
}
