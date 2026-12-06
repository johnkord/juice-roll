///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsRu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsRu _root = this; // ignore: unused_field

	@override 
	TranslationsRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRu(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$about$ru about = _Translations$about$ru._(_root);
	@override late final _Translations$common$ru common = _Translations$common$ru._(_root);
	@override late final _Translations$dice$ru dice = _Translations$dice$ru._(_root);
	@override late final _Translations$home$ru home = _Translations$home$ru._(_root);
	@override late final _Translations$results$ru results = _Translations$results$ru._(_root);
	@override late final _Translations$sessions$ru sessions = _Translations$sessions$ru._(_root);
}

// Path: about
class _Translations$about$ru extends Translations$about$en {
	_Translations$about$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'О Juice';
	@override late final _Translations$about$whatIsJuice$ru whatIsJuice = _Translations$about$whatIsJuice$ru._(_root);
	@override late final _Translations$about$creator$ru creator = _Translations$about$creator$ru._(_root);
	@override late final _Translations$about$developer$ru developer = _Translations$about$developer$ru._(_root);
	@override String get footer => 'Удачных приключений!';
}

// Path: common
class _Translations$common$ru extends Translations$common$en {
	_Translations$common$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Отмена';
	@override String get close => 'Закрыть';
	@override String get retry => 'Повторить';
	@override String get clear => 'Очистить';
	@override String get create => 'Создать';
	@override String get switchTo => 'Перейти';
	@override String get languageName => 'Русский';
	@override String get language => 'Язык';
	@override String get systemLanguage => 'Как в системе';
	@override late final _Translations$common$relativeTime$ru relativeTime = _Translations$common$relativeTime$ru._(_root);
	@override String dateAtTime({required Object date, required Object time}) => '${date} в ${time}';
}

// Path: dice
class _Translations$dice$ru extends Translations$dice$en {
	_Translations$dice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$dice$results$ru results = _Translations$dice$results$ru._(_root);
	@override late final _Translations$dice$dialog$ru dialog = _Translations$dice$dialog$ru._(_root);
}

// Path: home
class _Translations$home$ru extends Translations$home$en {
	_Translations$home$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appTitle => 'JuiceRoll';
	@override String get brandShort => 'Juice';
	@override String get aboutButton => 'О Juice Roll';
	@override String get loadingSession => 'Загрузка сессии…';
	@override String get sessionUnavailable => 'Данные сессии недоступны';
	@override String get storageErrorTooltip => 'Ошибка хранилища сессий';
	@override String get sessionNotSaved => 'Сессия не сохранена';
	@override late final _Translations$home$clearHistory$ru clearHistory = _Translations$home$clearHistory$ru._(_root);
	@override late final _Translations$home$newSession$ru newSession = _Translations$home$newSession$ru._(_root);
	@override late final _Translations$home$snackbar$ru snackbar = _Translations$home$snackbar$ru._(_root);
	@override String selectSession({required Object name}) => 'Выбрать сессию: ${name}';
	@override late final _Translations$home$buttons$ru buttons = _Translations$home$buttons$ru._(_root);
	@override late final _Translations$home$history$ru history = _Translations$home$history$ru._(_root);
}

// Path: results
class _Translations$results$ru extends Translations$results$en {
	_Translations$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$results$dice$ru dice = _Translations$results$dice$ru._(_root);
	@override String rollTag({required Object label, required Object roll}) => '${label}: ${roll}';
}

// Path: sessions
class _Translations$sessions$ru extends Translations$sessions$en {
	_Translations$sessions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Основная сессия';
	@override late final _Translations$sessions$selector$ru selector = _Translations$sessions$selector$ru._(_root);
	@override late final _Translations$sessions$delete$ru delete = _Translations$sessions$delete$ru._(_root);
	@override late final _Translations$sessions$details$ru details = _Translations$sessions$details$ru._(_root);
	@override late final _Translations$sessions$settings$ru settings = _Translations$sessions$settings$ru._(_root);
	@override late final _Translations$sessions$persistenceError$ru persistenceError = _Translations$sessions$persistenceError$ru._(_root);
}

// Path: about.whatIsJuice
class _Translations$about$whatIsJuice$ru extends Translations$about$whatIsJuice$en {
	_Translations$about$whatIsJuice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Что такое Juice?';
	@override String get body => 'Juice — оракул для соло-ролевых игр. Он компактный, его удобно брать в дорогу, но при этом он гибкий и полный. Это плотный набор универсальных таблиц, которые обогатят вашу игру.\n\nБольшой упор сделан на погружение и общение с НИП: обычно это самые интересные моменты соло-сессии.\n\nЕсли вы знаете систему Mythic, оракул покажется вам знакомым. В нём есть свои варианты главных компонентов Mythic: проверки судьбы, таблиц смысла, случайных событий и переходов между сценами.';
}

// Path: about.creator
class _Translations$about$creator$ru extends Translations$about$creator$en {
	_Translations$about$creator$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Автор Juice Oracle';
	@override String body({required Object name}) => 'Juice Oracle создал ${name}. Он долго дорабатывал оракул, чтобы собрать в нём лучшие идеи из разных систем для соло-ролевых игр.';
	@override String get getPdfs => 'Получить PDF Juice Oracle';
	@override String get license => 'Juice Oracle распространяется по лицензии CC BY-NC-SA 4.0. Русский перевод таблиц оракула — по той же лицензии.';
}

// Path: about.developer
class _Translations$about$developer$ru extends Translations$about$developer$en {
	_Translations$about$developer$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Разработчик приложения';
	@override String body({required Object name}) => 'Приложение независимо создал ${name} — художник и программист, который любит игры всех видов. Сделано просто для удовольствия, чтобы Juice Oracle стал доступнее!';
	@override String get github => 'GitHub';
	@override String get source => 'Код';
}

// Path: common.relativeTime
class _Translations$common$relativeTime$ru extends Translations$common$relativeTime$en {
	_Translations$common$relativeTime$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get justNow => 'Только что';
	@override String minutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} мин назад',
		few: '${n} мин назад',
		many: '${n} мин назад',
		other: '${n} мин назад',
	);
	@override String hoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} ч назад',
		few: '${n} ч назад',
		many: '${n} ч назад',
		other: '${n} ч назад',
	);
	@override String daysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} дн. назад',
		few: '${n} дн. назад',
		many: '${n} дн. назад',
		other: '${n} дн. назад',
	);
}

// Path: dice.results
class _Translations$dice$results$ru extends Translations$dice$results$en {
	_Translations$dice$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String advantage({required Object dice}) => '${dice} (преимущество)';
	@override String disadvantage({required Object dice}) => '${dice} (помеха)';
	@override String skewed({required Object dice, required Object skew}) => '${dice} (смещение ${skew})';
	@override String chose({required Object chosen, required Object discarded}) => 'Выбрано ${chosen} вместо ${discarded}';
}

// Path: dice.dialog
class _Translations$dice$dialog$ru extends Translations$dice$dialog$en {
	_Translations$dice$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Бросок кубиков';
	@override late final _Translations$dice$dialog$subtitle$ru subtitle = _Translations$dice$dialog$subtitle$ru._(_root);
	@override late final _Translations$dice$dialog$modes$ru modes = _Translations$dice$dialog$modes$ru._(_root);
	@override String modeSemantics({required Object mode}) => 'Режим кубиков: ${mode}';
	@override String get quickRoll => 'Быстрый бросок';
	@override String get customConfiguration => 'Свой набор';
	@override late final _Translations$dice$dialog$standardPresets$ru standardPresets = _Translations$dice$dialog$standardPresets$ru._(_root);
	@override late final _Translations$dice$dialog$fatePresets$ru fatePresets = _Translations$dice$dialog$fatePresets$ru._(_root);
	@override String get count => 'Количество';
	@override String get dieType => 'Тип кубика';
	@override String get fateDice => 'Кубики Fate';
	@override String get fateInfo => 'У кубика Fate три грани: [+] плюс, [ ] пусто, [−] минус. Juice бросает 2dF для проверки судьбы.';
	@override String decrease({required Object label}) => 'Уменьшить: ${label}';
	@override String increase({required Object label}) => 'Увеличить: ${label}';
	@override String get decreaseModifier => 'Уменьшить модификатор';
	@override String get increaseModifier => 'Увеличить модификатор';
	@override String get skew => 'Смещение';
	@override String get noSkew => 'Без смещения';
	@override String highSkew({required Object skew}) => 'Вверх (${skew})';
	@override String lowSkew({required Object skew}) => 'Вниз (${skew})';
	@override String get skewHint => 'Смещение сдвигает результат d6 к меньшим или большим значениям';
	@override String get advantage => 'Преимущество';
	@override String get disadvantage => 'Помеха';
	@override String get modifier => 'Модификатор';
	@override String get rollPreview => 'Предпросмотр броска';
	@override String get roll => 'Бросить!';
}

// Path: home.clearHistory
class _Translations$home$clearHistory$ru extends Translations$home$clearHistory$en {
	_Translations$home$clearHistory$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Очистить историю?';
	@override String get message => 'Вся история бросков этой сессии будет удалена.';
}

// Path: home.newSession
class _Translations$home$newSession$ru extends Translations$home$newSession$en {
	_Translations$home$newSession$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Новая сессия';
	@override String get nameLabel => 'Название сессии';
	@override String get nameHint => 'например, Поход в подземелье';
	@override String get notesLabel => 'Заметки (необязательно)';
	@override String get notesHint => 'например, воин 3-го уровня';
}

// Path: home.snackbar
class _Translations$home$snackbar$ru extends Translations$home$snackbar$en {
	_Translations$home$snackbar$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String sessionCreated({required Object name}) => 'Сессия создана: ${name}';
	@override String sessionDeleted({required Object name}) => 'Сессия удалена: ${name}';
	@override String sessionImported({required Object name}) => 'Сессия импортирована: ${name}';
	@override String get sessionCopied => 'Сессия скопирована в буфер обмена! Вставьте её в надёжное место, чтобы сохранить копию.';
	@override String get sessionCopyFailed => 'Не удалось скопировать сессию';
	@override String get noSessionInClipboard => 'В буфере обмена нет данных сессии';
	@override String get allSessionsCopied => 'Все сессии скопированы в буфер обмена';
	@override String get sessionsCopyFailed => 'Не удалось скопировать сессии';
	@override String get noBackupInClipboard => 'В буфере обмена нет резервной копии Juice Roll';
	@override String sessionsImported({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Импортирована ${n} сессия',
		few: 'Импортировано ${n} сессии',
		many: 'Импортировано ${n} сессий',
		other: 'Импортировано ${n} сессии',
	);
}

// Path: home.buttons
class _Translations$home$buttons$ru extends Translations$home$buttons$en {
	_Translations$home$buttons$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get details => 'Детали';
	@override String get immerse => 'Погружение';
	@override String get fate => 'Судьба';
	@override String get scene => 'Сцена';
	@override String get expect => 'Ожидание';
	@override String get scale => 'Шкала';
	@override String get interrupt => 'Поворот';
	@override String get meaning => 'Смысл';
	@override String get name => 'Имя';
	@override String get random => 'Таблицы';
	@override String get quest => 'Квест';
	@override String get challenge => 'Испытание';
	@override String get price => 'Плата';
	@override String get wilderness => 'Дикие земли';
	@override String get monster => 'Монстр';
	@override String get npc => 'НИП';
	@override String get dialog => 'Диалог';
	@override String get settlement => 'Поселение';
	@override String get treasure => 'Сокровища';
	@override String get dungeon => 'Подземелье';
	@override String get location => 'Локация';
	@override String get npcTalk => 'Разговор';
	@override String get abstract => 'Иконки';
	@override String get dice => 'Кубики';
}

// Path: home.history
class _Translations$home$history$ru extends Translations$home$history$en {
	_Translations$home$history$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'История бросков';
	@override String get clearButton => 'Очистить историю бросков';
	@override String get clearTooltip => 'Очистить историю';
	@override String get empty => 'Бросков пока нет';
	@override String get emptyHint => 'Нажмите кнопку оракула, чтобы начать';
	@override String loadingMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Загрузка… (остался ${n})',
		few: 'Загрузка… (осталось ${n})',
		many: 'Загрузка… (осталось ${n})',
		other: 'Загрузка… (осталось ${n})',
	);
	@override late final _Translations$home$history$details$ru details = _Translations$home$history$details$ru._(_root);
}

// Path: results.dice
class _Translations$results$dice$ru extends Translations$results$dice$en {
	_Translations$results$dice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get advantage => 'ПРЕИМ.';
	@override String get disadvantage => 'ПОМЕХА';
	@override String skew({required Object skew}) => 'СМЕЩ. ${skew}';
	@override String get discarded => 'Отброшено: ';
}

// Path: sessions.selector
class _Translations$sessions$selector$ru extends Translations$sessions$selector$en {
	_Translations$sessions$selector$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сессии';
	@override String get importButton => 'Импорт';
	@override String get backupOptions => 'Резервное копирование сессий';
	@override String get backupAll => 'Резервная копия всех сессий';
	@override String get importBackup => 'Импорт резервной копии';
	@override String get newSession => 'Новая сессия';
	@override String get newSessionSubtitle => 'Начать новое приключение';
	@override String get settingsTooltip => 'Настройки';
	@override String get detailsTooltip => 'Подробности';
	@override String rollsAndDate({required num n, required Object date}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} бросок • ${date}',
		few: '${n} броска • ${date}',
		many: '${n} бросков • ${date}',
		other: '${n} броска • ${date}',
	);
	@override String sessionCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} сессия',
		few: '${n} сессии',
		many: '${n} сессий',
		other: '${n} сессии',
	);
}

// Path: sessions.delete
class _Translations$sessions$delete$ru extends Translations$sessions$delete$en {
	_Translations$sessions$delete$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Удалить сессию?';
	@override String confirmCurrent({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} броском?',
		few: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} бросками?',
		many: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} бросками?',
		other: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} броска?',
	);
	@override String confirm({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Удалить «${name}»? ${n} бросок будет удалён навсегда.',
		few: 'Удалить «${name}»? Все ${n} броска будут удалены навсегда.',
		many: 'Удалить «${name}»? Все ${n} бросков будут удалены навсегда.',
		other: 'Удалить «${name}»? Все ${n} броска будут удалены навсегда.',
	);
	@override String get button => 'Удалить';
}

// Path: sessions.details
class _Translations$sessions$details$ru extends Translations$sessions$details$en {
	_Translations$sessions$details$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get nameLabel => 'Название сессии';
	@override String get statsTitle => 'Статистика сессии';
	@override String get rolls => 'Броски';
	@override String get maxRolls => 'Макс. бросков';
	@override String get unlimited => 'Без ограничений';
	@override String get created => 'Создана';
	@override String get lastPlayed => 'Последняя игра';
	@override String get notesTitle => 'Заметки';
	@override String get notesHint => 'Добавьте заметки о сессии…';
	@override String get noNotes => 'Заметок пока нет';
	@override String get export => 'Экспорт';
	@override String get settings => 'Настройки';
	@override String get currentSession => 'Это текущая сессия';
	@override String get save => 'Сохранить';
	@override String get updated => 'Сессия обновлена';
	@override String get notUpdated => 'Сессию не удалось обновить';
}

// Path: sessions.settings
class _Translations$sessions$settings$ru extends Translations$sessions$settings$en {
	_Translations$sessions$settings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки сессии';
	@override String get historyTitle => 'Настройки истории';
	@override String get maxRollsTitle => 'Лимит бросков в истории';
	@override String get maxRollsSubtitle => 'Хранить в сессии только последние броски';
	@override String get maxRollsLabel => 'Максимум бросков';
	@override String get maxRollsHint => 'например, 1000';
	@override String get rollsSuffix => 'бросков';
	@override String get lowerLimitWarning => 'Если сохранить меньший лимит, старые броски удалятся навсегда.';
	@override String get unlimitedHistory => 'История без ограничений';
	@override String get usageTitle => 'Текущее использование';
	@override String get rollsInHistory => 'Бросков в истории';
	@override String get currentLimit => 'Текущий лимит';
	@override String get unlimited => 'Без ограничений';
	@override String get usage => 'Заполнено';
	@override String usagePercent({required Object percent}) => '${percent}%';
	@override String get save => 'Сохранить';
	@override String get saved => 'Настройки сессии сохранены';
	@override String get notSaved => 'Настройки сессии не удалось сохранить';
}

// Path: sessions.persistenceError
class _Translations$sessions$persistenceError$ru extends Translations$sessions$persistenceError$en {
	_Translations$sessions$persistenceError$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get loadFailed => 'Не удалось загрузить данные сессий. Сохранённые данные не изменились.';
	@override String get sessionNotFound => 'Выбранная сессия не найдена.';
	@override String get switchFailed => 'Не удалось загрузить выбранную сессию.';
	@override String get createFailed => 'Не удалось сохранить новую сессию.';
	@override String get deleteFailed => 'Не удалось удалить сессию.';
	@override String get updateFailed => 'Не удалось сохранить изменения сессии.';
	@override String get settingsFailed => 'Не удалось сохранить настройки сессии.';
	@override String get importFailed => 'Не удалось импортировать сессию.';
	@override String get backupFailed => 'Не удалось скопировать сессии в буфер обмена.';
	@override String get backupImportFailed => 'Не удалось импортировать резервную копию сессий.';
	@override String get detailsLoadFailed => 'Не удалось загрузить сессию.';
	@override String get saveFailed => 'Не удалось сохранить изменения сессии. Повторите попытку, прежде чем закрывать приложение.';
}

// Path: dice.dialog.subtitle
class _Translations$dice$dialog$subtitle$ru extends Translations$dice$dialog$subtitle$en {
	_Translations$dice$dialog$subtitle$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get standard => 'Обычные многогранные кубики';
	@override String get fate => 'Кубики Fate для проверок оракула';
	@override String get ironsworn => 'Кубики Ironsworn/Starforged';
}

// Path: dice.dialog.modes
class _Translations$dice$dialog$modes$ru extends Translations$dice$dialog$modes$en {
	_Translations$dice$dialog$modes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get standard => 'Обычные';
	@override String get fate => 'Fate';
	@override String get ironsworn => 'Ironsworn';
}

// Path: dice.dialog.standardPresets
class _Translations$dice$dialog$standardPresets$ru extends Translations$dice$dialog$standardPresets$en {
	_Translations$dice$dialog$standardPresets$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get d6 => 'Оракул, простые проверки';
	@override String get twoD6 => 'PbtA, броски реакции';
	@override String get d10 => 'Полутаблицы, ряд иконок';
	@override String get d100 => 'Поиск по таблицам';
	@override String get d20 => 'Проверки D&D 5e';
	@override String get threeD6 => 'Генерация характеристик';
}

// Path: dice.dialog.fatePresets
class _Translations$dice$dialog$fatePresets$ru extends Translations$dice$dialog$fatePresets$en {
	_Translations$dice$dialog$fatePresets$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get twoDF => 'Проверка судьбы (Juice)';
	@override String get fourDF => 'Fate Core/Accelerated';
	@override String get oneDF => 'Один кубик Fate';
}

// Path: home.history.details
class _Translations$home$history$details$ru extends Translations$home$history$details$en {
	_Translations$home$history$details$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String dice({required Object dice}) => 'Кубики: ${dice}';
	@override String total({required Object total}) => 'Сумма: ${total}';
	@override String result({required Object result}) => 'Результат: ${result}';
	@override String rolledAt({required Object time}) => 'Брошено в ${time}';
	@override String get setPosition => 'Сделать текущей позицией';
	@override String positionSet({required Object position}) => '📍 Позиция: ${position}';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'about.title' => 'О Juice',
			'about.whatIsJuice.title' => 'Что такое Juice?',
			'about.whatIsJuice.body' => 'Juice — оракул для соло-ролевых игр. Он компактный, его удобно брать в дорогу, но при этом он гибкий и полный. Это плотный набор универсальных таблиц, которые обогатят вашу игру.\n\nБольшой упор сделан на погружение и общение с НИП: обычно это самые интересные моменты соло-сессии.\n\nЕсли вы знаете систему Mythic, оракул покажется вам знакомым. В нём есть свои варианты главных компонентов Mythic: проверки судьбы, таблиц смысла, случайных событий и переходов между сценами.',
			'about.creator.title' => 'Автор Juice Oracle',
			'about.creator.body' => ({required Object name}) => 'Juice Oracle создал ${name}. Он долго дорабатывал оракул, чтобы собрать в нём лучшие идеи из разных систем для соло-ролевых игр.',
			'about.creator.getPdfs' => 'Получить PDF Juice Oracle',
			'about.creator.license' => 'Juice Oracle распространяется по лицензии CC BY-NC-SA 4.0. Русский перевод таблиц оракула — по той же лицензии.',
			'about.developer.title' => 'Разработчик приложения',
			'about.developer.body' => ({required Object name}) => 'Приложение независимо создал ${name} — художник и программист, который любит игры всех видов. Сделано просто для удовольствия, чтобы Juice Oracle стал доступнее!',
			'about.developer.github' => 'GitHub',
			'about.developer.source' => 'Код',
			'about.footer' => 'Удачных приключений!',
			'common.cancel' => 'Отмена',
			'common.close' => 'Закрыть',
			'common.retry' => 'Повторить',
			'common.clear' => 'Очистить',
			'common.create' => 'Создать',
			'common.switchTo' => 'Перейти',
			'common.languageName' => 'Русский',
			'common.language' => 'Язык',
			'common.systemLanguage' => 'Как в системе',
			'common.relativeTime.justNow' => 'Только что',
			'common.relativeTime.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} мин назад', few: '${n} мин назад', many: '${n} мин назад', other: '${n} мин назад', ), 
			'common.relativeTime.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} ч назад', few: '${n} ч назад', many: '${n} ч назад', other: '${n} ч назад', ), 
			'common.relativeTime.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} дн. назад', few: '${n} дн. назад', many: '${n} дн. назад', other: '${n} дн. назад', ), 
			'common.dateAtTime' => ({required Object date, required Object time}) => '${date} в ${time}',
			'dice.results.advantage' => ({required Object dice}) => '${dice} (преимущество)',
			'dice.results.disadvantage' => ({required Object dice}) => '${dice} (помеха)',
			'dice.results.skewed' => ({required Object dice, required Object skew}) => '${dice} (смещение ${skew})',
			'dice.results.chose' => ({required Object chosen, required Object discarded}) => 'Выбрано ${chosen} вместо ${discarded}',
			'dice.dialog.title' => 'Бросок кубиков',
			'dice.dialog.subtitle.standard' => 'Обычные многогранные кубики',
			'dice.dialog.subtitle.fate' => 'Кубики Fate для проверок оракула',
			'dice.dialog.subtitle.ironsworn' => 'Кубики Ironsworn/Starforged',
			'dice.dialog.modes.standard' => 'Обычные',
			'dice.dialog.modes.fate' => 'Fate',
			'dice.dialog.modes.ironsworn' => 'Ironsworn',
			'dice.dialog.modeSemantics' => ({required Object mode}) => 'Режим кубиков: ${mode}',
			'dice.dialog.quickRoll' => 'Быстрый бросок',
			'dice.dialog.customConfiguration' => 'Свой набор',
			'dice.dialog.standardPresets.d6' => 'Оракул, простые проверки',
			'dice.dialog.standardPresets.twoD6' => 'PbtA, броски реакции',
			'dice.dialog.standardPresets.d10' => 'Полутаблицы, ряд иконок',
			'dice.dialog.standardPresets.d100' => 'Поиск по таблицам',
			'dice.dialog.standardPresets.d20' => 'Проверки D&D 5e',
			'dice.dialog.standardPresets.threeD6' => 'Генерация характеристик',
			'dice.dialog.fatePresets.twoDF' => 'Проверка судьбы (Juice)',
			'dice.dialog.fatePresets.fourDF' => 'Fate Core/Accelerated',
			'dice.dialog.fatePresets.oneDF' => 'Один кубик Fate',
			'dice.dialog.count' => 'Количество',
			'dice.dialog.dieType' => 'Тип кубика',
			'dice.dialog.fateDice' => 'Кубики Fate',
			'dice.dialog.fateInfo' => 'У кубика Fate три грани: [+] плюс, [ ] пусто, [−] минус. Juice бросает 2dF для проверки судьбы.',
			'dice.dialog.decrease' => ({required Object label}) => 'Уменьшить: ${label}',
			'dice.dialog.increase' => ({required Object label}) => 'Увеличить: ${label}',
			'dice.dialog.decreaseModifier' => 'Уменьшить модификатор',
			'dice.dialog.increaseModifier' => 'Увеличить модификатор',
			'dice.dialog.skew' => 'Смещение',
			'dice.dialog.noSkew' => 'Без смещения',
			'dice.dialog.highSkew' => ({required Object skew}) => 'Вверх (${skew})',
			'dice.dialog.lowSkew' => ({required Object skew}) => 'Вниз (${skew})',
			'dice.dialog.skewHint' => 'Смещение сдвигает результат d6 к меньшим или большим значениям',
			'dice.dialog.advantage' => 'Преимущество',
			'dice.dialog.disadvantage' => 'Помеха',
			'dice.dialog.modifier' => 'Модификатор',
			'dice.dialog.rollPreview' => 'Предпросмотр броска',
			'dice.dialog.roll' => 'Бросить!',
			'home.appTitle' => 'JuiceRoll',
			'home.brandShort' => 'Juice',
			'home.aboutButton' => 'О Juice Roll',
			'home.loadingSession' => 'Загрузка сессии…',
			'home.sessionUnavailable' => 'Данные сессии недоступны',
			'home.storageErrorTooltip' => 'Ошибка хранилища сессий',
			'home.sessionNotSaved' => 'Сессия не сохранена',
			'home.clearHistory.title' => 'Очистить историю?',
			'home.clearHistory.message' => 'Вся история бросков этой сессии будет удалена.',
			'home.newSession.title' => 'Новая сессия',
			'home.newSession.nameLabel' => 'Название сессии',
			'home.newSession.nameHint' => 'например, Поход в подземелье',
			'home.newSession.notesLabel' => 'Заметки (необязательно)',
			'home.newSession.notesHint' => 'например, воин 3-го уровня',
			'home.snackbar.sessionCreated' => ({required Object name}) => 'Сессия создана: ${name}',
			'home.snackbar.sessionDeleted' => ({required Object name}) => 'Сессия удалена: ${name}',
			'home.snackbar.sessionImported' => ({required Object name}) => 'Сессия импортирована: ${name}',
			'home.snackbar.sessionCopied' => 'Сессия скопирована в буфер обмена! Вставьте её в надёжное место, чтобы сохранить копию.',
			'home.snackbar.sessionCopyFailed' => 'Не удалось скопировать сессию',
			'home.snackbar.noSessionInClipboard' => 'В буфере обмена нет данных сессии',
			'home.snackbar.allSessionsCopied' => 'Все сессии скопированы в буфер обмена',
			'home.snackbar.sessionsCopyFailed' => 'Не удалось скопировать сессии',
			'home.snackbar.noBackupInClipboard' => 'В буфере обмена нет резервной копии Juice Roll',
			'home.snackbar.sessionsImported' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Импортирована ${n} сессия', few: 'Импортировано ${n} сессии', many: 'Импортировано ${n} сессий', other: 'Импортировано ${n} сессии', ), 
			'home.selectSession' => ({required Object name}) => 'Выбрать сессию: ${name}',
			'home.buttons.details' => 'Детали',
			'home.buttons.immerse' => 'Погружение',
			'home.buttons.fate' => 'Судьба',
			'home.buttons.scene' => 'Сцена',
			'home.buttons.expect' => 'Ожидание',
			'home.buttons.scale' => 'Шкала',
			'home.buttons.interrupt' => 'Поворот',
			'home.buttons.meaning' => 'Смысл',
			'home.buttons.name' => 'Имя',
			'home.buttons.random' => 'Таблицы',
			'home.buttons.quest' => 'Квест',
			'home.buttons.challenge' => 'Испытание',
			'home.buttons.price' => 'Плата',
			'home.buttons.wilderness' => 'Дикие земли',
			'home.buttons.monster' => 'Монстр',
			'home.buttons.npc' => 'НИП',
			'home.buttons.dialog' => 'Диалог',
			'home.buttons.settlement' => 'Поселение',
			'home.buttons.treasure' => 'Сокровища',
			'home.buttons.dungeon' => 'Подземелье',
			'home.buttons.location' => 'Локация',
			'home.buttons.npcTalk' => 'Разговор',
			'home.buttons.abstract' => 'Иконки',
			'home.buttons.dice' => 'Кубики',
			'home.history.title' => 'История бросков',
			'home.history.clearButton' => 'Очистить историю бросков',
			'home.history.clearTooltip' => 'Очистить историю',
			'home.history.empty' => 'Бросков пока нет',
			'home.history.emptyHint' => 'Нажмите кнопку оракула, чтобы начать',
			'home.history.loadingMore' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Загрузка… (остался ${n})', few: 'Загрузка… (осталось ${n})', many: 'Загрузка… (осталось ${n})', other: 'Загрузка… (осталось ${n})', ), 
			'home.history.details.dice' => ({required Object dice}) => 'Кубики: ${dice}',
			'home.history.details.total' => ({required Object total}) => 'Сумма: ${total}',
			'home.history.details.result' => ({required Object result}) => 'Результат: ${result}',
			'home.history.details.rolledAt' => ({required Object time}) => 'Брошено в ${time}',
			'home.history.details.setPosition' => 'Сделать текущей позицией',
			'home.history.details.positionSet' => ({required Object position}) => '📍 Позиция: ${position}',
			'results.dice.advantage' => 'ПРЕИМ.',
			'results.dice.disadvantage' => 'ПОМЕХА',
			'results.dice.skew' => ({required Object skew}) => 'СМЕЩ. ${skew}',
			'results.dice.discarded' => 'Отброшено: ',
			'results.rollTag' => ({required Object label, required Object roll}) => '${label}: ${roll}',
			'sessions.defaultName' => 'Основная сессия',
			'sessions.selector.title' => 'Сессии',
			'sessions.selector.importButton' => 'Импорт',
			'sessions.selector.backupOptions' => 'Резервное копирование сессий',
			'sessions.selector.backupAll' => 'Резервная копия всех сессий',
			'sessions.selector.importBackup' => 'Импорт резервной копии',
			'sessions.selector.newSession' => 'Новая сессия',
			'sessions.selector.newSessionSubtitle' => 'Начать новое приключение',
			'sessions.selector.settingsTooltip' => 'Настройки',
			'sessions.selector.detailsTooltip' => 'Подробности',
			'sessions.selector.rollsAndDate' => ({required num n, required Object date}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} бросок • ${date}', few: '${n} броска • ${date}', many: '${n} бросков • ${date}', other: '${n} броска • ${date}', ), 
			'sessions.selector.sessionCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} сессия', few: '${n} сессии', many: '${n} сессий', other: '${n} сессии', ), 
			'sessions.delete.title' => 'Удалить сессию?',
			'sessions.delete.confirmCurrent' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} броском?', few: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} бросками?', many: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} бросками?', other: 'Это текущая сессия. После удаления создастся новая пустая сессия. Удалить «${name}» с ${n} броска?', ), 
			'sessions.delete.confirm' => ({required num n, required Object name}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Удалить «${name}»? ${n} бросок будет удалён навсегда.', few: 'Удалить «${name}»? Все ${n} броска будут удалены навсегда.', many: 'Удалить «${name}»? Все ${n} бросков будут удалены навсегда.', other: 'Удалить «${name}»? Все ${n} броска будут удалены навсегда.', ), 
			'sessions.delete.button' => 'Удалить',
			'sessions.details.nameLabel' => 'Название сессии',
			'sessions.details.statsTitle' => 'Статистика сессии',
			'sessions.details.rolls' => 'Броски',
			'sessions.details.maxRolls' => 'Макс. бросков',
			'sessions.details.unlimited' => 'Без ограничений',
			'sessions.details.created' => 'Создана',
			'sessions.details.lastPlayed' => 'Последняя игра',
			'sessions.details.notesTitle' => 'Заметки',
			'sessions.details.notesHint' => 'Добавьте заметки о сессии…',
			'sessions.details.noNotes' => 'Заметок пока нет',
			'sessions.details.export' => 'Экспорт',
			'sessions.details.settings' => 'Настройки',
			'sessions.details.currentSession' => 'Это текущая сессия',
			'sessions.details.save' => 'Сохранить',
			'sessions.details.updated' => 'Сессия обновлена',
			'sessions.details.notUpdated' => 'Сессию не удалось обновить',
			'sessions.settings.title' => 'Настройки сессии',
			'sessions.settings.historyTitle' => 'Настройки истории',
			'sessions.settings.maxRollsTitle' => 'Лимит бросков в истории',
			'sessions.settings.maxRollsSubtitle' => 'Хранить в сессии только последние броски',
			'sessions.settings.maxRollsLabel' => 'Максимум бросков',
			'sessions.settings.maxRollsHint' => 'например, 1000',
			'sessions.settings.rollsSuffix' => 'бросков',
			'sessions.settings.lowerLimitWarning' => 'Если сохранить меньший лимит, старые броски удалятся навсегда.',
			'sessions.settings.unlimitedHistory' => 'История без ограничений',
			'sessions.settings.usageTitle' => 'Текущее использование',
			'sessions.settings.rollsInHistory' => 'Бросков в истории',
			'sessions.settings.currentLimit' => 'Текущий лимит',
			'sessions.settings.unlimited' => 'Без ограничений',
			'sessions.settings.usage' => 'Заполнено',
			'sessions.settings.usagePercent' => ({required Object percent}) => '${percent}%',
			'sessions.settings.save' => 'Сохранить',
			'sessions.settings.saved' => 'Настройки сессии сохранены',
			'sessions.settings.notSaved' => 'Настройки сессии не удалось сохранить',
			'sessions.persistenceError.loadFailed' => 'Не удалось загрузить данные сессий. Сохранённые данные не изменились.',
			'sessions.persistenceError.sessionNotFound' => 'Выбранная сессия не найдена.',
			'sessions.persistenceError.switchFailed' => 'Не удалось загрузить выбранную сессию.',
			'sessions.persistenceError.createFailed' => 'Не удалось сохранить новую сессию.',
			'sessions.persistenceError.deleteFailed' => 'Не удалось удалить сессию.',
			'sessions.persistenceError.updateFailed' => 'Не удалось сохранить изменения сессии.',
			'sessions.persistenceError.settingsFailed' => 'Не удалось сохранить настройки сессии.',
			'sessions.persistenceError.importFailed' => 'Не удалось импортировать сессию.',
			'sessions.persistenceError.backupFailed' => 'Не удалось скопировать сессии в буфер обмена.',
			'sessions.persistenceError.backupImportFailed' => 'Не удалось импортировать резервную копию сессий.',
			'sessions.persistenceError.detailsLoadFailed' => 'Не удалось загрузить сессию.',
			'sessions.persistenceError.saveFailed' => 'Не удалось сохранить изменения сессии. Повторите попытку, прежде чем закрывать приложение.',
			_ => null,
		};
	}
}
