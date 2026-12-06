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
	@override late final _Translations$challenge$ru challenge = _Translations$challenge$ru._(_root);
	@override late final _Translations$common$ru common = _Translations$common$ru._(_root);
	@override late final _Translations$conversation$ru conversation = _Translations$conversation$ru._(_root);
	@override late final _Translations$details$ru details = _Translations$details$ru._(_root);
	@override late final _Translations$dialogGenerator$ru dialogGenerator = _Translations$dialogGenerator$ru._(_root);
	@override late final _Translations$dice$ru dice = _Translations$dice$ru._(_root);
	@override late final _Translations$dungeon$ru dungeon = _Translations$dungeon$ru._(_root);
	@override late final _Translations$expectationCheck$ru expectationCheck = _Translations$expectationCheck$ru._(_root);
	@override late final _Translations$fateCheck$ru fateCheck = _Translations$fateCheck$ru._(_root);
	@override late final _Translations$home$ru home = _Translations$home$ru._(_root);
	@override late final _Translations$icons$ru icons = _Translations$icons$ru._(_root);
	@override late final _Translations$immersion$ru immersion = _Translations$immersion$ru._(_root);
	@override late final _Translations$ironsworn$ru ironsworn = _Translations$ironsworn$ru._(_root);
	@override late final _Translations$location$ru location = _Translations$location$ru._(_root);
	@override late final _Translations$meaning$ru meaning = _Translations$meaning$ru._(_root);
	@override late final _Translations$monster$ru monster = _Translations$monster$ru._(_root);
	@override late final _Translations$names$ru names = _Translations$names$ru._(_root);
	@override late final _Translations$nextScene$ru nextScene = _Translations$nextScene$ru._(_root);
	@override late final _Translations$npcAction$ru npcAction = _Translations$npcAction$ru._(_root);
	@override late final _Translations$payThePrice$ru payThePrice = _Translations$payThePrice$ru._(_root);
	@override late final _Translations$plotPoint$ru plotPoint = _Translations$plotPoint$ru._(_root);
	@override late final _Translations$quest$ru quest = _Translations$quest$ru._(_root);
	@override late final _Translations$randomEvent$ru randomEvent = _Translations$randomEvent$ru._(_root);
	@override late final _Translations$results$ru results = _Translations$results$ru._(_root);
	@override late final _Translations$scale$ru scale = _Translations$scale$ru._(_root);
	@override late final _Translations$sessions$ru sessions = _Translations$sessions$ru._(_root);
	@override late final _Translations$settlement$ru settlement = _Translations$settlement$ru._(_root);
	@override late final _Translations$treasure$ru treasure = _Translations$treasure$ru._(_root);
	@override late final _Translations$wilderness$ru wilderness = _Translations$wilderness$ru._(_root);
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

// Path: challenge
class _Translations$challenge$ru extends Translations$challenge$en {
	_Translations$challenge$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get physicalSkills => [
		'Медицина',
		'Выживание',
		'Уход за животными',
		'Выступление',
		'Запугивание',
		'Внимательность',
		'Ловкость рук',
		'Скрытность',
		'Акробатика',
		'Атлетика',
	];
	@override List<String> get mentalSkills => [
		'Инструменты',
		'Природа',
		'Анализ',
		'Убеждение',
		'Обман',
		'Языки',
		'Религия',
		'Магия',
		'История',
		'Проницательность',
	];
	@override late final _Translations$challenge$types$ru types = _Translations$challenge$types$ru._(_root);
	@override late final _Translations$challenge$dcMethods$ru dcMethods = _Translations$challenge$dcMethods$ru._(_root);
	@override late final _Translations$challenge$chances$ru chances = _Translations$challenge$chances$ru._(_root);
	@override late final _Translations$challenge$results$ru results = _Translations$challenge$results$ru._(_root);
	@override late final _Translations$challenge$display$ru display = _Translations$challenge$display$ru._(_root);
	@override late final _Translations$challenge$dialog$ru dialog = _Translations$challenge$dialog$ru._(_root);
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
	@override String get languageSaveFailed => 'Не удалось сохранить язык. Попробуйте ещё раз.';
	@override String get systemLanguage => 'Как в системе';
	@override late final _Translations$common$relativeTime$ru relativeTime = _Translations$common$relativeTime$ru._(_root);
	@override String dateAtTime({required Object date, required Object time}) => '${date} в ${time}';
}

// Path: conversation
class _Translations$conversation$ru extends Translations$conversation$en {
	_Translations$conversation$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get informationTypes => [
		'Связь с ПИ',
		'Связь с антагонистом',
		'Связь с НИП',
		'Денежная выгода',
		'Денежная потеря',
		'Рост влияния',
		'Потеря влияния',
		'Упущенная возможность',
		'Материальная выгода',
		'Материальная потеря',
		'Прояснение ума',
		'Помрачение ума',
		'Перемена к худшему',
		'Телесная сила',
		'Телесный урон',
		'Перемена к лучшему',
		'Важное озарение',
		'Духовный подъём',
		'Духовный упадок',
		'Новая возможность',
		'Изменение',
		'Засада',
		'Душевный подъём',
		'Душевная рана',
		'Сведения о прошлом',
		'Плохие вести',
		'Хорошие вести',
		'Обретение способности',
		'Обретение власти',
		'Истинная личность',
		'Местонахождение',
		'Утрата способности',
		'Утрата власти',
		'Правда — полная противоположность тому, что думали ПИ',
	];
	@override List<String> get informationTopics => [
		'любимый НИП',
		'благодетель ПИ',
		'воинственный НИП',
		'опасное для ПИ место',
		'презираемый НИП',
		'далёкое место',
		'группа, которая поддерживает ПИ',
		'главный антагонист',
		'артефакт, нужный для исполнения клятвы',
		'предмет, без которого не исполнить клятву',
		'человек с важными сведениями о побочном квесте',
		'человек с важными сведениями о важной линии',
		'прежде неизвестный персонаж, связанный с сюжетом',
		'безопасное для ПИ место',
		'тайное логово врага',
		'один из ПИ',
		'особое положение главного антагониста',
		'особое положение ПИ',
		'особое положение НИП',
		'предатель среди союзников ПИ',
		'вражеский вожак',
		'вражеский слуга',
		'вражеский шпион',
		'вражеская твердыня',
		'бывший враг, ставший союзником',
		'нынешний план врага',
		'будущий план врага',
		'важная линия',
		'враждебная группа, но не главный антагонист',
		'нынешнее место действия',
		'ближайшая цель',
		'все ПИ вместе',
		'дорога или путь к следующей локации',
		'основополагающая истина мира',
	];
	@override String informationLine({required Object type, required Object topic}) => '${type}: ${topic}';
	@override List<String> get companionResponses => [
		'Ты шутишь, если думаешь, что я на это пойду.',
		'Я отказываюсь участвовать в этом плане.',
		'Это не сработает, потому что… Должен быть способ получше.',
		'Ни за что, это слишком…',
		'Какая нам польза от…?',
		'Мне не нравится эта идея.',
		'Нам нужно задержаться здесь и заняться…',
		'А ты не думаешь, что есть риск…?',
		'А нам хватит… для этого?',
		'Это вариант, но я бы лучше…',
		'Иди вперёд. Я догоню позже.',
		'Сомневаюсь, но если немного подправить…',
		'По-моему, это неправильно…',
		'Да, но сначала нужно…',
		'Сначала надо разобраться с делами поважнее.',
		'Можно рискнуть, но нужен запасной план.',
		'Ладно, пойдёт, но только если подстрахуемся.',
		'Я в деле, но давай не упустим последствия.',
		'Не думаю, что это хорошо кончится.',
		'А можно ещё и…?',
		'Погоди, а если сделать ровно наоборот?',
		'А если пойти совсем неожиданным путём к…?',
		'У меня есть безумный план, и он может сработать…',
		'Да, но давай удивим их…',
		'Можно, но нужно убавить…',
		'Кому это выгодно?',
		'Что дальше?',
		'Когда нам…?',
		'Где нам…?',
		'И как ты собираешься…?',
		'Чего ты хочешь?',
		'До тебя только сейчас дошло?',
		'А как насчёт…?',
		'Ха!',
		'Это немного нечестно.',
		'Это очень плохая идея!',
		'Мне нужно кое-что тебе сказать…',
		'Почему это происходит?',
		'Это всё слишком для меня!',
		'На помощь!',
		'Берегись!',
		'Идём!',
		'Я хочу домой!',
		'Сейчас не время!',
		'Конечно, я за.',
		'Звучит хорошо, я в деле.',
		'Давай попробуем.',
		'Давай сделаем, возражений нет.',
		'Ладно, тут я с тобой.',
		'Решено, вперёд!',
	];
	@override List<String> get dialogTopics => [
		'Раскрытая тайна ПИ',
		'Личная травма',
		'Недавние перемены в семье НИП',
		'Недавние перемены в собственной семье',
		'Недавнее бездействие и его последствия',
		'Важная смерть',
		'Источник богатства',
		'Определённое место',
		'Раскрытая тайна врага',
		'Что все знают о враге',
		'Текущие события',
		'Знаменитости',
		'Знаменитые места',
		'Общие сведения о краях',
		'Важные политические связи',
		'Важные связи в обществе',
		'Недавно открытые сведения',
		'Хитроумные или безумные идеи',
		'Важные предметы',
		'Легенды о подвигах',
		'Легенды о реликвиях',
		'Местные отряды',
		'Особое снаряжение ремесла или занятия',
		'Особые навыки ремесла или занятия',
		'Влиятельные люди',
		'Недавние политические перемены',
		'Слухи о встречах с Перворождёнными',
		'Слухи о прошлом ПИ',
		'Слухи о прошлом НИП',
		'Меняющиеся политические союзы',
		'Мелкая работа или побочные квесты',
		'Как добыть знания',
		'Прошлое ПИ',
		'Прошлое НИП',
		'Прошлое общины',
		'Обычаи общины',
		'Нынешняя власть',
		'Кому достаётся богатство',
		'Неудачи ПИ',
		'Неудачи НИП',
		'Будущее общины',
		'Самый ценный опыт',
		'Кратчайший путь к славе',
		'Ценность опыта',
		'Собственное прошлое',
		'Собственные неудачи',
		'Предстоящие события',
		'Полезные знакомства',
		'У кого настоящая власть',
		'Почему власть пора сменить',
	];
	@override late final _Translations$conversation$favor$ru favor = _Translations$conversation$favor$ru._(_root);
	@override late final _Translations$conversation$results$ru results = _Translations$conversation$results$ru._(_root);
	@override late final _Translations$conversation$display$ru display = _Translations$conversation$display$ru._(_root);
	@override late final _Translations$conversation$dialog$ru dialog = _Translations$conversation$dialog$ru._(_root);
}

// Path: details
class _Translations$details$ru extends Translations$details$en {
	_Translations$details$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$details$types$ru types = _Translations$details$types$ru._(_root);
	@override List<DetailColor> get colors => [
		_Translations$details$colors$0$ru._(_root),
		_Translations$details$colors$1$ru._(_root),
		_Translations$details$colors$2$ru._(_root),
		_Translations$details$colors$3$ru._(_root),
		_Translations$details$colors$4$ru._(_root),
		_Translations$details$colors$5$ru._(_root),
		_Translations$details$colors$6$ru._(_root),
		_Translations$details$colors$7$ru._(_root),
		_Translations$details$colors$8$ru._(_root),
		_Translations$details$colors$9$ru._(_root),
	];
	@override List<String> get properties => [
		'Возраст',
		'Прочность',
		'Узнаваемость',
		'Сила',
		'Качество',
		'Редкость',
		'Размер',
		'Стиль',
		'Ценность',
		'Вес',
	];
	@override List<String> get intensities => [
		'Минимально',
		'Слабо',
		'Обыденно',
		'Умеренно',
		'Сильно',
		'Максимально',
	];
	@override String get unknownIntensity => 'Неизвестно';
	@override late final _Translations$details$modifiers$ru modifiers = _Translations$details$modifiers$ru._(_root);
	@override List<String> get histories => [
		'Предыстория',
		'Давняя линия',
		'Прошлая линия',
		'Давняя сцена',
		'Прошлая сцена',
		'Текущая линия',
		'Давнее действие',
		'Текущая сцена',
		'Прошлое действие',
		'Текущее действие',
	];
	@override late final _Translations$details$guidance$ru guidance = _Translations$details$guidance$ru._(_root);
	@override late final _Translations$details$results$ru results = _Translations$details$results$ru._(_root);
	@override late final _Translations$details$dialog$ru dialog = _Translations$details$dialog$ru._(_root);
}

// Path: dialogGenerator
class _Translations$dialogGenerator$ru extends Translations$dialogGenerator$en {
	_Translations$dialogGenerator$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$dialogGenerator$fragments$ru fragments = _Translations$dialogGenerator$fragments$ru._(_root);
	@override late final _Translations$dialogGenerator$fragmentDescriptions$ru fragmentDescriptions = _Translations$dialogGenerator$fragmentDescriptions$ru._(_root);
	@override late final _Translations$dialogGenerator$tones$ru tones = _Translations$dialogGenerator$tones$ru._(_root);
	@override late final _Translations$dialogGenerator$subjects$ru subjects = _Translations$dialogGenerator$subjects$ru._(_root);
	@override late final _Translations$dialogGenerator$tenses$ru tenses = _Translations$dialogGenerator$tenses$ru._(_root);
	@override late final _Translations$dialogGenerator$results$ru results = _Translations$dialogGenerator$results$ru._(_root);
	@override late final _Translations$dialogGenerator$display$ru display = _Translations$dialogGenerator$display$ru._(_root);
	@override late final _Translations$dialogGenerator$dialog$ru dialog = _Translations$dialogGenerator$dialog$ru._(_root);
}

// Path: dice
class _Translations$dice$ru extends Translations$dice$en {
	_Translations$dice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$dice$results$ru results = _Translations$dice$results$ru._(_root);
	@override late final _Translations$dice$dialog$ru dialog = _Translations$dice$dialog$ru._(_root);
}

// Path: dungeon
class _Translations$dungeon$ru extends Translations$dungeon$en {
	_Translations$dungeon$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$dungeon$areaTypes$ru areaTypes = _Translations$dungeon$areaTypes$ru._(_root);
	@override List<String> get passages => [
		'Тупик',
		'Узкий лаз',
		'Мост',
		'Длинный',
		'Широкий',
		'Как ожидалось',
		'Поворот под прямым углом',
		'Боковой проход',
		'Развилка на 3 пути',
		'Перекрёсток на 4 пути',
	];
	@override List<String> get conditions => [
		'Частично обрушено',
		'Дыры в полу',
		'Затоплено',
		'Пепел / гарь',
		'Повреждено',
		'Как ожидалось',
		'Голые стены',
		'Следы стоянки',
		'Переделано под другое',
		'Нетронуто',
	];
	@override late final _Translations$dungeon$names$ru names = _Translations$dungeon$names$ru._(_root);
	@override late final _Translations$dungeon$encounters$ru encounters = _Translations$dungeon$encounters$ru._(_root);
	@override late final _Translations$dungeon$monster$ru monster = _Translations$dungeon$monster$ru._(_root);
	@override late final _Translations$dungeon$trap$ru trap = _Translations$dungeon$trap$ru._(_root);
	@override List<String> get features => [
		'Библиотека',
		'Фреска',
		'Грибы',
		'Темница',
		'Руны',
		'Алтарь',
		'Кладовая',
		'Хранилище',
		'Колодец',
		'Мастерская',
	];
	@override late final _Translations$dungeon$detailKinds$ru detailKinds = _Translations$dungeon$detailKinds$ru._(_root);
	@override late final _Translations$dungeon$phases$ru phases = _Translations$dungeon$phases$ru._(_root);
	@override late final _Translations$dungeon$trapOutcomes$ru trapOutcomes = _Translations$dungeon$trapOutcomes$ru._(_root);
	@override late final _Translations$dungeon$trapOutcomeDescriptions$ru trapOutcomeDescriptions = _Translations$dungeon$trapOutcomeDescriptions$ru._(_root);
	@override late final _Translations$dungeon$results$ru results = _Translations$dungeon$results$ru._(_root);
	@override late final _Translations$dungeon$display$ru display = _Translations$dungeon$display$ru._(_root);
	@override late final _Translations$dungeon$dialog$ru dialog = _Translations$dungeon$dialog$ru._(_root);
}

// Path: expectationCheck
class _Translations$expectationCheck$ru extends Translations$expectationCheck$en {
	_Translations$expectationCheck$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$expectationCheck$outcomes$ru outcomes = _Translations$expectationCheck$outcomes$ru._(_root);
	@override late final _Translations$expectationCheck$results$ru results = _Translations$expectationCheck$results$ru._(_root);
	@override late final _Translations$expectationCheck$display$ru display = _Translations$expectationCheck$display$ru._(_root);
	@override late final _Translations$expectationCheck$dialog$ru dialog = _Translations$expectationCheck$dialog$ru._(_root);
}

// Path: fateCheck
class _Translations$fateCheck$ru extends Translations$fateCheck$en {
	_Translations$fateCheck$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$fateCheck$likelihoods$ru likelihoods = _Translations$fateCheck$likelihoods$ru._(_root);
	@override late final _Translations$fateCheck$outcomes$ru outcomes = _Translations$fateCheck$outcomes$ru._(_root);
	@override late final _Translations$fateCheck$triggers$ru triggers = _Translations$fateCheck$triggers$ru._(_root);
	@override List<String> get intensities => [
		'Минимальная',
		'Малая',
		'Обыденная',
		'Умеренная',
		'Большая',
		'Максимальная',
	];
	@override String get intensityUnknown => 'Неизвестно';
	@override List<String> get becauseExamples => [
		'Минимальная: причина почти не важна — мелочь или слабое оправдание.',
		'Малая: причина небольшая — лёгкое влияние или второстепенный фактор.',
		'Обыденная: причина обычная — привычная или ожидаемая.',
		'Умеренная: причина существенная — ясная и значимая.',
		'Большая: причина драматичная — сильная и весомая.',
		'Максимальная: причина подавляющая — она меняет всё.',
	];
	@override List<String> get becausePrompts => [
		'Потому что… это почти не важно. (Например, случайная реплика, слабый ветер, мелкая помеха.)',
		'Потому что… чашу весов склонила мелочь. (Например, едва заметная улика, небольшое препятствие.)',
		'Потому что… так и должно было быть. (Например, рутина, обычный ход дел, чего вы и ждали.)',
		'Потому что… есть явная причина. (Например, весомая улика, прямая причина, важное событие.)',
		'Потому что… случилось что-то драматичное. (Например, крутой поворот, могучая сила, громкое разоблачение.)',
		'Потому что… причина непреодолима. (Например, вмешалась судьба, всё перевернулось, игра изменилась.)',
	];
	@override late final _Translations$fateCheck$results$ru results = _Translations$fateCheck$results$ru._(_root);
	@override late final _Translations$fateCheck$display$ru display = _Translations$fateCheck$display$ru._(_root);
	@override late final _Translations$fateCheck$fateRoll$ru fateRoll = _Translations$fateCheck$fateRoll$ru._(_root);
	@override late final _Translations$fateCheck$dialog$ru dialog = _Translations$fateCheck$dialog$ru._(_root);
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

// Path: icons
class _Translations$icons$ru extends Translations$icons$en {
	_Translations$icons$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$icons$results$ru results = _Translations$icons$results$ru._(_root);
	@override late final _Translations$icons$display$ru display = _Translations$icons$display$ru._(_root);
	@override late final _Translations$icons$dialog$ru dialog = _Translations$icons$dialog$ru._(_root);
}

// Path: immersion
class _Translations$immersion$ru extends Translations$immersion$en {
	_Translations$immersion$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$immersion$senses$ru senses = _Translations$immersion$senses$ru._(_root);
	@override late final _Translations$immersion$details$ru details = _Translations$immersion$details$ru._(_root);
	@override List<String> get where => [
		'сверху',
		'позади',
		'впереди',
		'в воздухе',
		'вдалеке',
		'в соседней комнате',
		'в тени',
		'рядом с вами',
		'на земле',
		'внизу',
	];
	@override List<String> get negativeEmotions => [
		'Отчаяние',
		'Паника',
		'Страх',
		'Отвращение',
		'Гнев',
		'Грусть',
		'Высокомерие',
		'Растерянность',
		'Апатия',
		'Дежавю',
	];
	@override List<String> get positiveEmotions => [
		'Надежда',
		'Облегчение',
		'Смелость',
		'Желание',
		'Спокойствие',
		'Радость',
		'Самоотверженность',
		'Ясность',
		'Ностальгия',
		'Благоговение',
	];
	@override List<String> get causes => [
		'помощь уже в пути',
		'оно приближается',
		'это может быть ценным',
		'это напоминает о детстве',
		'это напоминает о недавнем',
		'источник неизвестен',
		'потом оно вдруг исчезает',
		'вы это узнаёте',
		'вас об этом предупреждали',
		'вы этого не ждали',
	];
	@override late final _Translations$immersion$results$ru results = _Translations$immersion$results$ru._(_root);
	@override late final _Translations$immersion$display$ru display = _Translations$immersion$display$ru._(_root);
	@override late final _Translations$immersion$dialog$ru dialog = _Translations$immersion$dialog$ru._(_root);
}

// Path: ironsworn
class _Translations$ironsworn$ru extends Translations$ironsworn$en {
	_Translations$ironsworn$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$ironsworn$outcomes$ru outcomes = _Translations$ironsworn$outcomes$ru._(_root);
	@override late final _Translations$ironsworn$outcomeDescriptions$ru outcomeDescriptions = _Translations$ironsworn$outcomeDescriptions$ru._(_root);
	@override late final _Translations$ironsworn$odds$ru odds = _Translations$ironsworn$odds$ru._(_root);
	@override late final _Translations$ironsworn$oddsShort$ru oddsShort = _Translations$ironsworn$oddsShort$ru._(_root);
	@override String yesOnRange({required Object from}) => '«Да» на ${from}–100';
	@override late final _Translations$ironsworn$results$ru results = _Translations$ironsworn$results$ru._(_root);
	@override late final _Translations$ironsworn$display$ru display = _Translations$ironsworn$display$ru._(_root);
	@override late final _Translations$ironsworn$dialog$ru dialog = _Translations$ironsworn$dialog$ru._(_root);
}

// Path: location
class _Translations$location$ru extends Translations$location$en {
	_Translations$location$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$location$directions$ru directions = _Translations$location$directions$ru._(_root);
	@override late final _Translations$location$distances$ru distances = _Translations$location$distances$ru._(_root);
	@override late final _Translations$location$compassLetters$ru compassLetters = _Translations$location$compassLetters$ru._(_root);
	@override String get here => 'Здесь (центр)';
	@override String compass({required Object direction, required Object distance}) => '${direction}, ${distance}';
	@override String zoom({required Object row, required Object column}) => 'Клетка сетки [${row},${column}]';
	@override late final _Translations$location$results$ru results = _Translations$location$results$ru._(_root);
	@override late final _Translations$location$display$ru display = _Translations$location$display$ru._(_root);
	@override late final _Translations$location$dialog$ru dialog = _Translations$location$dialog$ru._(_root);
}

// Path: meaning
class _Translations$meaning$ru extends Translations$meaning$en {
	_Translations$meaning$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get adjectives => [
		'Древний',
		'Предать',
		'Скрыть',
		'Опасный',
		'Полезный',
		'Громкий',
		'Могучий',
		'Раскрыть',
		'Преобразить',
		'Неожиданный',
		'Искусственный',
		'Пылающий',
		'Общаться',
		'Обмануть',
		'Грязный',
		'Неприятный',
		'Противостоять',
		'Мирный',
		'Ободряющий',
		'Особый',
	];
	@override List<String> get nouns => [
		'Бремя',
		'Сложность',
		'Конфликт',
		'Контроль',
		'Направление',
		'Счастье',
		'Память',
		'Движение',
		'Тень',
		'Доверие',
		'Помощь',
		'Разрыв',
		'Приказ',
		'Задержка',
		'Срок',
		'Неудача',
		'Схватка',
		'Уход',
		'Жертва',
		'Порог',
	];
	@override String phrase({required Object adjective, required Object noun}) => '${adjective} · ${noun}';
	@override late final _Translations$meaning$results$ru results = _Translations$meaning$results$ru._(_root);
}

// Path: monster
class _Translations$monster$ru extends Translations$monster$en {
	_Translations$monster$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<List<String>> get monsters => [
		[
			'Волк',
			'Ледяной мефит',
			'Зимний волк',
			'Йети',
			'Медведь-оборотень',
		],
		[
			'Скелет',
			'Скелет боевого коня',
			'Умертвие',
			'Кошмар',
			'Призрак',
		],
		[
			'Дроу',
			'Гигантский паук',
			'Квагот',
			'Фазовый паук',
			'Драук',
		],
		[
			'Гоблин',
			'Ворг',
			'Хобгоблин',
			'Багбир',
			'Хобгоблин-капитан',
		],
		[
			'Орк',
			'Орог',
			'Орк Глаз Груумша',
			'Тролль',
			'Вождь орков',
		],
		[
			'Кобольд',
			'Гигантская ласка',
			'Крылатый кобольд',
			'Стирж',
			'Молодой дракон',
		],
		[
			'Людоящер',
			'Гигантская ящерица',
			'Людоящер-шаман',
			'Гигантский крокодил',
			'Король людоящеров',
		],
		[
			'Зомби',
			'Упырь',
			'Мумия',
			'Зомби-огр',
			'Отродье вампира',
		],
		[
			'Чистокровный юань-ти',
			'Кокатрис',
			'Юань-ти проклинатель',
			'Василиск',
			'Медуза',
		],
		[
			'Гнолл',
			'Гигантская гиена',
			'Гнолл — вожак стаи',
			'Шакал-оборотень',
			'Ламия',
		],
		[
			'Веточная зараза',
			'Игольчатая зараза',
			'Лозовая зараза',
			'Ползучий холм',
			'Зелёная карга',
		],
		[
			'Бандит',
			'Головорез',
			'Разведчик',
			'Ветеран',
			'Главарь бандитов',
		],
	];
	@override String halfCr({required Object name}) => '${name} (½ CR)';
	@override String doubleCr({required Object name}) => '${name} (2× CR)';
	@override late final _Translations$monster$difficulties$ru difficulties = _Translations$monster$difficulties$ru._(_root);
	@override late final _Translations$monster$results$ru results = _Translations$monster$results$ru._(_root);
	@override late final _Translations$monster$display$ru display = _Translations$monster$display$ru._(_root);
	@override late final _Translations$monster$dialog$ru dialog = _Translations$monster$dialog$ru._(_root);
}

// Path: names
class _Translations$names$ru extends Translations$names$en {
	_Translations$names$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$names$syllables$ru syllables = _Translations$names$syllables$ru._(_root);
	@override late final _Translations$names$suffixes$ru suffixes = _Translations$names$suffixes$ru._(_root);
	@override late final _Translations$names$styles$ru styles = _Translations$names$styles$ru._(_root);
	@override late final _Translations$names$methods$ru methods = _Translations$names$methods$ru._(_root);
	@override late final _Translations$names$results$ru results = _Translations$names$results$ru._(_root);
	@override late final _Translations$names$display$ru display = _Translations$names$display$ru._(_root);
	@override late final _Translations$names$dialog$ru dialog = _Translations$names$dialog$ru._(_root);
}

// Path: nextScene
class _Translations$nextScene$ru extends Translations$nextScene$en {
	_Translations$nextScene$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$nextScene$sceneTypes$ru sceneTypes = _Translations$nextScene$sceneTypes$ru._(_root);
	@override late final _Translations$nextScene$sceneDescriptions$ru sceneDescriptions = _Translations$nextScene$sceneDescriptions$ru._(_root);
	@override late final _Translations$nextScene$followUps$ru followUps = _Translations$nextScene$followUps$ru._(_root);
	@override List<String> get focuses => [
		'Враг',
		'Существо',
		'Событие',
		'Местность',
		'Община',
		'Персонаж',
		'Сведения',
		'Локация',
		'Предмет',
		'Союзник',
	];
	@override late final _Translations$nextScene$alterGuidance$ru alterGuidance = _Translations$nextScene$alterGuidance$ru._(_root);
	@override late final _Translations$nextScene$alterExamples$ru alterExamples = _Translations$nextScene$alterExamples$ru._(_root);
	@override late final _Translations$nextScene$results$ru results = _Translations$nextScene$results$ru._(_root);
	@override late final _Translations$nextScene$display$ru display = _Translations$nextScene$display$ru._(_root);
	@override late final _Translations$nextScene$dialog$ru dialog = _Translations$nextScene$dialog$ru._(_root);
}

// Path: npcAction
class _Translations$npcAction$ru extends Translations$npcAction$en {
	_Translations$npcAction$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get personalities => [
		'Осторожность',
		'Любопытство',
		'Беспечность',
		'Собранность',
		'Сдержанность',
		'Общительность',
		'Придирчивость',
		'Сострадание',
		'Уверенность',
		'Чувствительность',
	];
	@override List<String> get needs => [
		'Пропитание',
		'Кров',
		'Восстановление',
		'Безопасность',
		'Стабильность',
		'Дружба',
		'Принятие',
		'Статус',
		'Признание',
		'Самореализация',
	];
	@override late final _Translations$npcAction$motives$ru motives = _Translations$npcAction$motives$ru._(_root);
	@override List<String> get actions => [
		'Неоднозначное действие',
		'Говорит',
		'Продолжает',
		'Действует: в интересах ПИ',
		'Самое логичное',
		'Что-то даёт',
		'Завершает встречу',
		'Действует: в своих интересах',
		'Что-то забирает',
		'Вступает в бой',
	];
	@override List<String> get combatActions => [
		'Защита',
		'Смена цели',
		'Захват',
		'Запугивание',
		'Преимущество',
		'Слаженность',
		'Приманка',
		'Разрушение',
		'Точность',
		'Мощь',
	];
	@override late final _Translations$npcAction$columns$ru columns = _Translations$npcAction$columns$ru._(_root);
	@override late final _Translations$npcAction$needSkews$ru needSkews = _Translations$npcAction$needSkews$ru._(_root);
	@override late final _Translations$npcAction$results$ru results = _Translations$npcAction$results$ru._(_root);
	@override late final _Translations$npcAction$display$ru display = _Translations$npcAction$display$ru._(_root);
	@override late final _Translations$npcAction$dialog$ru dialog = _Translations$npcAction$dialog$ru._(_root);
}

// Path: payThePrice
class _Translations$payThePrice$ru extends Translations$payThePrice$en {
	_Translations$payThePrice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get consequences => [
		'У действия непредвиденные последствия',
		'Положение ухудшается',
		'Задержка / невыгодное положение',
		'Приходится действовать против своих намерений',
		'Появилась новая опасность / новый враг',
		'Человек / община под угрозой',
		'Разлука с кем-то / потеря чего-то',
		'Ценное потеряно / уничтожено',
		'Внезапное осложнение',
		'Тот, кому вы доверяли, предаёт вас',
	];
	@override List<String> get majorTwists => [
		'Ваши действия на руку врагу',
		'Допущение неверно',
		'Раскрыта мрачная тайна',
		'У врага новые союзники',
		'У врага с вами общая цель',
		'Всё это был отвлекающий манёвр',
		'Раскрыт тайный союз',
		'Кто-то неожиданно возвращается',
		'Несвязанные события оказались связаны',
		'Вы опоздали',
	];
	@override late final _Translations$payThePrice$results$ru results = _Translations$payThePrice$results$ru._(_root);
	@override late final _Translations$payThePrice$display$ru display = _Translations$payThePrice$display$ru._(_root);
	@override late final _Translations$payThePrice$dialog$ru dialog = _Translations$payThePrice$dialog$ru._(_root);
}

// Path: plotPoint
class _Translations$plotPoint$ru extends Translations$plotPoint$en {
	_Translations$plotPoint$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$plotPoint$categories$ru categories = _Translations$plotPoint$categories$ru._(_root);
	@override late final _Translations$plotPoint$events$ru events = _Translations$plotPoint$events$ru._(_root);
	@override late final _Translations$plotPoint$results$ru results = _Translations$plotPoint$results$ru._(_root);
}

// Path: quest
class _Translations$quest$ru extends Translations$quest$en {
	_Translations$quest$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get objectives => [
		'Обрести',
		'Создать',
		'Доставить',
		'Уничтожить',
		'Добыть',
		'Проникнуть',
		'Расследовать',
		'Договориться',
		'Защитить',
		'Выжить',
	];
	@override List<String> get descriptions => [
		'в забвении',
		'в холоде',
		'в ярких красках',
		'со связями',
		'во тьме',
		'на нашей стороне',
		'в секрете',
		'под чарами',
		'вдали',
		'с ранами',
	];
	@override late final _Translations$quest$focuses$ru focuses = _Translations$quest$focuses$ru._(_root);
	@override List<String> get prepositions => [
		'Вокруг',
		'Позади',
		'Впереди',
		'Рядом',
		'Наверху',
		'На месте',
		'Из',
		'Внутри',
		'Снаружи',
		'Под',
	];
	@override late final _Translations$quest$locations$ru locations = _Translations$quest$locations$ru._(_root);
	@override String sentence({required Object objective, required Object focus, required Object description, required Object preposition, required Object location}) => '${objective}: ${focus} ${description}. ${preposition}: ${location}';
	@override String expanded({required Object entry, required Object value}) => '${entry} (${value})';
	@override late final _Translations$quest$results$ru results = _Translations$quest$results$ru._(_root);
	@override late final _Translations$quest$display$ru display = _Translations$quest$display$ru._(_root);
}

// Path: randomEvent
class _Translations$randomEvent$ru extends Translations$randomEvent$en {
	_Translations$randomEvent$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$randomEvent$focuses$ru focuses = _Translations$randomEvent$focuses$ru._(_root);
	@override late final _Translations$randomEvent$focusDescriptions$ru focusDescriptions = _Translations$randomEvent$focusDescriptions$ru._(_root);
	@override late final _Translations$randomEvent$focusPrompts$ru focusPrompts = _Translations$randomEvent$focusPrompts$ru._(_root);
	@override late final _Translations$randomEvent$focusGuidance$ru focusGuidance = _Translations$randomEvent$focusGuidance$ru._(_root);
	@override late final _Translations$randomEvent$actions$ru actions = _Translations$randomEvent$actions$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$ru actionHints = _Translations$randomEvent$actionHints$ru._(_root);
	@override List<String> get keyedEventExamples => [
		'Нападение зомби',
		'Появляется главный злодей',
		'Землетрясение!',
		'Ритуал завершён',
	];
	@override String get modifierIdeaGuidance => 'Используйте результат, чтобы изменить текущую сцену или решить, что будет дальше. Толкуйте пару свободно, исходя из ситуации.';
	@override late final _Translations$randomEvent$tables$ru tables = _Translations$randomEvent$tables$ru._(_root);
	@override List<String> get modifiers => [
		'Перемена',
		'Продолжение',
		'Спад',
		'Избыток',
		'Рост',
		'Обыденность',
		'Загадка',
		'Начало',
		'Остановка',
		'Странность',
	];
	@override List<String> get ideas => [
		'Внимание',
		'Общение',
		'Опасность',
		'Стихия',
		'Еда',
		'Дом',
		'Ресурс',
		'Слух',
		'Секрет',
		'Клятва',
	];
	@override List<String> get events => [
		'Засада',
		'Аномалия',
		'Благословение',
		'Караван',
		'Проклятие',
		'Открытие',
		'Побег',
		'Путешествие',
		'Пророчество',
		'Ритуал',
	];
	@override List<String> get people => [
		'Преступник',
		'Артист',
		'Знаток',
		'Маг',
		'Наёмник',
		'Дворянин',
		'Жрец',
		'Следопыт',
		'Солдат',
		'Перевозчик',
	];
	@override List<String> get objects => [
		'Стрела',
		'Свеча',
		'Котёл',
		'Цепь',
		'Коготь',
		'Крюк',
		'Песочные часы',
		'Перо',
		'Роза',
		'Череп',
	];
	@override late final _Translations$randomEvent$categoryDescriptions$ru categoryDescriptions = _Translations$randomEvent$categoryDescriptions$ru._(_root);
	@override String phrase({required Object modifier, required Object idea}) => '${modifier}: ${idea}';
	@override late final _Translations$randomEvent$results$ru results = _Translations$randomEvent$results$ru._(_root);
	@override late final _Translations$randomEvent$display$ru display = _Translations$randomEvent$display$ru._(_root);
	@override late final _Translations$randomEvent$dialog$ru dialog = _Translations$randomEvent$dialog$ru._(_root);
}

// Path: results
class _Translations$results$ru extends Translations$results$en {
	_Translations$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$results$dice$ru dice = _Translations$results$dice$ru._(_root);
	@override String rollTag({required Object label, required Object roll}) => '${label}: ${roll}';
}

// Path: scale
class _Translations$scale$ru extends Translations$scale$en {
	_Translations$scale$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$scale$results$ru results = _Translations$scale$results$ru._(_root);
	@override late final _Translations$scale$guidance$ru guidance = _Translations$scale$guidance$ru._(_root);
	@override late final _Translations$scale$examples$ru examples = _Translations$scale$examples$ru._(_root);
	@override late final _Translations$scale$display$ru display = _Translations$scale$display$ru._(_root);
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

// Path: settlement
class _Translations$settlement$ru extends Translations$settlement$en {
	_Translations$settlement$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get namePrefixes => [
		'Хладо',
		'Высоко',
		'Долго',
		'Глухо',
		'Врано',
		'Щито',
		'Буре',
		'Мече',
		'Терно',
		'Волко',
	];
	@override List<String> get nameSuffixes => [
		'курган',
		'ручей',
		'пад',
		'гавань',
		'горье',
		'речье',
		'скал',
		'двор',
		'камень',
		'лесье',
	];
	@override String name({required Object prefix, required Object suffix}) => '${prefix}${suffix}';
	@override late final _Translations$settlement$establishments$ru establishments = _Translations$settlement$establishments$ru._(_root);
	@override late final _Translations$settlement$establishmentDescriptions$ru establishmentDescriptions = _Translations$settlement$establishmentDescriptions$ru._(_root);
	@override late final _Translations$settlement$artisans$ru artisans = _Translations$settlement$artisans$ru._(_root);
	@override late final _Translations$settlement$artisanDescriptions$ru artisanDescriptions = _Translations$settlement$artisanDescriptions$ru._(_root);
	@override late final _Translations$settlement$news$ru news = _Translations$settlement$news$ru._(_root);
	@override late final _Translations$settlement$newsDescriptions$ru newsDescriptions = _Translations$settlement$newsDescriptions$ru._(_root);
	@override String artisanEstablishment({required Object artisan, required Object establishment}) => '${artisan} (${establishment})';
	@override String establishmentName({required Object color, required Object object}) => '«${color} и ${object}»';
	@override late final _Translations$settlement$settlementTypes$ru settlementTypes = _Translations$settlement$settlementTypes$ru._(_root);
	@override late final _Translations$settlement$detailKinds$ru detailKinds = _Translations$settlement$detailKinds$ru._(_root);
	@override late final _Translations$settlement$countSkews$ru countSkews = _Translations$settlement$countSkews$ru._(_root);
	@override late final _Translations$settlement$results$ru results = _Translations$settlement$results$ru._(_root);
	@override late final _Translations$settlement$display$ru display = _Translations$settlement$display$ru._(_root);
	@override late final _Translations$settlement$dialog$ru dialog = _Translations$settlement$dialog$ru._(_root);
}

// Path: treasure
class _Translations$treasure$ru extends Translations$treasure$en {
	_Translations$treasure$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$treasure$categories$ru categories = _Translations$treasure$categories$ru._(_root);
	@override late final _Translations$treasure$columns$ru columns = _Translations$treasure$columns$ru._(_root);
	@override late final _Translations$treasure$tables$ru tables = _Translations$treasure$tables$ru._(_root);
	@override late final _Translations$treasure$descriptions$ru descriptions = _Translations$treasure$descriptions$ru._(_root);
	@override late final _Translations$treasure$results$ru results = _Translations$treasure$results$ru._(_root);
	@override late final _Translations$treasure$display$ru display = _Translations$treasure$display$ru._(_root);
	@override late final _Translations$treasure$dialog$ru dialog = _Translations$treasure$dialog$ru._(_root);
}

// Path: wilderness
class _Translations$wilderness$ru extends Translations$wilderness$en {
	_Translations$wilderness$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get environments => [
		'Арктика',
		'Горы',
		'Пещеры',
		'Холмы',
		'Степь',
		'Лес',
		'Болото',
		'Водоём',
		'Побережье',
		'Пустыня',
	];
	@override List<String> get types => [
		'под снегом',
		'среди скал',
		'без края',
		'на ветру',
		'в зарослях',
		'в тропиках',
		'во мраке',
		'диковинного вида',
		'в песках',
		'в засуху',
	];
	@override late final _Translations$wilderness$encounters$ru encounters = _Translations$wilderness$encounters$ru._(_root);
	@override TextSpan settlementCampRich({required InlineSpanBuilder italic}) => TextSpan(children: [
		italic('Поселение'),
		const TextSpan(text: '/Лагерь'),
	]);
	@override List<String> get weather => [
		'Метель',
		'Снегопад',
		'Лютый мороз',
		'Гроза',
		'Ливень',
		'Морось',
		'Тяжёлые тучи',
		'Сильный ветер',
		'Ясное небо',
		'Палящий зной',
	];
	@override List<String> get naturalHazards => [
		'Следы зверя',
		'Пыльная буря',
		'Наводнение',
		'Туман',
		'Камнепад',
		'Зыбкая почва',
		'Расщелина',
		'Обрыв',
		'Переправа через реку',
		'Густые заросли',
	];
	@override List<String> get features => [
		'Кости',
		'Груда камней',
		'Пропасть',
		'Каменный круг',
		'Родник',
		'Могила',
		'Монумент',
		'Башня',
		'Дерево',
		'Колодец',
	];
	@override String area({required Object environment, required Object type}) => '${environment} ${type}';
	@override late final _Translations$wilderness$results$ru results = _Translations$wilderness$results$ru._(_root);
	@override late final _Translations$wilderness$followUp$ru followUp = _Translations$wilderness$followUp$ru._(_root);
	@override late final _Translations$wilderness$display$ru display = _Translations$wilderness$display$ru._(_root);
	@override late final _Translations$wilderness$dialog$ru dialog = _Translations$wilderness$dialog$ru._(_root);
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

// Path: challenge.types
class _Translations$challenge$types$ru extends Translations$challenge$types$en {
	_Translations$challenge$types$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get physical => 'Физическое';
	@override String get mental => 'Умственное';
}

// Path: challenge.dcMethods
class _Translations$challenge$dcMethods$ru extends Translations$challenge$dcMethods$en {
	_Translations$challenge$dcMethods$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get random => 'Случайная';
	@override String get easy => 'Лёгкая';
	@override String get hard => 'Трудная';
	@override String get balanced => 'Средняя';
}

// Path: challenge.chances
class _Translations$challenge$chances$ru extends Translations$challenge$chances$en {
	_Translations$challenge$chances$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get veryUnlikely => 'Почти невероятно';
	@override String get unlikely => 'Маловероятно';
	@override String get possible => 'Возможно';
	@override String get evenOdds => '50 на 50';
	@override String get likely => 'Вероятно';
	@override String get veryLikely => 'Очень вероятно';
	@override String get almostCertain => 'Почти наверняка';
}

// Path: challenge.results
class _Translations$challenge$results$ru extends Translations$challenge$results$en {
	_Translations$challenge$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get fullTitle => 'Испытание';
	@override String get dcTitle => 'DC';
	@override String get quickDcTitle => 'Быстрая DC';
	@override String get physicalTitle => 'Физическое испытание';
	@override String get mentalTitle => 'Умственное испытание';
	@override String get percentTitle => 'Шанс в %';
	@override String dc({required Object dc}) => 'DC ${dc}';
	@override String dcMethod({required Object method, required Object dice}) => '${method} (${dice})';
	@override String dcWithMethod({required Object dc, required Object method}) => 'DC ${dc} (${method})';
	@override String skill({required Object skill, required Object dc}) => '${skill} (DC ${dc})';
	@override String full({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} (DC ${physicalDc}) ИЛИ ${mental} (DC ${mentalDc})';
	@override String percentRange({required Object min, required Object max}) => '${min}–${max}%';
}

// Path: challenge.display
class _Translations$challenge$display$ru extends Translations$challenge$display$en {
	_Translations$challenge$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String roll({required Object roll}) => 'Бросок: ${roll}';
	@override String method({required Object method}) => '(${method})';
}

// Path: challenge.dialog
class _Translations$challenge$dialog$ru extends Translations$challenge$dialog$en {
	_Translations$challenge$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Испытание';
	@override String get procedureTitle => 'Как проводить испытание';
	@override String get procedure => '1. Бросьте физическое и умственное испытание с DC\n2. Придумайте ситуацию, где уместны оба\n3. Выберите ОДИН путь — достаточно пройти один!\n4. Провал — Плата за провал (может закрыть другой путь)';
	@override String get fullChallenge => 'Полное испытание';
	@override String get fullChallengeHint => '1 физическое + 1 умственное, у каждого своя DC:';
	@override String get randomDcs => 'Случайные DC';
	@override String get randomDcsHint => '1d10 на каждую';
	@override String get easyDcs => 'Лёгкие DC';
	@override String get easyDcsHint => 'преимущество';
	@override String get hardDcs => 'Трудные DC';
	@override String get hardDcsHint => 'помеха';
	@override String get dcMethods => 'Способы DC';
	@override String get dcMethodsHint => '5 способов получить DC:';
	@override String get quickDc => 'Быстрая DC';
	@override String get randomDc => 'Случайная DC';
	@override String get balancedDc => 'Средняя DC';
	@override String get balancedDcHint => '1d100, колокол';
	@override String get easyDc => 'Лёгкая DC';
	@override String get hardDc => 'Трудная DC';
	@override String get middleDcs => 'средние DC';
	@override String get lowerDc => 'DC пониже';
	@override String get higherDc => 'DC повыше';
	@override String get individualSkills => 'Отдельные навыки';
	@override String skillsHint({required Object first, required Object second, required Object third}) => '${first}, ${second}, ${third}…';
	@override String get examples => 'Примеры';
	@override TextSpan example({required InlineSpan physical, required InlineSpan mental, required InlineSpan scenario}) => TextSpan(children: [
		physical,
		const TextSpan(text: ' или '),
		mental,
		const TextSpan(text: ' — '),
		scenario,
	]);
	@override late final _Translations$challenge$dialog$scenarios$ru scenarios = _Translations$challenge$dialog$scenarios$ru._(_root);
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

// Path: conversation.favor
class _Translations$conversation$favor$ru extends Translations$conversation$favor$en {
	_Translations$conversation$favor$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get stronglyOpposed => 'Резко против';
	@override String get hesitant => 'Колеблется';
	@override String get neutralQuestioning => 'Нейтрально/вопрос';
	@override String get cautiousSupport => 'Осторожно за';
	@override String get stronglyInFavor => 'Горячо за';
}

// Path: conversation.results
class _Translations$conversation$results$ru extends Translations$conversation$results$en {
	_Translations$conversation$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get informationTitle => 'Сведения от НИП (2d100)';
	@override String get companionTitle => 'Ответ спутника (1d100)';
	@override String get companionTitleInFavor => 'Ответ спутника (1d100@+ за)';
	@override String get companionTitleOpposed => 'Ответ спутника (1d100@- против)';
	@override String get dialogTopicTitle => 'Тема разговора (1d100)';
}

// Path: conversation.display
class _Translations$conversation$display$ru extends Translations$conversation$display$en {
	_Translations$conversation$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get dialogTopic => 'ТЕМА';
}

// Path: conversation.dialog
class _Translations$conversation$dialog$ru extends Translations$conversation$dialog$en {
	_Translations$conversation$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Расширенный разговор с НИП';
	@override String get sections => 'Знание сюжета • Ответы спутника • Темы разговоров';
	@override String get intro => 'Замена мини-игре «Сетка диалога». НИП оживляют мир!';
	@override String get information => 'Сведения';
	@override String get informationHint => 'Бросьте 2d100 и узнайте, о чём говорит НИП. Это может быть ответ на расспросы или подслушанный разговор.';
	@override String get rollInformation => 'Бросить сведения';
	@override String get rollInformationHint => 'Тип + тема (2d100)';
	@override String get companionResponse => 'Ответ спутника';
	@override String get companionResponseHint => 'Ответы на «план». Чем больше число, тем сильнее спутник за, чем меньше — тем сильнее против.';
	@override String get attitudeBias => 'Настрой';
	@override String get skewNone => 'Нет';
	@override String get skewOpposed => '@- Против';
	@override String get skewInFavor => '@+ За';
	@override String get rollCompanionResponse => 'Бросить ответ спутника';
	@override String get rollCompanionResponseHint => '1d100';
	@override String get rollCompanionResponseHintOpposed => '1d100 @- против';
	@override String get rollCompanionResponseHintInFavor => '1d100 @+ за';
	@override String get dialogTopic => 'Тема разговора';
	@override String get dialogTopicHint => 'О чём говорят НИП? Тем больше, чем в стандартной таблице. Подходит и для новостей, писем, книг, надписей на стенах.';
	@override String get rollDialogTopic => 'Бросить тему разговора';
	@override String get rollDialogTopicHint => 'О чём говорят НИП (1d100)';
	@override String get favorLevels => 'Насколько спутник за';
	@override late final _Translations$conversation$dialog$favor$ru favor = _Translations$conversation$dialog$favor$ru._(_root);
	@override String get tip => 'Совет: для мини-игры с отслеживанием позиции откройте «Сетку диалога» (кнопка «Диалог»).';
}

// Path: details.types
class _Translations$details$types$ru extends Translations$details$types$en {
	_Translations$details$types$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get color => 'Цвет';
	@override String get property => 'Свойство';
	@override String get detail => 'Деталь';
	@override String get history => 'Прошлое';
}

// Path: details.colors.0
class _Translations$details$colors$0$ru extends Translations$details$colors$0$en with DetailColor {
	_Translations$details$colors$0$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Сумрак';
	@override String get full => 'Сумрачно-чёрный';
}

// Path: details.colors.1
class _Translations$details$colors$1$ru extends Translations$details$colors$1$en with DetailColor {
	_Translations$details$colors$1$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Кожа';
	@override String get full => 'Кожано-коричневый';
}

// Path: details.colors.2
class _Translations$details$colors$2$ru extends Translations$details$colors$2$en with DetailColor {
	_Translations$details$colors$2$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Солнце';
	@override String get full => 'Солнечно-жёлтый';
}

// Path: details.colors.3
class _Translations$details$colors$3$ru extends Translations$details$colors$3$en with DetailColor {
	_Translations$details$colors$3$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Лес';
	@override String get full => 'Лесной зелёный';
}

// Path: details.colors.4
class _Translations$details$colors$4$ru extends Translations$details$colors$4$en with DetailColor {
	_Translations$details$colors$4$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Кобальт';
	@override String get full => 'Кобальтово-синий';
}

// Path: details.colors.5
class _Translations$details$colors$5$ru extends Translations$details$colors$5$en with DetailColor {
	_Translations$details$colors$5$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Багрянец';
	@override String get full => 'Багрово-красный';
}

// Path: details.colors.6
class _Translations$details$colors$6$ru extends Translations$details$colors$6$en with DetailColor {
	_Translations$details$colors$6$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Пурпур';
	@override String get full => 'Царский пурпур';
}

// Path: details.colors.7
class _Translations$details$colors$7$ru extends Translations$details$colors$7$en with DetailColor {
	_Translations$details$colors$7$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Сталь';
	@override String get full => 'Стально-серебристый';
}

// Path: details.colors.8
class _Translations$details$colors$8$ru extends Translations$details$colors$8$en with DetailColor {
	_Translations$details$colors$8$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Мидас';
	@override String get full => 'Золото Мидаса';
}

// Path: details.colors.9
class _Translations$details$colors$9$ru extends Translations$details$colors$9$en with DetailColor {
	_Translations$details$colors$9$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => 'Святость';
	@override String get full => 'Священно-белый';
}

// Path: details.modifiers
class _Translations$details$modifiers$ru extends Translations$details$modifiers$en {
	_Translations$details$modifiers$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get negativeEmotion => 'Негативная эмоция';
	@override String get disfavorsPc => 'Во вред ПИ';
	@override String get disfavorsThread => 'Во вред линии';
	@override String get disfavorsNpc => 'Во вред НИП';
	@override String get history => 'Прошлое';
	@override String get property => 'Свойство';
	@override String get favorsNpc => 'На пользу НИП';
	@override String get favorsThread => 'На пользу линии';
	@override String get favorsPc => 'На пользу ПИ';
	@override String get positiveEmotion => 'Позитивная эмоция';
}

// Path: details.guidance
class _Translations$details$guidance$ru extends Translations$details$guidance$en {
	_Translations$details$guidance$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$details$guidance$texts$ru texts = _Translations$details$guidance$texts$ru._(_root);
	@override late final _Translations$details$guidance$followUpRolls$ru followUpRolls = _Translations$details$guidance$followUpRolls$ru._(_root);
	@override late final _Translations$details$guidance$skewNotes$ru skewNotes = _Translations$details$guidance$skewNotes$ru._(_root);
}

// Path: details.results
class _Translations$details$results$ru extends Translations$details$results$en {
	_Translations$details$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get propertiesTitle => 'Свойства';
	@override String property({required Object property, required Object intensity}) => '${property} (${intensity})';
	@override String properties({required Object first, required Object second}) => '${first} + ${second}';
	@override String withEmoji({required Object emoji, required Object text}) => '${emoji} ${text}';
	@override String followUp({required Object detail, required Object followUp}) => '${detail} → ${followUp}';
}

// Path: details.dialog
class _Translations$details$dialog$ru extends Translations$details$dialog$en {
	_Translations$details$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Детали';
	@override String get subtitle => 'Первая страница';
	@override String get intro => 'Добавьте красок НИП, предметам и поселениям или истолкуйте ответ оракула.';
	@override String get colorTitle => 'Цвет';
	@override String get colorDescription => 'Цвет глаз и волос, отделка доспехов, знамёна, порода дракона…';
	@override String get rollColor => 'Бросить цвет';
	@override String get propertyTitle => 'Свойство';
	@override String get essential => 'ГЛАВНОЕ';
	@override String get propertyQuote => '«Если брать отсюда только одну таблицу — берите эту».';
	@override String get property => 'Свойство';
	@override String get propertyExamples => 'Возраст • Размер • Ценность • Стиль • Сила • Качество…';
	@override String get intensity => 'Интенсивность';
	@override String get intensityScale => 'Минимально → Слабо → Обыденно → Сильно → Максимально';
	@override String get twoProperties => 'Свойство ×2';
	@override String get recommended => 'Рекомендуем';
	@override String get oneProperty => '×1';
	@override String get single => 'Одно';
	@override String get detailTitle => 'Деталь';
	@override String get detailDescription => 'Оракул подкинул сюрприз? Привяжите смысл к линии, персонажу или эмоции.';
	@override String get rollDetail => 'Бросить деталь';
	@override String get rollDetailHint => 'Эмоция / На пользу / Во вред (ПИ, линия, НИП)';
	@override String get positive => 'Позитив';
	@override String get favorable => 'Благоприятно';
	@override String get negative => 'Негатив';
	@override String get unfavorable => 'Неблагоприятно';
	@override String get historyTitle => 'Прошлое';
	@override String get historyDescription => 'Свяжите элементы с прошлым: предысторией, прошлыми сценами, действиями или линиями.';
	@override String get rollHistory => 'Бросить прошлое';
	@override String get rollHistoryHint => 'Предыстория → Давняя линия → Текущее действие…';
	@override String get recent => 'Недавнее';
	@override String get present => 'Настоящее';
	@override String get distant => 'Давнее';
	@override String get past => 'Прошлое';
}

// Path: dialogGenerator.fragments
class _Translations$dialogGenerator$fragments$ru extends Translations$dialogGenerator$fragments$en {
	_Translations$dialogGenerator$fragments$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get fact => 'Факт';
	@override String get query => 'Вопрос';
	@override String get need => 'Нужда';
	@override String get want => 'Желание';
	@override String get action => 'Действие';
	@override String get denial => 'Отказ';
	@override String get support => 'Поддержка';
}

// Path: dialogGenerator.fragmentDescriptions
class _Translations$dialogGenerator$fragmentDescriptions$ru extends Translations$dialogGenerator$fragmentDescriptions$en {
	_Translations$dialogGenerator$fragmentDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get fact => 'НИП сообщает факт или наблюдение';
	@override String get query => 'НИП задаёт вопрос';
	@override String get need => 'НИП говорит, что ему нужно';
	@override String get want => 'НИП говорит, чего он хочет';
	@override String get action => 'НИП описывает или предлагает действие';
	@override String get denial => 'НИП отрицает, отказывает или спорит';
	@override String get support => 'НИП поддерживает или соглашается';
}

// Path: dialogGenerator.tones
class _Translations$dialogGenerator$tones$ru extends Translations$dialogGenerator$tones$en {
	_Translations$dialogGenerator$tones$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get neutral => 'Нейтральный';
	@override String get defensive => 'Настороженный';
	@override String get aggressive => 'Агрессивный';
	@override String get helpful => 'Дружелюбный';
}

// Path: dialogGenerator.subjects
class _Translations$dialogGenerator$subjects$ru extends Translations$dialogGenerator$subjects$en {
	_Translations$dialogGenerator$subjects$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get them => 'Они';
	@override String get me => 'Я';
	@override String get you => 'Вы';
	@override String get us => 'Мы';
}

// Path: dialogGenerator.tenses
class _Translations$dialogGenerator$tenses$ru extends Translations$dialogGenerator$tenses$en {
	_Translations$dialogGenerator$tenses$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get past => 'Прошлое';
	@override String get present => 'Настоящее';
}

// Path: dialogGenerator.results
class _Translations$dialogGenerator$results$ru extends Translations$dialogGenerator$results$en {
	_Translations$dialogGenerator$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Диалог';
	@override String move({required Object fragment, required Object tense, required Object tone, required Object subject}) => '→ ${fragment} (${tense}) [тон: ${tone}, о ком: ${subject}]';
	@override String doubles({required Object tone, required Object subject}) => '[тон: ${tone}, о ком: ${subject}] ДУБЛЬ — разговор окончен';
	@override String movement({required Object from, required Object arrow, required Object to}) => '${from} ${arrow} ${to}';
	@override String get movementEnds => 'Разговор окончен (дубль)';
}

// Path: dialogGenerator.display
class _Translations$dialogGenerator$display$ru extends Translations$dialogGenerator$display$en {
	_Translations$dialogGenerator$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get doubles => 'ДУБЛЬ!';
	@override String get conversationEnds => 'Разговор окончен';
	@override String get conversationEndsHint => 'НИП хочет закончить. Возможно, ему больше нечего сказать, он уходит или отступает.';
	@override String get aboutPast => '📜 О прошлом';
	@override String get aboutPresent => '📍 О настоящем';
	@override String get tone => 'Тон';
	@override String get subject => 'О ком';
}

// Path: dialogGenerator.dialog
class _Translations$dialogGenerator$dialog$ru extends Translations$dialogGenerator$dialog$en {
	_Translations$dialogGenerator$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сетка диалога НИП';
	@override String get intro => 'Мини-игра, которая подсказывает, что говорит НИП.';
	@override String get rules => '• Нажмите любую клетку, чтобы выбрать начало\n• Бросьте 2d10: 1-й — направление и тон, 2-й — о ком речь\n• Дубль — разговор окончен\n• С края сетки переходите на противоположный';
	@override TextSpan gridLegend({required InlineSpanBuilder past, required InlineSpanBuilder present}) => TextSpan(children: [
		const TextSpan(text: 'Верхние 2 ряда — '),
		past('прошлое'),
		const TextSpan(text: ' / нижние 3 — '),
		present('настоящее'),
	]);
	@override String get conversationActive => 'Разговор идёт';
	@override String get conversationEnded => 'Разговор окончен';
	@override String get current => 'Сейчас: ';
	@override String get roll => 'Бросить 2d10';
	@override String get rollNew => 'Бросить (заново)';
	@override String get reset => 'Вернуться к «Факту» (центр)';
	@override String get firstDie => '1-й кубик (направление + тон):';
	@override String get secondDie => '2-й кубик (о ком):';
	@override String subjectLegend({required Object them, required Object me, required Object you, required Object us}) => '1–2: ${them}  •  3–5: ${me}  •  6–8: ${you}  •  9–0: ${us}';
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

// Path: dungeon.areaTypes
class _Translations$dungeon$areaTypes$ru extends Translations$dungeon$areaTypes$en {
	_Translations$dungeon$areaTypes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get passage => 'Проход';
	@override String get smallChamber3Doors => 'Малая комната: 3 двери';
	@override String get largeChamber3Doors => 'Большая комната: 3 двери';
	@override String get smallChamber2Doors => 'Малая комната: 2 двери';
	@override String get smallChamber1Door => 'Малая комната: 1 дверь';
	@override String get lockedDoor => 'Запертая дверь';
	@override String get knownExpected => 'Известное / ожидаемое';
	@override String get exitStairs => 'Выход / лестница';
	@override String get connection => 'Связь с прежней зоной';
}

// Path: dungeon.names
class _Translations$dungeon$names$ru extends Translations$dungeon$names$en {
	_Translations$dungeon$names$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get types => [
		'Катакомбы',
		'Пещера',
		'Склеп',
		'Крепость',
		'Убежище',
		'Логово',
		'Копи',
		'Руины',
		'Святилище',
		'Храм',
	];
	@override List<String> get descriptions => [
		'окровавленной',
		'хаотичной',
		'бесконечной',
		'павшей',
		'запретной',
		'забытой',
		'разбитой',
		'сокрытой',
		'безмолвной',
		'неведомой',
	];
	@override List<String> get subjects => [
		'стали',
		'порчи',
		'тьмы',
		'ярости',
		'лжи',
		'одержимости',
		'мглы',
		'ворожбы',
		'руны',
		'жути',
	];
	@override String full({required Object type, required Object description, required Object subject}) => '${type} ${description} ${subject}';
}

// Path: dungeon.encounters
class _Translations$dungeon$encounters$ru extends Translations$dungeon$encounters$en {
	_Translations$dungeon$encounters$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get monster => 'Монстр';
	@override String get naturalHazard => 'Природная опасность';
	@override String get challenge => 'Испытание';
	@override String get immersion => 'Погружение';
	@override String get safety => 'Безопасность';
	@override String get known => 'Известное';
	@override String get trap => 'Ловушка';
	@override String get feature => 'Ориентир';
	@override String get key => 'Ключ';
	@override String get treasure => 'Сокровище';
}

// Path: dungeon.monster
class _Translations$dungeon$monster$ru extends Translations$dungeon$monster$en {
	_Translations$dungeon$monster$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get descriptors => [
		'Ловкое',
		'Звериное',
		'Одетое',
		'Составное',
		'Истлевшее',
		'Стихийное',
		'Покрытое письменами',
		'Грозное',
		'Парящее',
		'Кошмарное',
	];
	@override List<String> get abilities => [
		'лазание',
		'чутьё',
		'иссушение',
		'опутывание',
		'иллюзии',
		'неуязвимость',
		'магия',
		'паралич',
		'пронзание',
		'дальний бой',
	];
	@override String full({required Object descriptor, required Object ability}) => '${descriptor} существо — ${ability}';
}

// Path: dungeon.trap
class _Translations$dungeon$trap$ru extends Translations$dungeon$trap$en {
	_Translations$dungeon$trap$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get actions => [
		'Засада',
		'Обвал',
		'Отвлечение',
		'Подделка',
		'Приманка',
		'Завеса',
		'Призыв',
		'Сюрприз',
		'Окружение',
		'Растяжка',
	];
	@override List<String> get subjects => [
		'тревога',
		'преграда',
		'тлен',
		'обитатель',
		'падение',
		'огонь',
		'свет',
		'путь',
		'яд',
		'снаряд',
	];
	@override String full({required Object action, required Object subject}) => '${action} — ${subject}';
}

// Path: dungeon.detailKinds
class _Translations$dungeon$detailKinds$ru extends Translations$dungeon$detailKinds$en {
	_Translations$dungeon$detailKinds$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get passage => 'Проход';
	@override String get condition => 'Состояние';
	@override String get encounter => 'Встреча';
	@override String get feature => 'Ориентир';
	@override String get naturalHazard => 'Природная опасность';
}

// Path: dungeon.phases
class _Translations$dungeon$phases$ru extends Translations$dungeon$phases$en {
	_Translations$dungeon$phases$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get entering => 'Вход';
	@override String get exploring => 'Исследование';
}

// Path: dungeon.trapOutcomes
class _Translations$dungeon$trapOutcomes$ru extends Translations$dungeon$trapOutcomes$en {
	_Translations$dungeon$trapOutcomes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get avoid => 'ОБХОД';
	@override String get locate => 'НАХОДКА';
	@override String get trigger => 'СРАБАТЫВАНИЕ';
}

// Path: dungeon.trapOutcomeDescriptions
class _Translations$dungeon$trapOutcomeDescriptions$ru extends Translations$dungeon$trapOutcomeDescriptions$en {
	_Translations$dungeon$trapOutcomeDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get avoid => 'Вы находите ловушку и полностью её обходите. Без последствий.';
	@override String get locate => 'Вы находите ловушку, но её нужно обезвредить или обойти.';
	@override String get trigger => 'Вы задеваете ловушку и получаете последствия.';
}

// Path: dungeon.results
class _Translations$dungeon$results$ru extends Translations$dungeon$results$en {
	_Translations$dungeon$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get nameTitle => 'Название подземелья';
	@override String phaseWithDice({required Object phase, required Object dice}) => '${phase} (${dice})';
	@override String areaTitle({required Object phase}) => 'Зона подземелья (${phase})';
	@override String get fullAreaTitle => 'Зона подземелья';
	@override String detailTitle({required Object kind}) => 'Подземелье: ${kind}';
	@override String detailWithDice({required Object kind, required Object dice}) => '${kind} (${dice})';
	@override String get monsterTitle => 'Монстр подземелья';
	@override String get trapTitle => 'Ловушка подземелья';
	@override String get encounterTitle => 'Встреча в подземелье';
	@override String get trapProcedureTitle => 'Проверка ловушки';
	@override late final _Translations$dungeon$results$twoPassTitle$ru twoPassTitle = _Translations$dungeon$results$twoPassTitle$ru._(_root);
	@override String withPassage({required Object area, required Object passage}) => '${area}: ${passage}';
	@override String doublesSwitch({required Object text}) => '${text} (ДУБЛЬ! Переходите к исследованию)';
	@override String doubles({required Object text}) => '${text} (ДУБЛЬ!)';
	@override String withCondition({required Object area, required Object condition}) => '${area} (${condition})';
	@override String via({required Object text, required Object passage}) => '${text}, проход: ${passage}';
	@override String secondDoubles({required Object text, required Object deadEnd}) => '${text} [2-й ДУБЛЬ — все неоткрытые пути → ${deadEnd}]';
	@override String firstDoubles({required Object text}) => '${text} [ДУБЛЬ — для остальных зон бросайте с @-]';
	@override String withDetail({required Object encounter, required Object detail}) => '${encounter}: ${detail}';
	@override String perceptionDc({required Object dc}) => 'Внимательность, DC ${dc}';
	@override String perceptionDcEasy({required Object dc}) => 'Внимательность, DC ${dc} (легко)';
	@override String perceptionDcHard({required Object dc}) => 'Внимательность, DC ${dc} (трудно)';
	@override String searching({required Object pass, required Object fail}) => 'Поиск (10 мин, @+): успех = ${pass}, провал = ${fail}';
	@override String passive({required Object pass, required Object fail}) => 'Пассивная внимательность: успех = ${pass}, провал = ${fail}';
}

// Path: dungeon.display
class _Translations$dungeon$display$ru extends Translations$dungeon$display$en {
	_Translations$dungeon$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String encounter({required Object type}) => 'Встреча: ${type}';
	@override String monster({required Object monster}) => 'Монстр: ${monster}';
	@override String trap({required Object trap}) => 'Ловушка: ${trap}';
	@override String get doubles => '🎲 ДУБЛЬ!';
	@override String passage({required Object passage}) => 'Проход: ${passage}';
	@override String condition({required Object condition}) => 'Состояние: ${condition}';
	@override String get secretTreasure => '⚡ Тайник или сокровище!';
	@override String dc({required Object dc}) => 'DC ${dc}';
}

// Path: dungeon.dialog
class _Translations$dungeon$dialog$ru extends Translations$dungeon$dialog$en {
	_Translations$dungeon$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подземелье';
	@override String get resetTooltip => 'Сбросить карту подземелья';
	@override late final _Translations$dungeon$dialog$status$ru status = _Translations$dungeon$dialog$status$ru._(_root);
	@override String get firstDoubles => '1-й';
	@override String get secondDoubles => '2-й';
	@override String get nameSection => 'Название подземелья';
	@override String get generateName => 'Создать название (3d10)';
	@override String get generateNameHint => '[Тип] [описание] [суть]';
	@override String get mapSection => 'Создание карты';
	@override String get onePass => 'В один проход';
	@override String get twoPass => 'В два прохода';
	@override String get twoPassInfo => 'В два прохода: сначала создайте карту, потом исследуйте\n• Начните с 1d10@+ → 1-й дубль → 1d10@-\n• 2-й дубль → СТОП (оставшиеся пути — тупики)\n• Встречи бросайте во время исследования';
	@override String get onePassInfo => 'В один проход: исследуйте по мере создания\n• Начните с 1d10@- → дубль → переходите на 1d10@+\n• Бросайте встречу, входя в каждую комнату\n• Как в «Скайриме»: долгий путь внутрь, короткий наружу';
	@override String get nextArea => 'Следующая зона';
	@override String layoutOnly({required Object dice}) => 'Только планировка (${dice})';
	@override String get areaAndPassage => 'Зона + проход, если нужен';
	@override String secondDoublesStop({required Object deadEnd}) => '🎲 2-й ДУБЛЬ! КАРТА ГОТОВА\nВсе оставшиеся пути → ${deadEnd}';
	@override String get firstDoublesSwitch => '🎲 1-й ДУБЛЬ! Для остальных зон — @-';
	@override String get doublesExploring => '🎲 ДУБЛЬ! Переход к исследованию (@+)';
	@override String get fullArea => 'Полная зона + состояние';
	@override String get fullAreaTwoPassHint => 'Зона + состояние (без встреч)';
	@override String get fullAreaHint => 'Зона + состояние + проход';
	@override String get passage => 'Проход';
	@override String passageHint({required Object dice}) => 'Отдельный бросок прохода (${dice})';
	@override String get condition => 'Состояние';
	@override String conditionHint({required Object dice}) => 'Состояние комнаты (${dice})';
	@override String get passageSettings => 'Настройки прохода и состояния';
	@override String get passageSettingsHint => 'd6 = линейное / пустое  •  d10 = ветвистое / обжитое\n@- = меньше / хуже  •  @+ = больше / лучше';
	@override String get encounterSection => 'Встреча в подземелье';
	@override String get encounterHeading => '10 мин: 1d6 (ПО: d6); ловушка: поиск 10 мин @+ О/Н, пассивно Н/С';
	@override String get encounterSettingsHint => 'd6 = задержка 10+ мин в опасной зоне\nd10 = первый вход в зону\n@+ = встречи лучше, @- = хуже';
	@override String get linger => 'd6 Задержка';
	@override String get entry => 'd10 Вход';
	@override String get encounterType => 'Тип встречи';
	@override String encounterTypeHint({required Object dice}) => 'Что вы находите? (${dice})';
	@override String get fullEncounter => 'Полная встреча';
	@override String get fullEncounterHint => 'Тип + монстр / ловушка / ориентир, если есть';
	@override String get detailsSection => 'Подробности встречи';
	@override String get monster => 'Монстр (2d10)';
	@override String get monsterHint => 'Описание + способность';
	@override String get trap => 'Ловушка (2d10)';
	@override String get trapHint => 'Действие + элемент';
	@override String get trapSearching => 'Проверка ловушки (поиск)';
	@override String get trapSearchingHint => 'Ловушка + DC (10 мин, @+): успех = обход, провал = находка';
	@override String get trapPassive => 'Проверка ловушки (пассивно)';
	@override String get trapPassiveHint => 'Ловушка + DC (пассивно): успех = находка, провал = срабатывание';
	@override String get feature => 'Ориентир (1d10)';
	@override String get featureHint => 'Библиотека, Фреска, Грибы, Темница…';
	@override String get trapProcedure => 'Проверка ловушки';
	@override String get trapProcedureSteps => '1. ДО встречи: решите, обыскивать ли зону (10 мин)\n2. Если обыскиваете: активная Внимательность @+ против DC\n   • Успех = ОБХОД (полностью обойти)\n   • Провал = НАХОДКА (нужно обезвредить или обойти)\n3. Если НЕ обыскиваете: пассивная Внимательность против DC\n   • Успех = НАХОДКА (нужно обезвредить или обойти)\n   • Провал = СРАБАТЫВАНИЕ (получите последствия)\n\nЗадержались в небезопасной комнате дольше 10 мин —\nбросьте ещё одну встречу (d6). «Бесплатно» лишь одно действие в комнате.';
	@override String get encounterReference => 'Справка по встречам';
	@override String get encounterReferenceTable => '1: Монстр       6: Известное\n2: Прир. опасн. 7: Ловушка\n3: Испытание    8: Ориентир\n4: Погружение   9: Ключ\n5: Безопасность 0: Сокровище';
}

// Path: expectationCheck.outcomes
class _Translations$expectationCheck$outcomes$ru extends Translations$expectationCheck$outcomes$en {
	_Translations$expectationCheck$outcomes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$expectationCheck$outcomes$labels$ru labels = _Translations$expectationCheck$outcomes$labels$ru._(_root);
	@override late final _Translations$expectationCheck$outcomes$descriptions$ru descriptions = _Translations$expectationCheck$outcomes$descriptions$ru._(_root);
	@override late final _Translations$expectationCheck$outcomes$npcBehavior$ru npcBehavior = _Translations$expectationCheck$outcomes$npcBehavior$ru._(_root);
	@override late final _Translations$expectationCheck$outcomes$guidance$ru guidance = _Translations$expectationCheck$outcomes$guidance$ru._(_root);
	@override List<String> get modifiedIdeaPrompts => [
		'Что новое это добавляет в ситуацию?',
		'Как это меняет то, чего вы ждали?',
	];
}

// Path: expectationCheck.results
class _Translations$expectationCheck$results$ru extends Translations$expectationCheck$results$en {
	_Translations$expectationCheck$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Проверка ожиданий';
	@override String withMeaning({required Object outcome, required Object meaning}) => '${outcome}: ${meaning}';
}

// Path: expectationCheck.display
class _Translations$expectationCheck$display$ru extends Translations$expectationCheck$display$en {
	_Translations$expectationCheck$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get twistedForYou => 'Ожидание повернулось в вашу пользу';
	@override String get twistedAgainstYou => 'Ожидание повернулось против вас';
	@override String get twistHeader => 'Исказите ожидание с помощью этого:';
	@override String get modifier => 'Модификатор';
	@override String get idea => 'Идея';
	@override String get askYourself => 'Спросите себя:';
}

// Path: expectationCheck.dialog
class _Translations$expectationCheck$dialog$ru extends Translations$expectationCheck$dialog$en {
	_Translations$expectationCheck$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Проверка ожиданий';
	@override String get intro => 'Вместо вопроса «Правда ли X?» вы считаете, что X правда, и проверяете, оправдается ли ожидание.';
	@override String get storyEvents => 'События сюжета';
	@override String get storyEventsExample => '«В таверне людно…»';
	@override String get npcBehavior => 'Поведение НИП';
	@override String get npcBehaviorExample => '«Стражник меня пропустит…»';
	@override String get outcomes => 'Исходы 2dF';
	@override late final _Translations$expectationCheck$dialog$chips$ru chips = _Translations$expectationCheck$dialog$chips$ru._(_root);
	@override late final _Translations$expectationCheck$dialog$tooltips$ru tooltips = _Translations$expectationCheck$dialog$tooltips$ru._(_root);
	@override String get roll => 'Бросить 2dF';
	@override String get rollHint => 'Проверить ожидание';
	@override String get tip => 'Совет: перед броском продумайте самый вероятный И второй по вероятности исход!';
}

// Path: fateCheck.likelihoods
class _Translations$fateCheck$likelihoods$ru extends Translations$fateCheck$likelihoods$en {
	_Translations$fateCheck$likelihoods$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get unlikely => 'Маловероятно';
	@override String get evenOdds => '50 на 50';
	@override String get likely => 'Вероятно';
}

// Path: fateCheck.outcomes
class _Translations$fateCheck$outcomes$ru extends Translations$fateCheck$outcomes$en {
	_Translations$fateCheck$outcomes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$fateCheck$outcomes$labels$ru labels = _Translations$fateCheck$outcomes$labels$ru._(_root);
	@override late final _Translations$fateCheck$outcomes$descriptions$ru descriptions = _Translations$fateCheck$outcomes$descriptions$ru._(_root);
	@override late final _Translations$fateCheck$outcomes$guidance$ru guidance = _Translations$fateCheck$outcomes$guidance$ru._(_root);
	@override late final _Translations$fateCheck$outcomes$examples$ru examples = _Translations$fateCheck$outcomes$examples$ru._(_root);
}

// Path: fateCheck.triggers
class _Translations$fateCheck$triggers$ru extends Translations$fateCheck$triggers$en {
	_Translations$fateCheck$triggers$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$fateCheck$triggers$labels$ru labels = _Translations$fateCheck$triggers$labels$ru._(_root);
	@override late final _Translations$fateCheck$triggers$descriptions$ru descriptions = _Translations$fateCheck$triggers$descriptions$ru._(_root);
	@override String get invalidAssumptionGuidance => 'Что вы считали правдой, задавая вопрос? Это допущение неверно — узнайте почему.';
	@override List<String> get invalidAssumptionExamples => [
		'«В таверне людно?» → Таверна закрыта',
		'«Этот гриб ядовит?» → Это вовсе не гриб',
	];
}

// Path: fateCheck.results
class _Translations$fateCheck$results$ru extends Translations$fateCheck$results$en {
	_Translations$fateCheck$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String title({required Object likelihood}) => 'Проверка судьбы (${likelihood})';
	@override String join({required Object first, required Object second}) => '${first} + ${second}';
}

// Path: fateCheck.display
class _Translations$fateCheck$display$ru extends Translations$fateCheck$display$en {
	_Translations$fateCheck$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get helpsCharacter => 'Что поможет вашему персонажу?';
	@override String get hurtsCharacter => 'Что навредит вашему персонажу?';
	@override String get examples => 'Примеры:';
	@override String get wrongAssumption => 'Какое допущение оказалось неверным?';
	@override String why({required Object intensity, required Object value}) => 'Почему? Интенсивность: ${intensity} (${value})';
	@override String get scaleMin => 'Малая';
	@override String get scaleMax => 'Большая';
	@override String intensity({required Object intensity}) => 'Интенсивность: ${intensity}';
	@override String focus({required Object focus}) => 'Фокус: ${focus}';
	@override String event({required Object modifier, required Object idea}) => '${modifier}: ${idea}';
}

// Path: fateCheck.fateRoll
class _Translations$fateCheck$fateRoll$ru extends Translations$fateCheck$fateRoll$en {
	_Translations$fateCheck$fateRoll$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String positive({required Object total}) => 'Положительный (+${total})';
	@override String negative({required Object total}) => 'Отрицательный (${total})';
	@override String get neutral => 'Нейтральный (0)';
}

// Path: fateCheck.dialog
class _Translations$fateCheck$dialog$ru extends Translations$fateCheck$dialog$en {
	_Translations$fateCheck$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Проверка судьбы';
	@override String get intro => 'Задайте вопрос о мире, на который можно ответить «да» или «нет». Кубики ответят с интенсивностью и оттенками.';
	@override String get howLikely => 'Насколько это вероятно?';
	@override String get unlikelyHint => 'Если на любом кубике −, ответ ближе к «нет»';
	@override String get evenOddsHint => 'Обычная трактовка 50 на 50';
	@override String get likelyHint => 'Если на любом кубике +, ответ ближе к «да»';
	@override String get quickReference => 'Краткая справка';
	@override late final _Translations$fateCheck$dialog$reference$ru reference = _Translations$fateCheck$dialog$reference$ru._(_root);
	@override late final _Translations$fateCheck$dialog$tooltips$ru tooltips = _Translations$fateCheck$dialog$tooltips$ru._(_root);
	@override String get diceInfo => '2dF (основной + вспомогательный) + 1d6 на интенсивность';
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

// Path: icons.results
class _Translations$icons$results$ru extends Translations$icons$results$en {
	_Translations$icons$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Абстрактные иконки';
}

// Path: icons.display
class _Translations$icons$display$ru extends Translations$icons$display$en {
	_Translations$icons$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String grid({required Object row, required Object column}) => 'Сетка: (${row}, ${column})';
}

// Path: icons.dialog
class _Translations$icons$dialog$ru extends Translations$icons$dialog$en {
	_Translations$icons$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Абстрактные иконки';
	@override String get tagline => 'Визуальное вдохновение • Толкование символов';
	@override String get intro => 'Бросьте 1d10 + 1d6, чтобы выбрать иконку. Абстрактные картинки вдохновляют вместо слов. Идея навеяна Rory\'s Story Cubes.';
	@override String get iconGrid => 'Сетка иконок';
	@override String get gridSize => '10 × 6 = 60 иконок';
	@override String get rowDie => '1d10 → ряд';
	@override String get columnDie => '1d6 → столбец';
	@override String get uses => 'Применение';
	@override String get useMeaning => 'Замена словесным таблицам смысла';
	@override String get useInspiration => 'Визуальное вдохновение для сцен и встреч';
	@override String get useInterpret => 'Толкуйте символ в текущем контексте';
	@override String get useMultiple => 'Берите несколько иконок для сложных ситуаций';
	@override String get roll => 'Бросить 1d10 + 1d6';
	@override String get gridReference => 'Ряды: 1–9, 0  •  Столбцы: 1–6';
}

// Path: immersion.senses
class _Translations$immersion$senses$ru extends Translations$immersion$senses$en {
	_Translations$immersion$senses$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get see => 'видите';
	@override String get hear => 'слышите';
	@override String get smell => 'чуете';
	@override String get feel => 'ощущаете';
}

// Path: immersion.details
class _Translations$immersion$details$ru extends Translations$immersion$details$en {
	_Translations$immersion$details$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get see => [
		'что-то сломанное',
		'что-то яркое',
		'что-то брошенное',
		'что-то съедобное',
		'что-то жидкое',
		'что-то природное',
		'что-то странное',
		'что-то круглое',
		'что-то блестящее',
		'что-то с надписью',
	];
	@override List<String> get hear => [
		'капель',
		'треск огня',
		'шаги',
		'рычание',
		'смех',
		'музыку',
		'царапанье',
		'тишину',
		'разговор',
		'вой ветра',
	];
	@override List<String> get smell => [
		'спиртное',
		'кровь',
		'дым',
		'стряпню',
		'гниль',
		'пыль',
		'цветы',
		'кожу',
		'масло',
		'сырую землю',
	];
	@override List<String> get feel => [
		'что-то холодное',
		'что-то влажное',
		'что-то гибкое',
		'что-то пушистое',
		'что-то шершавое',
		'что-то острое',
		'что-то скользкое',
		'что-то гладкое',
		'что-то липкое',
		'что-то тёплое',
	];
}

// Path: immersion.results
class _Translations$immersion$results$ru extends Translations$immersion$results$en {
	_Translations$immersion$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get sensoryTitle => 'Ощущение';
	@override String get emotionalTitle => 'Эмоциональный фон';
	@override String get fullTitle => 'Полное погружение';
	@override String sensory({required Object sense, required Object detail, required Object where}) => 'Вы ${sense} ${detail} ${where}';
	@override String emotional({required Object emotion, required Object cause}) => '${emotion} охватывает вас, потому что ${cause}';
	@override String full({required Object sense, required Object detail, required Object where, required Object emotion, required Object cause}) => 'Вы ${sense} ${detail} ${where}, и вас охватывает ${emotion}, потому что ${cause}';
}

// Path: immersion.display
class _Translations$immersion$display$ru extends Translations$immersion$display$en {
	_Translations$immersion$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override TextSpan sensory({required InlineSpan sense, required InlineSpan detail, required InlineSpan where}) => TextSpan(children: [
		const TextSpan(text: 'Вы '),
		sense,
		const TextSpan(text: ' '),
		detail,
		const TextSpan(text: ' '),
		where,
	]);
	@override TextSpan causes({required InlineSpan emotion}) => TextSpan(children: [
		const TextSpan(text: 'Вас охватывает '),
		emotion,
	]);
	@override TextSpan because({required InlineSpan cause}) => TextSpan(children: [
		const TextSpan(text: 'потому что '),
		cause,
	]);
	@override String versus({required Object emotion}) => '(↔ ${emotion})';
	@override String get positive => 'Светлее';
	@override String get negative => 'Мрачнее';
	@override String get closer => 'Ближе';
	@override String get further => 'Дальше';
}

// Path: immersion.dialog
class _Translations$immersion$dialog$ru extends Translations$immersion$dialog$en {
	_Translations$immersion$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Погружение';
	@override String get subtitle => 'Станьте своим персонажем';
	@override String get intro => 'Смотрите его глазами, чувствуйте то же, что и он. Выручает, когда вы «застряли»: подсказывает детали окружения.';
	@override String get fullTitle => 'Полное погружение';
	@override String get complete => 'ПОЛНОЕ';
	@override String get fullQuote => '«Вы [ощущаете] [деталь] [где], и вас охватывает [эмоция], потому что [причина]»';
	@override String get fullHint => '5d10 + 1dF → полная картина ощущений';
	@override String get sensoryTitle => 'Ощущение';
	@override String get sense => 'Чувство';
	@override String get senseValues => 'Зрение (1–3), слух (4–6), обоняние (7–8), осязание (9–0)';
	@override String get detail => 'Деталь';
	@override String get detailValues => 'Зависит от чувства (сломанное, яркое, блестящее…)';
	@override String get where => 'Где';
	@override String get whereValues => 'Сверху, позади, вдалеке, рядом с вами…';
	@override String diceReference({required Object label}) => '${label} → ';
	@override String get sensoryHint => '3d10 → «Вы [ощущаете] [деталь] [где]»';
	@override String get closer => 'Ближе';
	@override String get nearYou => 'Рядом с вами';
	@override String get further => 'Дальше';
	@override String get farAway => 'Вдалеке';
	@override String get distantSenses => 'Только дальние чувства';
	@override String get distantSensesHint => 'd6 → только зрение или слух (разведка)';
	@override String get emotionalTitle => 'Эмоциональный фон';
	@override String get polarity => 'знак: (−/пусто) негативная, (+) позитивная';
	@override String get opposites => 'Эмоции идут парами противоположностей: отчаяние↔надежда, страх↔смелость, гнев↔спокойствие…';
	@override String get basicSix => 'Базовые 6: радость, грусть, страх, гнев, отвращение, удивление';
	@override String get emotionalHint => '2d10 + 1dF → «Вас охватывает [эмоция], потому что [причина]»';
	@override String get positive => 'Позитивная';
	@override String get hopeful => 'Светлее';
	@override String get negative => 'Негативная';
	@override String get darker => 'Мрачнее';
	@override String get basicEmotions => 'Только базовые эмоции';
	@override String get basicEmotionsHint => 'd6 → радость, грусть, страх, гнев, отвращение, удивление';
	@override String get example => '«Вы видите что-то брошенное позади, и вас охватывает радость, потому что вас об этом предупреждали»';
}

// Path: ironsworn.outcomes
class _Translations$ironsworn$outcomes$ru extends Translations$ironsworn$outcomes$en {
	_Translations$ironsworn$outcomes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get strongHit => 'Сильный успех';
	@override String get weakHit => 'Частичный успех';
	@override String get miss => 'Провал';
}

// Path: ironsworn.outcomeDescriptions
class _Translations$ironsworn$outcomeDescriptions$ru extends Translations$ironsworn$outcomeDescriptions$en {
	_Translations$ironsworn$outcomeDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get strongHit => 'Результат действия выше обоих кубов испытания. Успех!';
	@override String get weakHit => 'Результат действия выше одного куба испытания. Успех, но с ценой или осложнением.';
	@override String get miss => 'Результат действия не выше ни одного куба. Неудача или серьёзное осложнение.';
}

// Path: ironsworn.odds
class _Translations$ironsworn$odds$ru extends Translations$ironsworn$odds$en {
	_Translations$ironsworn$odds$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get almostCertain => 'Почти наверняка';
	@override String get likely => 'Вероятно';
	@override String get fiftyFifty => '50/50';
	@override String get unlikely => 'Маловероятно';
	@override String get smallChance => 'Слабый шанс';
}

// Path: ironsworn.oddsShort
class _Translations$ironsworn$oddsShort$ru extends Translations$ironsworn$oddsShort$en {
	_Translations$ironsworn$oddsShort$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get almostCertain => 'ПН';
	@override String get likely => 'В';
	@override String get fiftyFifty => '50/50';
	@override String get unlikely => 'МВ';
	@override String get smallChance => 'СШ';
}

// Path: ironsworn.results
class _Translations$ironsworn$results$ru extends Translations$ironsworn$results$en {
	_Translations$ironsworn$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get actionTitle => 'Бросок действия';
	@override String actionTitleWithBonus({required Object bonus}) => 'Бросок действия ${bonus}';
	@override String get progressTitle => 'Бросок прогресса';
	@override String get oracleTitle => 'Бросок оракула';
	@override String oracleTableTitle({required Object table}) => 'Оракул: ${table}';
	@override String yesNoTitle({required Object odds}) => 'Вопрос оракулу (${odds})';
	@override String get cursedTitle => 'Проклятый бросок оракула';
	@override String cursedTableTitle({required Object table}) => 'Проклятый оракул: ${table}';
	@override String get momentumBurnTitle => 'Бросок действия (сожжён импульс)';
	@override String withMatch({required Object outcome}) => '${outcome} с дублем!';
	@override String oracleMatch({required Object roll}) => '${roll} (дубль — поворот!)';
	@override late final _Translations$ironsworn$results$answers$ru answers = _Translations$ironsworn$results$answers$ru._(_root);
	@override String cursedMatch({required Object roll}) => '${roll} + дубль';
	@override String cursedTriggered({required Object roll}) => '${roll} + ПРОКЛЯТИЕ!';
	@override String cursedMatchTriggered({required Object roll}) => '${roll} + дубль + ПРОКЛЯТИЕ!';
	@override String burnUpgraded({required Object original, required Object burned}) => '${original} → ${burned} (импульс сожжён!)';
	@override String burnKept({required Object outcome, required Object momentum}) => '${outcome} (импульс: ${momentum})';
}

// Path: ironsworn.display
class _Translations$ironsworn$display$ru extends Translations$ironsworn$display$en {
	_Translations$ironsworn$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get versus => 'против';
	@override String get progress => 'Прогресс';
	@override String get yes => 'ДА';
	@override String get no => 'НЕТ';
	@override String get extremeResult => 'Крайний исход!';
	@override String get cursedDie => 'Проклятый d10:';
	@override String get curseTriggered => 'ПРОКЛЯТИЕ СРАБОТАЛО!';
	@override String get curseHint => 'Возьмите карту из колоды проклятий или сверьтесь с таблицей проклятий';
	@override String get burned => 'Сожжён!';
	@override String get match => 'Дубль!';
}

// Path: ironsworn.dialog
class _Translations$ironsworn$dialog$ru extends Translations$ironsworn$dialog$en {
	_Translations$ironsworn$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$ironsworn$dialog$rollKinds$ru rollKinds = _Translations$ironsworn$dialog$rollKinds$ru._(_root);
	@override late final _Translations$ironsworn$dialog$rollKindHints$ru rollKindHints = _Translations$ironsworn$dialog$rollKindHints$ru._(_root);
	@override String get stat => 'Атрибут';
	@override String get adds => 'Бонусы';
	@override String get actionInfo => 'Бросьте 1d6 + атрибут + бонусы против 2d10 (кубы испытания).\n• Сильный успех: выше обоих кубов\n• Частичный успех: выше одного куба\n• Провал: не выше ни одного\n• Дубль: на обоих кубах испытания одно и то же число';
	@override String get momentumBurn => 'Сжечь импульс';
	@override String get decreaseMomentum => 'Уменьшить импульс';
	@override String get increaseMomentum => 'Увеличить импульс';
	@override String get momentumHint => 'Сожгите импульс, чтобы заменить результат действия значением импульса.';
	@override String get progressScore => 'Очки прогресса';
	@override String get progressInfo => 'Сравните очки прогресса (0–10) с 2d10 (кубы испытания).\nДля ходов «Исполнить клятву», «Достичь вехи» и других.\n• Сильный успех: выше обоих кубов\n• Частичный успех: выше одного куба\n• Провал: не выше ни одного';
	@override late final _Translations$ironsworn$dialog$oracleDice$ru oracleDice = _Translations$ironsworn$dialog$oracleDice$ru._(_root);
	@override String get oracleInfo => 'Бросок по таблицам оракулов Ironsworn/Starforged.\n• d6: простые таблицы (1–6)\n• d20: оракулы персонажей и существ\n• d100: стандартные процентные оракулы';
	@override String get selectOdds => 'Выберите шансы';
	@override String yesOnThreshold({required Object threshold}) => '«Да» на ${threshold}+';
	@override String get yesNoInfo => 'Задайте оракулу вопрос, на который можно ответить «да» или «нет».\nБросьте d100 и сравните с порогом, который зависит от шансов.';
	@override String get sunderedIsles => 'Sundered Isles';
	@override String get cursedTagline => 'Проклятый куб делает броски оракула опаснее';
	@override String get cursedInfo => 'Бросьте d100 для оракула + проклятый d10.\n• 10 на проклятом кубе = срабатывает проклятие!\n• Возьмите карту из колоды проклятий или сверьтесь с таблицей проклятий.\nВ Sundered Isles так отражают сверхъестественную угрозу.';
	@override late final _Translations$ironsworn$dialog$preview$ru preview = _Translations$ironsworn$dialog$preview$ru._(_root);
}

// Path: location.directions
class _Translations$location$directions$ru extends Translations$location$directions$en {
	_Translations$location$directions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get north => 'Север';
	@override String get northEast => 'Северо-восток';
	@override String get east => 'Восток';
	@override String get southEast => 'Юго-восток';
	@override String get south => 'Юг';
	@override String get southWest => 'Юго-запад';
	@override String get west => 'Запад';
	@override String get northWest => 'Северо-запад';
	@override String get center => 'Центр';
}

// Path: location.distances
class _Translations$location$distances$ru extends Translations$location$distances$en {
	_Translations$location$distances$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get center => 'Центр';
	@override String get close => 'Близко';
	@override String get far => 'Далеко';
}

// Path: location.compassLetters
class _Translations$location$compassLetters$ru extends Translations$location$compassLetters$en {
	_Translations$location$compassLetters$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get north => 'С';
	@override String get east => 'В';
	@override String get south => 'Ю';
	@override String get west => 'З';
}

// Path: location.results
class _Translations$location$results$ru extends Translations$location$results$en {
	_Translations$location$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сетка локаций';
}

// Path: location.display
class _Translations$location$display$ru extends Translations$location$display$en {
	_Translations$location$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String grid({required Object row, required Object column}) => 'Сетка [${row},${column}]';
}

// Path: location.dialog
class _Translations$location$dialog$ru extends Translations$location$dialog$en {
	_Translations$location$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сетка локаций';
	@override String get intro => 'Сетка 5×5 в виде мишени. Бросьте 1d100 — получите и направление, и расстояние.';
	@override String get compassTitle => 'Метод компаса';
	@override String get compassDescription => 'Представьте, что ваш ПИ в центре. Бросок даёт:\n• Направление (С, Ю, В, З, СВ, СЗ, ЮВ, ЮЗ)\n• Расстояние (близко или далеко — по кольцу)';
	@override String get compassUseFor => 'Ближайший город, население гекса, дни пути, дороги';
	@override String get zoomTitle => 'Метод приближения';
	@override String get zoomDescription => 'Приближайтесь шаг за шагом:\n1. Сетка накрывает карту мира → бросок, чтобы приблизиться\n2. Сетка накрывает регион → ещё бросок\n3. Сетка накрывает поселение → бросок на здание\n4. Приближайтесь, пока не получите ответ';
	@override String get zoomUseFor => 'Удалённые события, места тайников с сокровищами';
	@override String get roll => 'Бросить 1d100';
}

// Path: meaning.results
class _Translations$meaning$results$ru extends Translations$meaning$results$en {
	_Translations$meaning$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Поиск смысла';
}

// Path: monster.difficulties
class _Translations$monster$difficulties$ru extends Translations$monster$difficulties$en {
	_Translations$monster$difficulties$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get easy => 'Лёгкая (1–4)';
	@override String get medium => 'Средняя (5–8)';
	@override String get hard => 'Трудная (9–0)';
	@override String get boss => 'Босс (дубль)';
}

// Path: monster.results
class _Translations$monster$results$ru extends Translations$monster$results$en {
	_Translations$monster$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get encounterTitle => 'Встреча с монстром';
	@override String get tracksTitle => 'Следы монстра';
	@override String tracks({required Object tracks, required Object modifier}) => '${tracks} (модификатор: ${modifier})';
	@override String deadly({required Object monster}) => '${monster} 💀';
	@override String doubles({required Object monster}) => '${monster} (дубль!)';
	@override String boss({required Object name}) => '1× ${name} (босс)';
	@override String count({required Object count, required Object name}) => '${count}× ${name}';
	@override String get listSeparator => ', ';
	@override String get noMonsters => 'Нет монстров';
	@override String summaryBoss({required Object name}) => '1× ${name} (босс)';
	@override String summaryCount({required Object count, required Object name}) => '${count}× ${name}';
	@override String get noMonstersAppeared => 'Монстры не появились';
}

// Path: monster.display
class _Translations$monster$display$ru extends Translations$monster$display$en {
	_Translations$monster$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get fullEncounter => 'ПОЛНАЯ ВСТРЕЧА';
	@override String get encounter => 'ВСТРЕЧА';
	@override String get tracks => 'СЛЕДЫ';
	@override String rowDice({required Object dice}) => 'Строка ${dice}: ';
	@override String difficultyDice({required Object dice}) => 'Сложн. ${dice}: ';
	@override String get forestBlights => 'ЛЕС→ЗАРАЗЫ';
	@override String get doubles => 'ДУБЛЬ!';
	@override String get deadly => 'СМЕРТЕЛЬНО';
	@override String get noMonsters => 'Монстры не появились (у всех выпал 0)';
	@override String modifier({required Object modifier}) => 'Модификатор: ${modifier}';
}

// Path: monster.dialog
class _Translations$monster$dialog$ru extends Translations$monster$dialog$en {
	_Translations$monster$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Встреча с монстром';
	@override String environment({required Object name, required Object formula}) => 'Местность: ${name} (${formula})';
	@override String fromWilderness({required Object area}) => 'Из диких земель: ${area}';
	@override String get selectEnvironment => 'Выберите местность';
	@override String environmentOption({required Object number, required Object name, required Object formula}) => '${number}. ${name} (${formula})';
	@override String get fullEncounter => 'Полная встреча (по местности)';
	@override String fullEncounterHint({required Object formula}) => 'Строка (${formula}) + сложность (2d10) + число (1d6-1@)';
	@override String get quickRolls => 'Быстрые броски';
	@override String get deadlyExplanation => 'Смертельно, если сумма CR > суммы уровней ÷ (2 при уровне выше 4, иначе 4) или CR любого монстра > уровня';
	@override String get rollEncounter => 'Бросить встречу';
	@override String get rollEncounterHint => '2d10 на строку и сложность\nдубль — босс';
	@override String get rollTracks => 'Бросить следы';
	@override String get rollTracksHint => '1d6-1@ с помехой';
	@override String get byDifficulty => 'По сложности';
	@override String get boss => 'Босс';
	@override String get easyHint => 'Монстры с низким CR';
	@override String get mediumHint => 'Обычный CR';
	@override String get hardHint => 'Монстры с высоким CR';
	@override String get bossHint => 'Легендарный монстр';
	@override String get specialRows => 'Особые строки';
	@override String get naturePlants => '* (Природа/растения)';
	@override String get naturePlantsHint => 'Заразы, карги, растительные существа';
	@override String get humanoids => '** (Гуманоиды)';
	@override String get humanoidsHint => 'Бандиты, разведчики, ветераны';
}

// Path: names.syllables
class _Translations$names$syllables$ru extends Translations$names$syllables$en {
	_Translations$names$syllables$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get column1 => [
		'а',
		'э',
		'и',
		'о',
		'у',
		'де',
		'ка',
		'ли',
		'ма',
		'ро',
		'бе',
		'да',
		'ки',
		'ле',
		'ми',
		'не',
		'ру',
		'си',
		'та',
		'то',
	];
	@override List<String> get column1Alt => [
		'фа',
		'пе',
		'ви',
		'но',
		'су',
	];
	@override List<String> get column2 => [
		'хал',
		'рис',
		'дел',
		'мор',
		'бар',
		'нет',
		'кел',
		'лим',
		'тур',
		'пен',
		'ронд',
		'кай',
		'джам',
		'ваш',
		'заб',
		'йос',
		'гран',
		'чед',
		'сарк',
		'кик',
	];
	@override List<String> get column3 => [
		'ан',
		'ар',
		'ер',
		'иан',
		'ик',
		'ин',
		'о',
		'он',
		'ор',
		'ус',
		'а',
		'ея',
		'ая',
		'елль',
		'ене',
		'есс',
		'етта',
		'ис',
		'ид',
		'оса',
	];
}

// Path: names.suffixes
class _Translations$names$suffixes$ru extends Translations$names$suffixes$en {
	_Translations$names$suffixes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get o => 'о';
	@override String get a => 'а';
	@override String get i => 'и';
}

// Path: names.styles
class _Translations$names$styles$ru extends Translations$names$styles$en {
	_Translations$names$styles$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get neutral => 'Нейтральное';
	@override String get masculine => 'Мужское (@-)';
	@override String get feminine => 'Женское (@+)';
}

// Path: names.methods
class _Translations$names$methods$ru extends Translations$names$methods$en {
	_Translations$names$methods$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get simple => 'Простой (3d20)';
	@override String get column1 => 'Только колонка 1';
	@override String get pattern => 'Шаблон';
}

// Path: names.results
class _Translations$names$results$ru extends Translations$names$results$en {
	_Translations$names$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String title({required Object method}) => 'Генератор имён (${method})';
	@override String patternTitle({required Object style, required Object pattern}) => 'Генератор имён (${style}, шаблон: ${pattern})';
}

// Path: names.display
class _Translations$names$display$ru extends Translations$names$display$en {
	_Translations$names$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get masculine => '♂ Муж.';
	@override String get feminine => '♀ Жен.';
	@override String pattern({required Object pattern}) => 'Шаблон: ${pattern}';
	@override String column({required Object column}) => 'К${column}';
	@override String get suffix => 'СУФФИКС';
	@override String get methodSimple => 'Метод: 3d20 по колонкам 1-2-3';
	@override String get methodColumn1 => 'Метод: 3d20 только по колонке 1';
}

// Path: names.dialog
class _Translations$names$dialog$ru extends Translations$names$dialog$en {
	_Translations$names$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Генератор имён';
	@override String get simpleMethod => 'Простой метод';
	@override String get simpleMethodHint => 'Быстрые случайные имена на 3d20';
	@override String get allColumns => '3d20 (колонки 1, 2, 3)';
	@override String get allColumnsHint => 'Бросок по всем трём колонкам';
	@override String get column1Only => '3d20 (только колонка 1)';
	@override String get column1OnlyHint => 'Три броска по колонке 1';
	@override String get patternMethod => 'Метод шаблонов';
	@override String get patternMethodHint => 'Имена по колонке шаблонов';
	@override String get neutral => 'Нейтральное';
	@override String get neutralHint => '1d20 на шаблон';
	@override String get masculine => 'Мужское';
	@override String get masculineHint => '@- (помеха)';
	@override String get feminine => 'Женское';
	@override String get feminineHint => '@+ (преимущество)';
	@override String get examples => 'Примеры';
	@override String get examplesText => '• Простое: Толимея, Майосид, Ненетар\n• Мужское: Осума, Ликел, Рисан\n• Женское: Недели, Эйоси, Кисора';
}

// Path: nextScene.sceneTypes
class _Translations$nextScene$sceneTypes$ru extends Translations$nextScene$sceneTypes$en {
	_Translations$nextScene$sceneTypes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Обычная';
	@override String get alterAdd => 'Изменённая (добавить фокус)';
	@override String get alterRemove => 'Изменённая (убрать фокус)';
	@override String get interruptFavorable => 'Прерывание (благоприятное)';
	@override String get interruptUnfavorable => 'Прерывание (неблагоприятное)';
}

// Path: nextScene.sceneDescriptions
class _Translations$nextScene$sceneDescriptions$ru extends Translations$nextScene$sceneDescriptions$en {
	_Translations$nextScene$sceneDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Сцена идёт так, как вы ожидали.';
	@override String get alterAdd => 'Сцена меняется — добавьте элемент. Бросьте по таблице Фокуса.';
	@override String get alterRemove => 'Сцена меняется — уберите элемент. Бросьте по таблице Фокуса.';
	@override String get interruptFavorable => 'Ожидаемую сцену прерывает что-то благоприятное. Бросьте по таблице Сюжетных поворотов.';
	@override String get interruptUnfavorable => 'Ожидаемую сцену прерывает что-то неблагоприятное. Бросьте по таблице Сюжетных поворотов.';
}

// Path: nextScene.followUps
class _Translations$nextScene$followUps$ru extends Translations$nextScene$followUps$en {
	_Translations$nextScene$followUps$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Фокус';
	@override String get plotPoint => 'Сюжетный поворот';
}

// Path: nextScene.alterGuidance
class _Translations$nextScene$alterGuidance$ru extends Translations$nextScene$alterGuidance$en {
	_Translations$nextScene$alterGuidance$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get alterAdd => 'Введите этот элемент в сцену или сделайте его заметнее.';
	@override String get alterRemove => 'Ослабьте влияние этого элемента на сцену или уберите его.';
}

// Path: nextScene.alterExamples
class _Translations$nextScene$alterExamples$ru extends Translations$nextScene$alterExamples$en {
	_Translations$nextScene$alterExamples$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$nextScene$alterExamples$alterAdd$ru alterAdd = _Translations$nextScene$alterExamples$alterAdd$ru._(_root);
	@override late final _Translations$nextScene$alterExamples$alterRemove$ru alterRemove = _Translations$nextScene$alterExamples$alterRemove$ru._(_root);
}

// Path: nextScene.results
class _Translations$nextScene$results$ru extends Translations$nextScene$results$en {
	_Translations$nextScene$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Следующая сцена';
	@override String get focusTitle => 'Фокус';
	@override String withFollowUp({required Object scene, required Object followUp}) => '${scene} → ${followUp}';
}

// Path: nextScene.display
class _Translations$nextScene$display$ru extends Translations$nextScene$display$en {
	_Translations$nextScene$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String rollFollowUp({required Object table}) => '→ Бросьте: ${table}';
	@override String get focusLabel => 'Фокус: ';
	@override String addFocus({required Object focus}) => 'Добавьте в сцену: «${focus}»';
	@override String removeFocus({required Object focus}) => 'Уберите из сцены: «${focus}»';
	@override String get examples => 'Примеры:';
	@override String exampleFocus({required Object focus}) => '${focus}: ';
}

// Path: nextScene.dialog
class _Translations$nextScene$dialog$ru extends Translations$nextScene$dialog$en {
	_Translations$nextScene$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Следующая сцена';
	@override String get intro => 'Проверьте, какой будет следующая сцена. Бросьте 2dF: сцена пойдёт как обычно, изменится или прервётся.';
	@override String get rollTransition => 'Бросить переход сцены';
	@override String get quickRoll => 'Быстрый бросок (2dF)';
	@override String get quickRollHint => 'Только тип сцены, дальше бросайте вручную';
	@override String get fullRoll => 'Полный бросок (авто)';
	@override String get fullRollHint => 'Сам бросает фокус (изменение) или сюжетный поворот (прерывание)';
	@override String get fullRollSimpleHint => 'Сам бросает модификатор + идею (изменение) или сюжетный поворот (прерывание)';
	@override String get followUpTables => 'Таблицы для продолжения';
	@override String get focus => 'Фокус';
	@override String get modPlusIdea => 'Мод + идея';
	@override String get transitions => 'Переходы сцен 2dF';
	@override String get alterAdd => 'Изменение (+)';
	@override String get alterAddHint => 'Бросьте фокус: введите этот элемент в сцену или сделайте его заметнее';
	@override String get alterRemove => 'Изменение (−)';
	@override String get alterRemoveHint => 'Бросьте фокус: ослабьте влияние этого элемента на сцену или уберите его';
	@override String get interruptFavorable => 'Прерывание (+)';
	@override String get interruptUnfavorable => 'Прерывание (−)';
	@override String get anyBlank => 'Любой ○';
	@override String get normalOutcome => '= Обычная (идёт как ожидалось)';
	@override String get simpleMode => 'Простой режим: для изменения бросайте модификатор + идею вместо фокуса';
	@override String get exampleTitle => 'Пример: ПИ снимает комнату и ждёт, что проснётся утром';
	@override late final _Translations$nextScene$dialog$exampleTypes$ru exampleTypes = _Translations$nextScene$dialog$exampleTypes$ru._(_root);
	@override late final _Translations$nextScene$dialog$exampleResults$ru exampleResults = _Translations$nextScene$dialog$exampleResults$ru._(_root);
}

// Path: npcAction.motives
class _Translations$npcAction$motives$ru extends Translations$npcAction$motives$en {
	_Translations$npcAction$motives$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get history => 'Прошлое';
	@override String get family => 'Семья';
	@override String get experience => 'Опыт';
	@override String get flaws => 'Недостатки';
	@override String get reputation => 'Репутация';
	@override String get superiors => 'Начальство';
	@override String get wealth => 'Богатство';
	@override String get equipment => 'Снаряжение';
	@override String get treasure => 'Сокровища';
	@override String get focus => 'Фокус';
}

// Path: npcAction.columns
class _Translations$npcAction$columns$ru extends Translations$npcAction$columns$en {
	_Translations$npcAction$columns$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get personality => 'Характер';
	@override String get need => 'Потребность';
	@override String get motive => 'Мотив/тема';
	@override String get action => 'Действие';
	@override String get combat => 'Бой';
}

// Path: npcAction.needSkews
class _Translations$npcAction$needSkews$ru extends Translations$npcAction$needSkews$en {
	_Translations$npcAction$needSkews$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get none => 'Нет';
	@override String get primitive => '@- Базовая';
	@override String get complex => '@+ Сложная';
}

// Path: npcAction.results
class _Translations$npcAction$results$ru extends Translations$npcAction$results$en {
	_Translations$npcAction$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String columnTitle({required Object column}) => '${column} НИП';
	@override String titleWithOptions({required Object title, required Object options}) => '${title} (${options})';
	@override String get passive => 'Пассивный';
	@override String get active => 'Активный';
	@override String get motiveTitle => 'Мотив НИП';
	@override String get simpleProfileTitle => 'Простой профиль НИП';
	@override String get fullProfileTitle => 'Полный профиль НИП';
	@override String titleWithNeedSkew({required Object title, required Object skew}) => '${title} (потребность: ${skew})';
	@override String get dualPersonalityTitle => 'Двойственный характер';
	@override String get complexTitle => 'Сложный НИП';
	@override String dualPersonality({required Object primary, required Object secondary}) => '${primary}, но ${secondary}';
	@override String samePersonality({required Object personality}) => '${personality} до крайности';
	@override String followUp({required Object from, required Object to}) => '${from} → ${to}';
	@override String profile({required Object personality, required Object need, required Object motive}) => '${personality} / ${need} / ${motive}';
	@override String namedProfile({required Object name, required Object profile}) => '${name}: ${profile}';
	@override String property({required Object property, required Object intensity}) => '${property} (${intensity})';
	@override String properties({required Object first, required Object second}) => '${first} + ${second}';
}

// Path: npcAction.display
class _Translations$npcAction$display$ru extends Translations$npcAction$display$en {
	_Translations$npcAction$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get motive => 'Мотив';
	@override String get profileBadge => 'ПРОФИЛЬ НИП';
	@override String get complexBadge => 'СЛОЖНЫЙ НИП';
	@override String get dicePersonality => 'Хар';
	@override String get diceNeed => 'Потр';
	@override String get diceMotive => 'Мот';
	@override String get diceColor => 'Цвет';
	@override String get diceProperties => 'Св-ва';
	@override String get personality => 'Характер';
	@override String get need => 'Потребность';
	@override String get color => 'Цвет';
	@override String get properties => 'Свойства';
	@override String rowLabel({required Object label}) => '${label}:';
	@override String propertyList({required Object first, required Object second}) => '${first}, ${second}';
}

// Path: npcAction.dialog
class _Translations$npcAction$dialog$ru extends Translations$npcAction$dialog$en {
	_Translations$npcAction$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'НИП';
	@override String get headerFormula => 'Настр: d10А/6П; Конт: @+А/-П';
	@override String get headerHits => 'ЧУ: смена конт.; СУ: смена конт. и +/-1';
	@override String get creation => 'Создание НИП';
	@override String get needSkewHint => 'Смещение потребности (людям — @+, монстрам — @-)';
	@override String get complexInfo => 'Сложные НИП (спутники, важные персонажи):\nИмя + 2 черты характера + потребность + мотив + цвет + 2 свойства.\nЛюдям — @+, монстрам — @-.';
	@override String get complexPerson => 'Сложный НИП (человек)';
	@override String get complexPersonHint => 'Имя + 2 черты + потребность@+ + мотив + цвет + свойства';
	@override String get complexMonster => 'Сложный НИП (монстр)';
	@override String get complexMonsterHint => 'Имя + 2 черты + потребность@- + мотив + цвет + свойства';
	@override String get profileOnly => 'Только профиль (без имени)';
	@override String profileOnlyHint({required Object need}) => '2 черты + ${need} + мотив + цвет + свойства';
	@override String get need => 'потребность';
	@override String needWithSkew({required Object skew}) => 'потребность ${skew}';
	@override String dieWithSkew({required Object die, required Object skew}) => '${die} ${skew}';
	@override String get individualRolls => 'Отдельные броски';
	@override String get personality => 'Характер';
	@override String get personalityHint => 'd10 — бросьте дважды: основная и второстепенная черта';
	@override String get dualPersonality => 'Двойственный характер';
	@override String get dualPersonalityHint => '2d10 — «Основная, но второстепенная» (например, «Уверенность, но Сдержанность»)';
	@override String get motive => 'Мотив / тема';
	@override String get motiveHint => 'd10 — сам бросает по таблицам «Прошлое» и «Фокус»';
	@override String get actionTable => 'Таблица действий';
	@override String get actionInfo => 'Настрой (постоянный): пассивный = d6, активный = d10\nКонтекст (меняется): активный = @+, пассивный = @-';
	@override String get dispositionLabel => 'Настр: ';
	@override String get contextLabel => 'Конт: ';
	@override String get passiveD6 => 'Пассивный (d6)';
	@override String get activeD10 => 'Активный (d10)';
	@override String get passiveDisadvantage => 'Пассивный (@-)';
	@override String get activeAdvantage => 'Активный (@+)';
	@override String get rollAction => 'Бросить действие';
	@override String rollHint({required Object dice, required Object first, required Object second}) => '${dice} — ${first} / ${second}';
	@override late final _Translations$npcAction$dialog$modes$ru modes = _Translations$npcAction$dialog$modes$ru._(_root);
	@override String get combatTable => 'Таблица боя';
	@override String get combatInfo => 'Фокус: пассивный = d6 (предупреждения), активный = d10 (полноценный бой)\nЦель: оборона = @-, наступление = @+';
	@override String get focusLabel => 'Фокус: ';
	@override String get objectiveLabel => 'Цель: ';
	@override String get defensive => 'Оборона (@-)';
	@override String get offensive => 'Наступление (@+)';
	@override String get rollCombat => 'Бросить бой';
	@override String get socialCheckTitle => 'Последствия социальной проверки:';
	@override String get socialCheckEffects => '• Частичный успех: смените контекст (активный ↔ пассивный)\n• Сильный успех: смените контекст И дайте +/-1 к броску';
}

// Path: payThePrice.results
class _Translations$payThePrice$results$ru extends Translations$payThePrice$results$en {
	_Translations$payThePrice$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get consequenceTitle => 'Плата за провал';
	@override String get majorTwistTitle => 'Крутой поворот';
}

// Path: payThePrice.display
class _Translations$payThePrice$display$ru extends Translations$payThePrice$display$en {
	_Translations$payThePrice$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get consequenceBadge => 'ПЛАТА ЗА ПРОВАЛ';
	@override String get majorTwistBadge => 'КРУТОЙ ПОВОРОТ';
}

// Path: payThePrice.dialog
class _Translations$payThePrice$dialog$ru extends Translations$payThePrice$dialog$en {
	_Translations$payThePrice$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Плата за провал';
	@override String get intro => 'Вы провалили испытание. Пора платить! Этот бросок покажет, чем обернётся неудача.';
	@override String get rollConsequence => 'Плата за провал';
	@override String get rollConsequenceHint => 'Обычное последствие (1d10)';
	@override String get possibleOutcomes => 'Возможные исходы:';
	@override List<String> get outcomeChips => [
		'Побочный эффект',
		'Стало хуже',
		'Задержка',
		'Против воли',
		'Новая угроза',
		'Люди в опасности',
		'Разлука',
		'Потеря',
		'Осложнение',
		'Предательство',
	];
	@override String get majorTwistHint => 'При провале с дублем или критическом провале бросайте на крутой поворот:';
	@override String get rollMajorTwist => 'Крутой поворот';
	@override String get rollMajorTwistHint => 'Последствие критического провала (1d10)';
	@override String get possibleTwists => 'Возможные повороты:';
	@override List<String> get twistChips => [
		'На руку врагу',
		'Ложное допущение',
		'Мрачная тайна',
		'Союзники врага',
		'Общая цель',
		'Отвлечение',
		'Тайный союз',
		'Кто-то вернулся',
		'Всё связано',
		'Слишком поздно',
	];
}

// Path: plotPoint.categories
class _Translations$plotPoint$categories$ru extends Translations$plotPoint$categories$en {
	_Translations$plotPoint$categories$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get action => 'Действие';
	@override String get tension => 'Напряжение';
	@override String get mystery => 'Загадка';
	@override String get social => 'Общество';
	@override String get personal => 'Личное';
}

// Path: plotPoint.events
class _Translations$plotPoint$events$ru extends Translations$plotPoint$events$en {
	_Translations$plotPoint$events$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get action => [
		'Похищение',
		'Преграда',
		'Битва',
		'Погоня',
		'Побочный ущерб',
		'Крушение',
		'Кульминация',
		'Отвлечение',
		'Вред',
		'Обострение',
	];
	@override List<String> get tension => [
		'Выбор',
		'Истощение',
		'Враг',
		'Запугивание',
		'Ночь',
		'На виду',
		'Повторение',
		'Глушь',
		'Тёмное дело',
		'В ловушке',
	];
	@override List<String> get mystery => [
		'Иной вариант',
		'Поведение',
		'Взаимосвязь',
		'Сведения',
		'Перехват',
		'Удача',
		'Возвращение',
		'Откровение',
		'Тайна',
		'Источник',
	];
	@override List<String> get social => [
		'Соглашение',
		'Сборище',
		'Власть',
		'Несостоятельность',
		'Несправедливость',
		'Проступок',
		'Изгой',
		'Чужак',
		'Подкрепление',
		'Спаситель',
	];
	@override List<String> get personal => [
		'Вражда',
		'Связь',
		'Подопечный',
		'Мораль',
		'Бегство',
		'Друг',
		'Помощь',
		'Дом',
		'Унижение',
		'Предложение',
	];
}

// Path: plotPoint.results
class _Translations$plotPoint$results$ru extends Translations$plotPoint$results$en {
	_Translations$plotPoint$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Прерывание / Сюжетный поворот';
	@override String summary({required Object category, required Object event}) => '${category}: ${event}';
}

// Path: quest.focuses
class _Translations$quest$focuses$ru extends Translations$quest$focuses$en {
	_Translations$quest$focuses$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get enemy => 'Враг';
	@override String get monster => 'Существо';
	@override String get event => 'Событие';
	@override String get environment => 'Местность';
	@override String get community => 'Община';
	@override String get person => 'Персонаж';
	@override String get information => 'Сведения';
	@override String get location => 'Локация';
	@override String get object => 'Предмет';
	@override String get ally => 'Союзник';
}

// Path: quest.locations
class _Translations$quest$locations$ru extends Translations$quest$locations$en {
	_Translations$quest$locations$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get community => 'Община';
	@override String get dungeonFeature => 'Ориентир в подземелье';
	@override String get dungeon => 'Подземелье';
	@override String get environment => 'Местность';
	@override String get event => 'Событие';
	@override String get naturalHazard => 'Природная опасность';
	@override String get outpost => 'Аванпост';
	@override String get settlement => 'Поселение';
	@override String get transportation => 'Транспорт';
	@override String get wildernessFeature => 'Ориентир в диких землях';
}

// Path: quest.results
class _Translations$quest$results$ru extends Translations$quest$results$en {
	_Translations$quest$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Квест';
}

// Path: quest.display
class _Translations$quest$display$ru extends Translations$quest$display$en {
	_Translations$quest$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get hook => 'Завязка квеста';
	@override String get objective => 'Цель';
	@override String chipCaption({required Object caption}) => '(${caption})';
}

// Path: randomEvent.focuses
class _Translations$randomEvent$focuses$ru extends Translations$randomEvent$focuses$en {
	_Translations$randomEvent$focuses$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get advanceTime => 'Ход времени';
	@override String get closeThread => 'Закрытие линии';
	@override String get convergeThread => 'Сближение линий';
	@override String get divergeThread => 'Уход от линии';
	@override String get immersion => 'Погружение';
	@override String get keyedEvent => 'Заготовленное событие';
	@override String get newCharacter => 'Новый персонаж';
	@override String get npcAction => 'Действие НИП';
	@override String get plotArmor => 'Сюжетная броня';
	@override String get remoteEvent => 'Далёкое событие';
}

// Path: randomEvent.focusDescriptions
class _Translations$randomEvent$focusDescriptions$ru extends Translations$randomEvent$focusDescriptions$en {
	_Translations$randomEvent$focusDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get advanceTime => 'Время в игре идёт. День сменяется ночью, наступает новое время года, меняется стража, завершаются ритуалы. Ведите учёт: бросьте погоду, проверьте факелы, съешьте паёк. Если вы в поселении — бросьте Новости.';
	@override String get closeThread => 'Бросьте по списку линий. Эта линия закончилась без вашего участия. Решите, ПОЧЕМУ она закончилась и что это значит для истории, затем вычеркните её.';
	@override String get convergeThread => 'Бросьте по списку линий. Что-то приближает вас к этой линии и сплетает её с текущим сюжетом. Какая связь только что открылась?';
	@override String get divergeThread => 'Бросьте по списку линий. Что-то уводит вас от этой линии. Если это текущая линия — возможно, она делится на две. Какое препятствие или отвлечение появилось?';
	@override String get immersion => 'Бросьте по таблице Погружения и вплетите ощущения в то, что происходит сейчас. Что вы видите, слышите, чуете или чувствуете?';
	@override String get keyedEvent => 'Случается то, чего вы ХОТИТЕ! Загляните в список заготовленных событий. Заготовок нет? Бросьте Сюжетный поворот.';
	@override String get newCharacter => 'В сцене появляется новый НИП. Бросьте по таблицам НИП и имён, добавьте его в список персонажей. Это может быть человек, существо или важный предмет.';
	@override String get npcAction => 'Бросьте по списку персонажей. Этот НИП что-то делает. Если его нет рядом — флешбэк, смена сцены или действует ваш спутник.';
	@override String get plotArmor => '✨ Проблема, с которой вы бьётесь, РЕШЕНА. ✨ Это спасательный круг в беспощадном мире. Ничего больше бросать не нужно — примите подарок!';
	@override String get remoteEvent => 'Где-то далеко происходит то, о чём вы пока не знаете. Бросьте по списку локаций или по Сетке локаций. Добавьте в Новости для следующего визита в поселение.';
}

// Path: randomEvent.focusPrompts
class _Translations$randomEvent$focusPrompts$ru extends Translations$randomEvent$focusPrompts$en {
	_Translations$randomEvent$focusPrompts$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get advanceTime => 'Что изменилось, пока шло время?';
	@override String get closeThread => 'Почему линия закончилась? Что это значит для истории?';
	@override String get convergeThread => 'Какая связь между этими линиями только что открылась?';
	@override String get divergeThread => 'Какое препятствие или отвлечение уводит вас в сторону?';
	@override String get immersion => 'Какое ощущение сейчас привлекает ваше внимание?';
	@override String get keyedEvent => 'Какое из заготовленных событий случается сейчас?';
	@override String get newCharacter => 'Кто или что появляется в сцене?';
	@override String get npcAction => 'Что делает этот персонаж? Почему именно сейчас?';
	@override String get plotArmor => 'Как ваша проблема вдруг решилась?';
	@override String get remoteEvent => 'Что происходит вдалеке, о чём вы пока не знаете?';
}

// Path: randomEvent.focusGuidance
class _Translations$randomEvent$focusGuidance$ru extends Translations$randomEvent$focusGuidance$en {
	_Translations$randomEvent$focusGuidance$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get advanceTime => 'Это напоминание вести учёт — не пропускайте его! Время меняет мир: погода меняется, НИП доделывают дела, злодеи продвигают планы.';
	@override String get closeThread => 'Новые линии появляются сами по ходу игры. Так же естественно, что старые со временем заканчиваются без вас. Так список остаётся обозримым.';
	@override String get convergeThread => 'Иногда несвязанные на вид сюжеты оказываются связаны теснее, чем казалось. Когда это открывается, сюжет становится захватывающим и сложным.';
	@override String get divergeThread => 'Плохое случается. Персонаж отвлекается, вмешиваются внешние силы или дорога раздваивается. Если это текущая линия — возможно, она делится на две.';
	@override String get immersion => 'Бросьте чувство (вижу, слышу, чую, ощущаю), место (позади, впереди и т. д.) и, по желанию, «что это вызывает» из таблицы эмоций. Тёмные эмоции часто дают более интересные препятствия.';
	@override String get keyedEvent => 'Это как таймер — то, что должно когда-нибудь случиться. Например: «Нападение зомби», «Появляется главный злодей», «Землетрясение!»';
	@override String get newCharacter => 'Персонаж не обязательно человек: разумный меч, дракон или важнейший для сюжета предмет. НИП оживляют мир!';
	@override String get npcAction => 'НИП действует сам — он не сидит без дела. Учтите его характер, потребности и мотивы из таблиц НИП.';
	@override String get plotArmor => 'Такое бывает редко — примите подарок! Оракул склонен к испытаниям и неудачам, а Сюжетная броня — ваш спасательный круг. Не объясняйте — просто радуйтесь победе.';
	@override String get remoteEvent => 'Остальной мир тоже не стоит на месте. Событие может всплыть или стать важным позже — запишите его для будущих бросков Новостей.';
}

// Path: randomEvent.actions
class _Translations$randomEvent$actions$ru extends Translations$randomEvent$actions$en {
	_Translations$randomEvent$actions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get weather => 'Бросить погоду';
	@override String get news => 'Бросить новости';
	@override String get threadList => 'Бросить по списку линий';
	@override String get discoverMeaning => 'Поиск смысла';
	@override String get immersion => 'Бросить погружение';
	@override String get keyedEventList => 'Проверить заготовки';
	@override String get plotPoint => 'Бросить сюжетный поворот';
	@override String get npc => 'Создать НИП';
	@override String get name => 'Создать имя';
	@override String get characterList => 'Бросить по списку персонажей';
	@override String get npcAction => 'Действие НИП';
	@override String get companion => 'Взять спутника';
	@override String get locationList => 'Бросить по списку локаций';
	@override String get locationGrid => 'Сетка локаций';
}

// Path: randomEvent.actionHints
class _Translations$randomEvent$actionHints$ru extends Translations$randomEvent$actionHints$en {
	_Translations$randomEvent$actionHints$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$randomEvent$actionHints$advanceTime$ru advanceTime = _Translations$randomEvent$actionHints$advanceTime$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$closeThread$ru closeThread = _Translations$randomEvent$actionHints$closeThread$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$convergeThread$ru convergeThread = _Translations$randomEvent$actionHints$convergeThread$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$divergeThread$ru divergeThread = _Translations$randomEvent$actionHints$divergeThread$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$immersion$ru immersion = _Translations$randomEvent$actionHints$immersion$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$keyedEvent$ru keyedEvent = _Translations$randomEvent$actionHints$keyedEvent$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$newCharacter$ru newCharacter = _Translations$randomEvent$actionHints$newCharacter$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$npcAction$ru npcAction = _Translations$randomEvent$actionHints$npcAction$ru._(_root);
	@override late final _Translations$randomEvent$actionHints$remoteEvent$ru remoteEvent = _Translations$randomEvent$actionHints$remoteEvent$ru._(_root);
}

// Path: randomEvent.tables
class _Translations$randomEvent$tables$ru extends Translations$randomEvent$tables$en {
	_Translations$randomEvent$tables$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get modifier => 'Модификатор';
	@override String get idea => 'Идея';
	@override String get event => 'Событие';
	@override String get person => 'Персонаж';
	@override String get object => 'Предмет';
}

// Path: randomEvent.categoryDescriptions
class _Translations$randomEvent$categoryDescriptions$ru extends Translations$randomEvent$categoryDescriptions$en {
	_Translations$randomEvent$categoryDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get idea => 'Абстрактные понятия — то, о чём подумать: мотивы, неосязаемые вещи.';
	@override String get event => 'То, что случается: завязки сюжета, происшествия, перемены в истории.';
	@override String get person => 'Архетип НИП — бросьте по таблицам НИП, чтобы узнать больше.';
	@override String get object => 'Символичный предмет — буквальный или как образ.';
}

// Path: randomEvent.results
class _Translations$randomEvent$results$ru extends Translations$randomEvent$results$en {
	_Translations$randomEvent$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get eventTitle => 'Случайное событие';
	@override String get focusTitle => 'Фокус случайного события';
	@override String event({required Object focus, required Object phrase}) => '${focus} — ${phrase}';
}

// Path: randomEvent.display
class _Translations$randomEvent$display$ru extends Translations$randomEvent$display$en {
	_Translations$randomEvent$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get simpleModeTip => 'Простой режим: используйте вместо таблицы Фокуса случайного события.';
}

// Path: randomEvent.dialog
class _Translations$randomEvent$dialog$ru extends Translations$randomEvent$dialog$en {
	_Translations$randomEvent$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Случайные таблицы';
	@override String get intro => '«Поиск смысла» даёт абстрактные понятия. Эти таблицы дают что-то конкретнее — существительные.';
	@override String get simpleMode => 'Простой режим / Изменённая сцена';
	@override String get modifierPlusIdea => 'Модификатор + идея';
	@override String get modifierPlusIdeaHint => 'Вместо таблицы Случайных событий • 2d10';
	@override String get individualTables => 'Отдельные таблицы (d10)';
	@override String get modifierPlusCategory => 'Модификатор + категория';
	@override String get randomCategory => 'Случайно';
	@override String randomCategoryHint({required Object idea, required Object event, required Object person, required Object object}) => '1–3: ${idea}, 4–6: ${event}\n7–8: ${person}, 9–0: ${object}';
	@override String get eventHint => 'Завязки сцен';
	@override String get personHint => 'Создание НИП';
	@override String get objectHint => 'Предметы и вещи';
	@override String plusCategory({required Object category}) => '+ ${category}';
	@override String modifierPlus({required Object category}) => 'Модификатор + ${category}';
	@override String examples({required Object words}) => '${words}…';
	@override String get exampleSeparator => ', ';
	@override String get focusHeader => 'Фокус случайного события';
	@override String get focusHint => 'При двух пустых гранях в Проверке судьбы (основной кубик — левый)';
	@override String get focusOnly => 'Только фокус';
	@override String get fullEvent => 'Полное событие';
	@override String get focusReference => 'Справка по фокусам';
	@override String get focusReferenceCompact => '1 Время  2 Закрытие  3 Сближение  4 Уход  5 Погружение\n6 Заготовка  7 Персонаж  8 НИП  9 Броня  0 Далёкое';
	@override String get tip => 'Совет: Цвет + Предмет — готовое название для заведения!';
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

// Path: scale.results
class _Translations$scale$results$ru extends Translations$scale$results$en {
	_Translations$scale$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Шкала';
	@override String get scaledValueTitle => 'Новое значение';
	@override String scaledValue({required Object base, required Object scaled, required Object modifier}) => '${base} → ${scaled} (${modifier})';
}

// Path: scale.guidance
class _Translations$scale$guidance$ru extends Translations$scale$guidance$en {
	_Translations$scale$guidance$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get noChange => 'Значение как и ожидалось. Менять ничего не нужно.';
	@override String get increase => 'Значение выше ожидаемого. Подумайте, почему оно больше.';
	@override String get decrease => 'Значение ниже ожидаемого. Подумайте, почему оно меньше.';
}

// Path: scale.examples
class _Translations$scale$examples$ru extends Translations$scale$examples$en {
	_Translations$scale$examples$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get noChange => [
		'Цена в лавке: обычная рыночная',
		'Хиты монстра: стандартные для его вида',
		'Время в пути: обычные условия',
	];
	@override List<String> get plus10 => [
		'Цена в лавке: чуть завышена, ходовой товар',
		'Хиты монстра: сытая, здоровая особь',
		'Время в пути: небольшой крюк или задержка',
	];
	@override List<String> get plus25 => [
		'Цена в лавке: высшее качество или мало в наличии',
		'Хиты монстра: сильнее обычного, в боевых шрамах',
		'Время в пути: плохая погода замедляет путь',
	];
	@override List<String> get plus50 => [
		'Цена в лавке: редкий товар, большой спрос',
		'Хиты монстра: вожак стаи, ветеран',
		'Время в пути: серьёзные препятствия',
	];
	@override List<String> get plus100 => [
		'Цена в лавке: крайний дефицит или предмет роскоши',
		'Хиты монстра: легендарная особь, древняя',
		'Время в пути: большие трудности, путь вдвое дольше',
	];
	@override List<String> get minus10 => [
		'Цена в лавке: небольшая скидка, дружелюбный торговец',
		'Хиты монстра: слегка ослаблен',
		'Время в пути: хорошая погода, чистые дороги',
	];
	@override List<String> get minus25 => [
		'Цена в лавке: распродажа или скидка за опт',
		'Хиты монстра: ранен, не в полной силе',
		'Время в пути: удачные условия, короткие пути',
	];
	@override List<String> get minus50 => [
		'Цена в лавке: продавец в отчаянии, товар с изъяном',
		'Хиты монстра: тяжело ранен, еле жив',
		'Время в пути: отличные условия, быстрый путь',
	];
	@override List<String> get minus100 => [
		'Цена в лавке: даром! Подарок или краденое',
		'Хиты монстра: уже при смерти, сил на бой нет',
		'Время в пути: мгновенно — телепортация?',
	];
}

// Path: scale.display
class _Translations$scale$display$ru extends Translations$scale$display$en {
	_Translations$scale$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get examples => 'Примеры:';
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

// Path: settlement.establishments
class _Translations$settlement$establishments$ru extends Translations$settlement$establishments$en {
	_Translations$settlement$establishments$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get stable => 'Конюшня';
	@override String get tavern => 'Таверна';
	@override String get inn => 'Постоялый двор';
	@override String get entertainment => 'Развлечения';
	@override String get generalStore => 'Лавка';
	@override String get artisan => 'Ремесленник';
	@override String get courier => 'Почтовая станция';
	@override String get temple => 'Храм';
	@override String get guildHall => 'Дом гильдии';
	@override String get magicShop => 'Магическая лавка';
}

// Path: settlement.establishmentDescriptions
class _Translations$settlement$establishmentDescriptions$ru extends Translations$settlement$establishmentDescriptions$en {
	_Translations$settlement$establishmentDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get stable => 'Аренда и покупка лошадей, дорога в другие края за плату.';
	@override String get tavern => 'Еда, выпивка, истории, слухи. Отличное место для сведений от НИП и побочных квестов.';
	@override String get inn => 'Ночлег и безопасный отдых. Бывает совмещён с таверной.';
	@override String get entertainment => 'Рынок, баня, игорный дом, бордель и тому подобное.';
	@override String get generalStore => 'Самое нужное и обычные товары. Запаситесь пайками и факелами.';
	@override String get artisan => 'Мастер своего дела. Вещи получше, починка, работа на заказ.';
	@override String get courier => 'Отправка писем, денег, посылок. Новости из других поселений.';
	@override String get temple => 'Молитвы, благословения, снятие проклятий. Библиотека с летописями.';
	@override String get guildHall => 'Раздача квестов, услуги гильдии. Иногда есть еда и ночлег.';
	@override String get magicShop => 'Зелья, магические книги, тёмные тайны, безделушки, артефакторы.';
}

// Path: settlement.artisans
class _Translations$settlement$artisans$ru extends Translations$settlement$artisans$en {
	_Translations$settlement$artisans$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get artist => 'Художник';
	@override String get baker => 'Пекарь';
	@override String get tailor => 'Портной';
	@override String get tanner => 'Кожевник';
	@override String get archer => 'Мастер луков';
	@override String get blacksmith => 'Кузнец';
	@override String get carpenter => 'Плотник';
	@override String get apothecary => 'Аптекарь';
	@override String get jeweler => 'Ювелир';
	@override String get scribe => 'Писарь';
}

// Path: settlement.artisanDescriptions
class _Translations$settlement$artisanDescriptions$ru extends Translations$settlement$artisanDescriptions$en {
	_Translations$settlement$artisanDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get artist => 'Живописец, каллиграф, картограф, стеклодув.';
	@override String get baker => 'Вкусная еда, хлеб, дорожные пайки.';
	@override String get tailor => 'Одежда, костюмы, лёгкие доспехи.';
	@override String get tanner => 'Кожаные доспехи (средние), аксессуары, сёдла.';
	@override String get archer => 'Луки, тетивы, стрелы, колчаны.';
	@override String get blacksmith => 'Оружие, тяжёлые доспехи, металлические изделия.';
	@override String get carpenter => 'Повозки, постройки, мебель, деревянные изделия.';
	@override String get apothecary => 'Лекарства, травы, снадобья. Знание растений.';
	@override String get jeweler => 'Самоцветы, оценка, огранка, магическое насыщение, гравировка.';
	@override String get scribe => 'Официальные письма, магические свитки, юридические бумаги, подделки.';
}

// Path: settlement.news
class _Translations$settlement$news$ru extends Translations$settlement$news$en {
	_Translations$settlement$news$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get war => 'Война';
	@override String get sickness => 'Болезнь';
	@override String get naturalDisaster => 'Стихийное бедствие';
	@override String get crime => 'Преступление';
	@override String get succession => 'Смена власти';
	@override String get remoteEvent => 'Далёкое событие';
	@override String get arrival => 'Прибытие';
	@override String get mail => 'Почта';
	@override String get sale => 'Распродажа';
	@override String get celebration => 'Праздник';
}

// Path: settlement.newsDescriptions
class _Translations$settlement$newsDescriptions$ru extends Translations$settlement$newsDescriptions$en {
	_Translations$settlement$newsDescriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get war => 'Битва, гражданская война, торговая война, вражда банд, борьба лавок, спор.';
	@override String get sickness => 'Чума, болезнь знаменитости, грибок на посевах, гибель деревьев.';
	@override String get naturalDisaster => 'Пожар, землетрясение, наводнение, смерч.';
	@override String get crime => 'Убийство, кража, вымогательство, контрабанда.';
	@override String get succession => 'Смерть, конец срока, совершеннолетие, выборы, уход на покой.';
	@override String get remoteEvent => 'Вести издалека. Или продолжение прошлого далёкого события.';
	@override String get arrival => 'Кто-то или что-то приближается. Король? Армия? Музыканты? Искатели приключений?';
	@override String get mail => 'Вам письмо! Или посылка. Хорошие вести или дурные?';
	@override String get sale => 'Сегодня распродажа в лавке или на рынке. Успейте со скидкой!';
	@override String get celebration => 'Праздник или торжество. Выходной? День рождения? Годовщина?';
}

// Path: settlement.settlementTypes
class _Translations$settlement$settlementTypes$ru extends Translations$settlement$settlementTypes$en {
	_Translations$settlement$settlementTypes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get village => 'Деревня';
	@override String get city => 'Город';
}

// Path: settlement.detailKinds
class _Translations$settlement$detailKinds$ru extends Translations$settlement$detailKinds$en {
	_Translations$settlement$detailKinds$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get establishment => 'Заведение';
	@override String get artisan => 'Ремесленник';
	@override String get news => 'Новости';
}

// Path: settlement.countSkews
class _Translations$settlement$countSkews$ru extends Translations$settlement$countSkews$en {
	_Translations$settlement$countSkews$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get village => '@- (помеха)';
	@override String get city => '@+ (преимущество)';
}

// Path: settlement.results
class _Translations$settlement$results$ru extends Translations$settlement$results$en {
	_Translations$settlement$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get nameTitle => 'Название поселения';
	@override late final _Translations$settlement$results$detailTitles$ru detailTitles = _Translations$settlement$results$detailTitles$ru._(_root);
	@override String get countTitle => 'Число заведений';
	@override String count({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} заведение',
		few: '${n} заведения',
		many: '${n} заведений',
		other: '${n} заведения',
	);
	@override String get establishmentsTitle => 'Заведения поселения';
	@override String get listSeparator => ', ';
	@override String get fullTitle => 'Поселение';
	@override String fullSummary({required Object name, required Object establishment, required Object news}) => '${name} — ${establishment} — ${news}';
	@override String completeSummary({required Object type, required Object name, required Object establishments, required Object news}) => '${type} ${name}\nЗаведения: ${establishments}\nНовости: ${news}';
	@override String get establishmentNameTitle => 'Название заведения';
	@override String get propertiesTitle => 'Свойства поселения';
	@override String propertiesSummary({required Object first, required Object second}) => '${first} + ${second}';
	@override String get simpleNpcTitle => 'Простой НИП';
	@override String simpleNpcSummary({required Object name, required Object personality, required Object need, required Object motive}) => '${name}: ${personality}, ${need}, ${motive}';
}

// Path: settlement.display
class _Translations$settlement$display$ru extends Translations$settlement$display$en {
	_Translations$settlement$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String nameParts({required Object prefix, required Object suffix}) => '${prefix} + ${suffix}';
	@override String property({required Object property, required Object intensity}) => '${property} (${intensity})';
	@override String establishmentsHeader({required Object count}) => 'Заведения (${count}):';
	@override String news({required Object news}) => 'Новости: ${news}';
	@override String has({required Object establishment}) => 'Есть: ${establishment}';
	@override String simpleNpcDice({required Object nameDice, required Object profileDice}) => 'Имя: ${nameDice}, профиль: ${profileDice}';
}

// Path: settlement.dialog
class _Translations$settlement$dialog$ru extends Translations$settlement$dialog$en {
	_Translations$settlement$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Поселение';
	@override String get intro => 'В поселении можно отдохнуть, пополнить припасы, взять квесты или поболтать с НИП.';
	@override String get generateSection => 'Создать поселение';
	@override String get village => 'Деревня';
	@override String get villageSubtitle => 'Поменьше, сельская';
	@override String get villageMechanics => '1d6@- заведений\nтипы по d6';
	@override String get city => 'Город';
	@override String get citySubtitle => 'Побольше, торговый';
	@override String get cityMechanics => '1d6@+ заведений\nтипы по d10';
	@override String get roll => 'Бросить';
	@override String get individualSection => 'Отдельные броски';
	@override String get name => 'Название (2d10)';
	@override String get nameHint => 'Годится и для фамилий НИП';
	@override String get villageEstablishment => 'Заведение (d6)';
	@override String get villageEstablishmentHint => 'Деревня: конюшня, таверна, постоялый двор, развлечения, лавка, ремесленник';
	@override String get cityEstablishment => 'Заведение (d10)';
	@override String get cityEstablishmentHint => 'Город: + почтовая станция, храм, дом гильдии, магическая лавка';
	@override String get artisan => 'Ремесленник (d10)';
	@override String get artisanHint => 'Художник, пекарь, портной, кожевник, мастер луков, кузнец, плотник, аптекарь, ювелир, писарь';
	@override String get namingSection => 'Названия и описание';
	@override String get namingTip => 'Называйте заведения по схеме Цвет + Предмет (например, «Багрянец и Песочные часы»). Цвет поможет отметить заведение на карте, предмет станет его эмблемой.';
	@override String get establishmentName => 'Название заведения';
	@override String get establishmentNameHint => 'Цвет + Предмет → «[Цвет] и [Предмет]»';
	@override String get properties => 'Свойства поселения';
	@override String get propertiesHint => 'Два свойства с интенсивностью (например, «Стиль (Сильно)» + «Вес (Минимально)»)';
	@override String get simpleNpc => 'Простой НИП';
	@override String get simpleNpcHint => 'Имя + характер + потребность + мотив (для владельцев заведений)';
	@override String get newsSection => 'Новости';
	@override String get newsTip => 'Бросайте, когда входите в поселение или когда случайное событие — «Ход времени». На почтовой станции спросите новости из других поселений.';
	@override String get news => 'Новости (d10)';
	@override String get newsHint => 'Война, болезнь, бедствие, преступление, смена власти, далёкое событие, прибытие, почта, распродажа, праздник';
}

// Path: treasure.categories
class _Translations$treasure$categories$ru extends Translations$treasure$categories$en {
	_Translations$treasure$categories$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get trinket => 'Безделушка';
	@override String get treasure => 'Сокровище';
	@override String get document => 'Документ';
	@override String get accessory => 'Украшение';
	@override String get weapon => 'Оружие';
	@override String get armor => 'Доспех';
}

// Path: treasure.columns
class _Translations$treasure$columns$ru extends Translations$treasure$columns$en {
	_Translations$treasure$columns$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get category => 'Категория';
	@override String get quality => 'Качество';
	@override String get material => 'Материал';
	@override String get type => 'Тип';
	@override String get container => 'Тара';
	@override String get contents => 'Содержимое';
	@override String get content => 'Содержание';
	@override String get subject => 'Тема';
}

// Path: treasure.tables
class _Translations$treasure$tables$ru extends Translations$treasure$tables$en {
	_Translations$treasure$tables$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$treasure$tables$trinket$ru trinket = _Translations$treasure$tables$trinket$ru._(_root);
	@override late final _Translations$treasure$tables$treasure$ru treasure = _Translations$treasure$tables$treasure$ru._(_root);
	@override late final _Translations$treasure$tables$document$ru document = _Translations$treasure$tables$document$ru._(_root);
	@override late final _Translations$treasure$tables$accessory$ru accessory = _Translations$treasure$tables$accessory$ru._(_root);
	@override late final _Translations$treasure$tables$weapon$ru weapon = _Translations$treasure$tables$weapon$ru._(_root);
	@override late final _Translations$treasure$tables$armor$ru armor = _Translations$treasure$tables$armor$ru._(_root);
}

// Path: treasure.descriptions
class _Translations$treasure$descriptions$ru extends Translations$treasure$descriptions$en {
	_Translations$treasure$descriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String item({required Object quality, required Object material, required Object type}) => '${quality} ${material} ${type}';
	@override String treasure({required Object container, required Object quality, required Object contents}) => '${container} ${quality}, внутри — ${contents}';
	@override String treasureNoContainer({required Object contents, required Object quality}) => 'Без тары: ${contents} ${quality}';
	@override String document({required Object type, required Object content, required Object subject}) => '${type} (${content}, тема — ${subject})';
}

// Path: treasure.results
class _Translations$treasure$results$ru extends Translations$treasure$results$en {
	_Translations$treasure$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get itemCreationTitle => 'Создание предмета';
	@override String itemLine({required Object category, required Object item}) => '${category}: ${item}';
	@override String propertyLine({required Object property}) => '• ${property}';
	@override String colorLine({required Object color}) => '• Цвет: ${color}';
	@override String rollDetail({required Object label, required Object value, required Object roll}) => '${label}: ${value} (${roll})';
}

// Path: treasure.display
class _Translations$treasure$display$ru extends Translations$treasure$display$en {
	_Translations$treasure$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get properties => 'Свойства';
	@override String property({required Object property, required Object intensity}) => '${property} (${intensity})';
}

// Path: treasure.dialog
class _Translations$treasure$dialog$ru extends Translations$treasure$dialog$en {
	_Translations$treasure$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сокровища';
	@override String get procedureTitle => 'Как создать предмет:';
	@override String get procedureSteps => '1. Бросьте 4d6 по таблице Предметов и сокровищ\n2. Бросьте два свойства (по 1d10+1d6)\n3. По желанию бросьте цвет — для внешнего вида или стихии';
	@override String get includeColor => 'Добавить цвет (вид/стихия)';
	@override String get createFullItem => 'Создать предмет целиком';
	@override String fullItemFormula({required Object skew}) => '4d6 + 2 свойства${skew}';
	@override String fullItemFormulaWithColor({required Object skew}) => '4d6 + 2 свойства + цвет${skew}';
	@override String get skew => 'Смещение:';
	@override String get skewHint => '@+ = лучше, @- = хуже';
	@override String get skewNone => 'Нет';
	@override String get skewWorse => '@- Хуже';
	@override String get skewBetter => '@+ Лучше';
	@override String get roll4d6 => 'Бросить 4d6';
	@override String get randomTreasure => 'Случайное сокровище (4d6)';
	@override String randomTreasureHint({required Object skew}) => 'Категория + свойства${skew}';
	@override String get byCategory => 'По категории (3d6)';
	@override String get byCategoryHint => 'Выберите категорию и бросьте 3d6 на её свойства:';
	@override String categoryColumns({required Object first, required Object second, required Object third}) => '${first} + ${second} + ${third}';
	@override String get examples => 'Примеры';
	@override String get basicExamplesTitle => 'Простой бросок 4d6:';
	@override String get basicExamples => '2,5,4,2: Ранец с иголочки, внутри — произведения искусства.\n6,1,5,3: Сломанный мифриловый наруч.\n4,4,1,1: Изящный деревянный венец (корона).';
	@override String get fullExamplesTitle => 'Полное создание предмета:';
	@override String get fullExamples => '4,3,4,5 → «Украшение: Простой серебряный кулон»\n  Свойство: 9,5 → Ценность (Сильно)\n  Свойство: 5,4 → Сила (Умеренно)\n(С виду обычный кулон, а дарует силу!)';
}

// Path: wilderness.encounters
class _Translations$wilderness$encounters$ru extends Translations$wilderness$encounters$en {
	_Translations$wilderness$encounters$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get naturalHazard => 'Природная опасность';
	@override String get monster => 'Монстр';
	@override String get weather => 'Погода';
	@override String get challenge => 'Испытание';
	@override String get dungeon => 'Подземелье';
	@override String get riverRoad => 'Река/Дорога';
	@override String get feature => 'Ориентир';
	@override String get settlementCamp => 'Поселение/Лагерь';
	@override String get advancePlot => 'Развитие сюжета';
	@override String get destinationLost => 'Цель/Заблудились';
}

// Path: wilderness.results
class _Translations$wilderness$results$ru extends Translations$wilderness$results$en {
	_Translations$wilderness$results$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get areaTitle => 'Зона диких земель';
	@override String get transitionTitle => 'Переход в диких землях';
	@override String get positionSetTitle => 'Позиция в диких землях';
	@override String get encounterTitle => 'Встреча в диких землях';
	@override String get weatherTitle => 'Погода';
	@override String get monsterLevelTitle => 'Уровень монстра';
	@override String monsterLevel({required Object level, required Object modifier, required Object advantage}) => 'Уровень ${level} (+${modifier}@${advantage})';
	@override String areaWithModifier({required Object area, required Object modifier}) => '${area} (+${modifier})';
}

// Path: wilderness.followUp
class _Translations$wilderness$followUp$ru extends Translations$wilderness$followUp$en {
	_Translations$wilderness$followUp$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String challenge({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} DC${physicalDc} / ${mental} DC${mentalDc}';
}

// Path: wilderness.display
class _Translations$wilderness$display$ru extends Translations$wilderness$display$en {
	_Translations$wilderness$display$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get positionSet => 'ПОЗИЦИЯ';
	@override String get transition => 'ПЕРЕХОД';
	@override String get initialize => 'СТАРТ';
	@override String get encounter => 'ВСТРЕЧА';
	@override String get lost => 'ЗАБЛУДИЛИСЬ';
	@override String get nowLost => 'Вы заблудились!';
	@override String get found => 'Нашли дорогу!';
	@override String boss({required Object name}) => 'Босс: ${name}';
	@override late final _Translations$wilderness$display$followUpHint$ru followUpHint = _Translations$wilderness$display$followUpHint$ru._(_root);
}

// Path: wilderness.dialog
class _Translations$wilderness$dialog$ru extends Translations$wilderness$dialog$en {
	_Translations$wilderness$dialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Дикие земли';
	@override String get resetTitle => 'Сбросить дикие земли?';
	@override String get resetMessage => 'Текущее состояние диких земель сотрётся. Нужно будет задать новую стартовую зону.';
	@override String get reset => 'Сбросить';
	@override String get resetDone => 'Дикие земли сброшены';
	@override String get environment => 'Местность';
	@override String get type => 'Тип';
	@override String get initializeRandom => 'Случайная стартовая зона';
	@override String get initializeRandomHint => 'Начать в случайной местности (1d10 + 1dF)';
	@override String get hidePicker => 'Скрыть выбор';
	@override String get setKnownPosition => 'Задать известную позицию…';
	@override String get setKnownPositionHint => 'Начать с уже известного места';
	@override String get transition => 'Перейти в соседнюю зону';
	@override String get transitionHint => 'Сдвиг в соседнюю зону (2dF местность + 1dF тип)';
	@override String get changePosition => 'Изменить позицию…';
	@override String get changePositionHint => 'Перейти в другое место';
	@override String get setPosition => 'Задать позицию';
	@override String get encounters => 'Встречи';
	@override String get dangerous => 'Опасно';
	@override String get disadvantage => 'Помеха';
	@override String get mapGuide => 'Карта/проводник';
	@override String get advantage => 'Преимущество';
	@override String get rollEncounter => 'Бросить встречу';
	@override String rollEncounterHint({required Object dice}) => 'Что происходит? (${dice})';
	@override String get lostBanner => 'ЗАБЛУДИЛИСЬ — встречи бросаются на d6';
	@override String get foundDone => 'Нашли дорогу — снова d10';
	@override String get markFound => 'Нашли дорогу';
	@override String get lost => 'ЗАБЛУДИЛИСЬ';
	@override String get weather => 'Погода';
	@override String get hazard => 'Опасность';
	@override String get feature => 'Ориентир';
	@override String get monsterLevel => 'Уровень монстра';
	@override String get rollMonsterLevel => 'Бросить уровень монстра';
	@override String rollMonsterLevelHint({required Object environment, required Object formula}) => 'Для местности «${environment}» (${formula})';
	@override String get rollMonsterLevelDefaultHint => '1d6 + модификатор с преимуществом или помехой';
}

// Path: challenge.dialog.scenarios
class _Translations$challenge$dialog$scenarios$ru extends Translations$challenge$dialog$scenarios$en {
	_Translations$challenge$dialog$scenarios$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get elusiveCreature => 'Поймать неуловимое существо';
	@override String get natives => 'Объясниться с местными';
	@override String get martialArts => 'Показать боевое искусство или тайцзи';
}

// Path: conversation.dialog.favor
class _Translations$conversation$dialog$favor$ru extends Translations$conversation$dialog$favor$en {
	_Translations$conversation$dialog$favor$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get stronglyOpposed => 'Резко против';
	@override String get hesitant => 'Колеблется';
	@override String get neutralQuestioning => 'Нейтрально / вопрос';
	@override String get cautiousSupport => 'Осторожно за';
	@override String get stronglyInFavor => 'Горячо за';
}

// Path: details.guidance.texts
class _Translations$details$guidance$texts$ru extends Translations$details$guidance$texts$en {
	_Translations$details$guidance$texts$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$details$guidance$texts$negativeEmotion$ru negativeEmotion = _Translations$details$guidance$texts$negativeEmotion$ru._(_root);
	@override late final _Translations$details$guidance$texts$disfavorsPc$ru disfavorsPc = _Translations$details$guidance$texts$disfavorsPc$ru._(_root);
	@override late final _Translations$details$guidance$texts$disfavorsThread$ru disfavorsThread = _Translations$details$guidance$texts$disfavorsThread$ru._(_root);
	@override late final _Translations$details$guidance$texts$disfavorsNpc$ru disfavorsNpc = _Translations$details$guidance$texts$disfavorsNpc$ru._(_root);
	@override late final _Translations$details$guidance$texts$history$ru history = _Translations$details$guidance$texts$history$ru._(_root);
	@override late final _Translations$details$guidance$texts$property$ru property = _Translations$details$guidance$texts$property$ru._(_root);
	@override late final _Translations$details$guidance$texts$favorsNpc$ru favorsNpc = _Translations$details$guidance$texts$favorsNpc$ru._(_root);
	@override late final _Translations$details$guidance$texts$favorsThread$ru favorsThread = _Translations$details$guidance$texts$favorsThread$ru._(_root);
	@override late final _Translations$details$guidance$texts$favorsPc$ru favorsPc = _Translations$details$guidance$texts$favorsPc$ru._(_root);
	@override late final _Translations$details$guidance$texts$positiveEmotion$ru positiveEmotion = _Translations$details$guidance$texts$positiveEmotion$ru._(_root);
}

// Path: details.guidance.followUpRolls
class _Translations$details$guidance$followUpRolls$ru extends Translations$details$guidance$followUpRolls$en {
	_Translations$details$guidance$followUpRolls$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get thread => 'Бросьте по списку линий';
	@override String get npc => 'Бросьте по списку персонажей';
	@override String get history => 'Бросьте Прошлое (d10)';
	@override String get property => 'Бросьте Свойство (d10 + d6)';
}

// Path: details.guidance.skewNotes
class _Translations$details$guidance$skewNotes$ru extends Translations$details$guidance$skewNotes$en {
	_Translations$details$guidance$skewNotes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get emotion => 'Идеи для эмоций — в столбце «и это вызывает» таблицы Погружения.';
	@override String get history => 'Преимущество → ближе к настоящему. Помеха → дальше в прошлое.';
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

// Path: dungeon.results.twoPassTitle
class _Translations$dungeon$results$twoPassTitle$ru extends Translations$dungeon$results$twoPassTitle$en {
	_Translations$dungeon$results$twoPassTitle$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get beforeDoubles => 'Карта в два прохода (1d10@+ до 1-го дубля)';
	@override String get afterDoubles => 'Карта в два прохода (1d10@- после 1-го дубля)';
	@override String get stop => 'Карта в два прохода (2-й ДУБЛЬ — СТОП!)';
}

// Path: dungeon.dialog.status
class _Translations$dungeon$dialog$status$ru extends Translations$dungeon$dialog$status$en {
	_Translations$dungeon$dialog$status$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get twoPassAfterDoubles => '1d10@- (после 1-го дубля)';
	@override String get twoPassBeforeDoubles => '1d10@+ (до 1-го дубля)';
	@override String get entering => '1d10@- Вход (до дубля)';
	@override String get exploring => '1d10@+ Исследование (после дубля)';
}

// Path: expectationCheck.outcomes.labels
class _Translations$expectationCheck$outcomes$labels$ru extends Translations$expectationCheck$outcomes$labels$en {
	_Translations$expectationCheck$outcomes$labels$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get expectedIntensified => 'Ожидаемо (с усилением)';
	@override String get expected => 'Ожидаемо';
	@override String get nextMostExpected => 'Второе по ожидаемости';
	@override String get favorable => 'Благоприятно';
	@override String get modifiedIdea => 'Изменённая идея';
	@override String get unfavorable => 'Неблагоприятно';
	@override String get opposite => 'Наоборот';
	@override String get oppositeIntensified => 'Наоборот (с усилением)';
}

// Path: expectationCheck.outcomes.descriptions
class _Translations$expectationCheck$outcomes$descriptions$ru extends Translations$expectationCheck$outcomes$descriptions$en {
	_Translations$expectationCheck$outcomes$descriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get expectedIntensified => 'Ваше ожидание полностью верно, и даже с лихвой!';
	@override String get expected => 'Ваше ожидание верно.';
	@override String get nextMostExpected => 'Случается не первое ожидание, а второе по вероятности.';
	@override String get favorable => 'Ожидание меняется так, что это ПОМОГАЕТ вашему персонажу.';
	@override String get modifiedIdea => 'Ожидание меняют модификатор и идея ниже. Используйте их, чтобы исказить то, что вы ждали.';
	@override String get unfavorable => 'Ожидание меняется так, что это ВРЕДИТ вашему персонажу.';
	@override String get opposite => 'Случается противоположное ожиданию.';
	@override String get oppositeIntensified => 'Случается противоположное ожиданию, и даже с лихвой!';
}

// Path: expectationCheck.outcomes.npcBehavior
class _Translations$expectationCheck$outcomes$npcBehavior$ru extends Translations$expectationCheck$outcomes$npcBehavior$en {
	_Translations$expectationCheck$outcomes$npcBehavior$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get expectedIntensified => 'НИП делает ровно то, что вы ждали, и даже с лихвой!';
	@override String get expected => 'НИП делает то, что вы ждали.';
	@override String get nextMostExpected => 'НИП делает то, что вы считали вторым по вероятности.';
	@override String get favorable => 'НИП ведёт себя выгоднее для вас, чем вы ждали.';
	@override String get modifiedIdea => 'Действие НИП подсказывают модификатор и идея. Как они меняют его поведение?';
	@override String get unfavorable => 'НИП помогает меньше, чем вы ждали.';
	@override String get opposite => 'НИП делает противоположное тому, что вы ждали.';
	@override String get oppositeIntensified => 'НИП делает противоположное тому, что вы ждали, и даже с лихвой!';
}

// Path: expectationCheck.outcomes.guidance
class _Translations$expectationCheck$outcomes$guidance$ru extends Translations$expectationCheck$outcomes$guidance$en {
	_Translations$expectationCheck$outcomes$guidance$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get favorable => 'Ожидание в основном верно, но с поворотом в вашу пользу.';
	@override String get unfavorable => 'Ожидание в основном верно, но с поворотом, который создаёт трудности.';
	@override String get modifiedIdea => 'Что-то неожиданное. Пусть эти слова подскажут, как исказится ожидание.';
}

// Path: expectationCheck.dialog.chips
class _Translations$expectationCheck$dialog$chips$ru extends Translations$expectationCheck$dialog$chips$en {
	_Translations$expectationCheck$dialog$chips$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get expectedIntensified => 'Ожидаемо!';
	@override String get expected => 'Ожидаемо';
	@override String get nextMost => 'Второе';
	@override String get favorable => 'Благоприятно*';
	@override String get unfavorable => 'Неблагоприятно*';
	@override String get modifiedIdea => 'Мод+идея*';
	@override String get opposite => 'Наоборот';
	@override String get oppositeIntensified => 'Наоборот!';
}

// Path: expectationCheck.dialog.tooltips
class _Translations$expectationCheck$dialog$tooltips$ru extends Translations$expectationCheck$dialog$tooltips$en {
	_Translations$expectationCheck$dialog$tooltips$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get favorable => 'ПОМОГАЕТ положению персонажа.\nСпросите: какое изменение ему на пользу?';
	@override String get unfavorable => 'ВРЕДИТ положению персонажа.\nСпросите: какое изменение работает против него?';
	@override String get modifiedIdea => 'Исказите ожидание с помощью\nавтоматически выпавших модификатора и идеи.';
}

// Path: fateCheck.outcomes.labels
class _Translations$fateCheck$outcomes$labels$ru extends Translations$fateCheck$outcomes$labels$en {
	_Translations$fateCheck$outcomes$labels$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get noAnd => 'Нет, и…';
	@override String get noBecause => 'Нет, потому что…';
	@override String get no => 'Нет';
	@override String get noBut => 'Нет, но…';
	@override String get unfavorable => 'Неблагоприятно';
	@override String get favorable => 'Благоприятно';
	@override String get yesBut => 'Да, но…';
	@override String get yes => 'Да';
	@override String get yesBecause => 'Да, потому что…';
	@override String get yesAnd => 'Да, и…';
}

// Path: fateCheck.outcomes.descriptions
class _Translations$fateCheck$outcomes$descriptions$ru extends Translations$fateCheck$outcomes$descriptions$en {
	_Translations$fateCheck$outcomes$descriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get noAnd => 'Твёрдое «нет» — и ещё одно неприятное последствие';
	@override String get noBecause => 'Нет — узнайте ПОЧЕМУ, а интенсивность подскажет вес причины';
	@override String get no => 'Простое «нет» (режимы «вероятно» и «маловероятно»)';
	@override String get noBut => 'Нет — но есть и светлая сторона';
	@override String get unfavorable => 'Ответ — тот исход, который сильнее всего НАВРЕДИТ вашему персонажу в этой ситуации';
	@override String get favorable => 'Ответ — тот исход, который сильнее всего ПОМОЖЕТ вашему персонажу в этой ситуации';
	@override String get yesBut => 'Да — но с осложнением';
	@override String get yes => 'Простое «да» (режимы «вероятно» и «маловероятно»)';
	@override String get yesBecause => 'Да — узнайте ПОЧЕМУ, а интенсивность подскажет вес причины';
	@override String get yesAnd => 'Твёрдое «да» — и ещё одна выгода';
}

// Path: fateCheck.outcomes.guidance
class _Translations$fateCheck$outcomes$guidance$ru extends Translations$fateCheck$outcomes$guidance$en {
	_Translations$fateCheck$outcomes$guidance$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get favorable => 'Вспомните текущую цель персонажа. Какой ответ поможет ему добиться своего?';
	@override String get unfavorable => 'Вспомните текущую цель персонажа. Какой ответ создаст ему больше всего трудностей?';
	@override String get yesBecause => 'Да! Теперь по интенсивности придумайте, ПОЧЕМУ. Чем выше, тем весомее причина.';
	@override String get noBecause => 'Нет. Теперь по интенсивности придумайте, ПОЧЕМУ. Чем выше, тем весомее причина.';
}

// Path: fateCheck.outcomes.examples
class _Translations$fateCheck$outcomes$examples$ru extends Translations$fateCheck$outcomes$examples$en {
	_Translations$fateCheck$outcomes$examples$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get favorable => [
		'Ищете кого-то? → «Нет, народу мало» (его легко заметить)',
		'Хотите спрятаться? → «Да, людно» (проще затеряться)',
	];
	@override List<String> get unfavorable => [
		'Ищете кого-то? → «Да, людно» (его трудно найти)',
		'Хотите спрятаться? → «Нет, народу мало» (вы на виду)',
	];
	@override List<String> get yesBecause => [
		'Малая (1–2): «Да, людно как никогда — празднуют день рождения»',
		'Большая (5–6): «Да, яблоку негде упасть — играют знаменитые музыканты!»',
	];
	@override List<String> get noBecause => [
		'Малая (1–2): «Нет, тише обычного — сонный полдень»',
		'Большая (5–6): «Нет, ни души — все сбежали из города»',
	];
}

// Path: fateCheck.triggers.labels
class _Translations$fateCheck$triggers$labels$ru extends Translations$fateCheck$triggers$labels$en {
	_Translations$fateCheck$triggers$labels$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get randomEvent => 'Случайное событие!';
	@override String get invalidAssumption => 'Неверное допущение!';
}

// Path: fateCheck.triggers.descriptions
class _Translations$fateCheck$triggers$descriptions$ru extends Translations$fateCheck$triggers$descriptions$en {
	_Translations$fateCheck$triggers$descriptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get randomEvent => 'Происходит что-то неожиданное. Случайное событие уже выброшено — смотрите ниже.';
	@override String get invalidAssumption => 'Ваш вопрос опирался на ложное допущение. Пересмотрите то, что считали правдой.';
}

// Path: fateCheck.dialog.reference
class _Translations$fateCheck$dialog$reference$ru extends Translations$fateCheck$dialog$reference$en {
	_Translations$fateCheck$dialog$reference$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get yesAnd => 'Да, и';
	@override String get yesBecause => 'Да, потому что*';
	@override String get yesBut => 'Да, но';
	@override String get favorable => 'Благоприятно*';
	@override String get randomEvent => 'Случайное событие';
	@override String get invalid => 'Неверное допущение*';
	@override String get unfavorable => 'Неблагоприятно*';
	@override String get noBut => 'Нет, но';
	@override String get noBecause => 'Нет, потому что*';
	@override String get noAnd => 'Нет, и';
}

// Path: fateCheck.dialog.tooltips
class _Translations$fateCheck$dialog$tooltips$ru extends Translations$fateCheck$dialog$tooltips$en {
	_Translations$fateCheck$dialog$tooltips$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get because => 'Интенсивность задаёт вес причины';
	@override String get favorable => 'Ответ = то, что ПОМОЖЕТ персонажу';
	@override String get invalid => 'В вопросе есть ложное допущение';
	@override String get unfavorable => 'Ответ = то, что НАВРЕДИТ персонажу';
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

// Path: ironsworn.results.answers
class _Translations$ironsworn$results$answers$ru extends Translations$ironsworn$results$answers$en {
	_Translations$ironsworn$results$answers$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get yes => 'Да';
	@override String get no => 'Нет';
	@override String get extremeYes => 'Да! (крайний исход/поворот)';
	@override String get extremeNo => 'Нет! (крайний исход/поворот)';
}

// Path: ironsworn.dialog.rollKinds
class _Translations$ironsworn$dialog$rollKinds$ru extends Translations$ironsworn$dialog$rollKinds$en {
	_Translations$ironsworn$dialog$rollKinds$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get action => 'Действие';
	@override String get progress => 'Прогресс';
	@override String get oracle => 'Оракул';
	@override String get yesNo => 'Да/Нет';
	@override String get cursed => 'Проклятый';
}

// Path: ironsworn.dialog.rollKindHints
class _Translations$ironsworn$dialog$rollKindHints$ru extends Translations$ironsworn$dialog$rollKindHints$en {
	_Translations$ironsworn$dialog$rollKindHints$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get action => '1d6 + атрибут против 2d10';
	@override String get progress => 'Прогресс против 2d10';
	@override String get oracle => 'Таблицы d6/d20/d100';
	@override String get yesNo => 'Задать вопрос оракулу';
	@override String get cursed => 'd10 из Sundered Isles';
}

// Path: ironsworn.dialog.oracleDice
class _Translations$ironsworn$dialog$oracleDice$ru extends Translations$ironsworn$dialog$oracleDice$en {
	_Translations$ironsworn$dialog$oracleDice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get d6 => 'Простые оракулы';
	@override String get d20 => 'Оракулы персонажей';
	@override String get d100 => 'Стандартные оракулы';
}

// Path: ironsworn.dialog.preview
class _Translations$ironsworn$dialog$preview$ru extends Translations$ironsworn$dialog$preview$en {
	_Translations$ironsworn$dialog$preview$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String action({required Object dice}) => '${dice} против 2d10';
	@override String actionWithMomentum({required Object dice, required Object momentum}) => '${dice} против 2d10 (И:${momentum})';
	@override String progress({required Object progress}) => '${progress} против 2d10';
	@override String yesNo({required Object odds}) => 'd100 ${odds}';
	@override String get cursed => 'd100 + проклятый d10';
}

// Path: nextScene.alterExamples.alterAdd
class _Translations$nextScene$alterExamples$alterAdd$ru extends Translations$nextScene$alterExamples$alterAdd$en {
	_Translations$nextScene$alterExamples$alterAdd$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$nextScene$alterExamples$alterAdd$ally$ru ally = _Translations$nextScene$alterExamples$alterAdd$ally$ru._(_root);
	@override late final _Translations$nextScene$alterExamples$alterAdd$enemy$ru enemy = _Translations$nextScene$alterExamples$alterAdd$enemy$ru._(_root);
	@override late final _Translations$nextScene$alterExamples$alterAdd$environment$ru environment = _Translations$nextScene$alterExamples$alterAdd$environment$ru._(_root);
}

// Path: nextScene.alterExamples.alterRemove
class _Translations$nextScene$alterExamples$alterRemove$ru extends Translations$nextScene$alterExamples$alterRemove$en {
	_Translations$nextScene$alterExamples$alterRemove$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$nextScene$alterExamples$alterRemove$environmentArctic$ru environmentArctic = _Translations$nextScene$alterExamples$alterRemove$environmentArctic$ru._(_root);
	@override late final _Translations$nextScene$alterExamples$alterRemove$enemy$ru enemy = _Translations$nextScene$alterExamples$alterRemove$enemy$ru._(_root);
	@override late final _Translations$nextScene$alterExamples$alterRemove$community$ru community = _Translations$nextScene$alterExamples$alterRemove$community$ru._(_root);
}

// Path: nextScene.dialog.exampleTypes
class _Translations$nextScene$dialog$exampleTypes$ru extends Translations$nextScene$dialog$exampleTypes$en {
	_Translations$nextScene$dialog$exampleTypes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Обычн.';
	@override String get alterAdd => 'Изм.+';
	@override String get alterRemove => 'Изм.−';
	@override String get interruptFavorable => 'Пр. (+)';
	@override String get interruptUnfavorable => 'Пр. (−)';
}

// Path: nextScene.dialog.exampleResults
class _Translations$nextScene$dialog$exampleResults$ru extends Translations$nextScene$dialog$exampleResults$en {
	_Translations$nextScene$dialog$exampleResults$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Просыпается, как и ждал.';
	@override String get alterAdd => '«Союзник» → в дверь стучит друг.';
	@override String get alterRemove => '«Арктика» → жара, лавки закрыты.';
	@override String get interruptFavorable => '«Подкрепление» → шериф ловит вора.';
	@override String get interruptUnfavorable => '«Битва» → приходит убийца!';
}

// Path: npcAction.dialog.modes
class _Translations$npcAction$dialog$modes$ru extends Translations$npcAction$dialog$modes$en {
	_Translations$npcAction$dialog$modes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get passive => 'пассивно';
	@override String get active => 'активно';
	@override String get defensive => 'оборона';
	@override String get offensive => 'наступление';
}

// Path: randomEvent.actionHints.advanceTime
class _Translations$randomEvent$actionHints$advanceTime$ru extends Translations$randomEvent$actionHints$advanceTime$en {
	_Translations$randomEvent$actionHints$advanceTime$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get weather => 'Обновить условия';
	@override String get news => 'Если в поселении';
}

// Path: randomEvent.actionHints.closeThread
class _Translations$randomEvent$actionHints$closeThread$ru extends Translations$randomEvent$actionHints$closeThread$en {
	_Translations$randomEvent$actionHints$closeThread$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get threadList => 'Какая линия закончилась';
	@override String get discoverMeaning => 'Почему она закончилась?';
}

// Path: randomEvent.actionHints.convergeThread
class _Translations$randomEvent$actionHints$convergeThread$ru extends Translations$randomEvent$actionHints$convergeThread$en {
	_Translations$randomEvent$actionHints$convergeThread$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get threadList => 'Какая линия сближается';
	@override String get discoverMeaning => 'Как они связаны?';
}

// Path: randomEvent.actionHints.divergeThread
class _Translations$randomEvent$actionHints$divergeThread$ru extends Translations$randomEvent$actionHints$divergeThread$en {
	_Translations$randomEvent$actionHints$divergeThread$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get threadList => 'От какой линии уходите';
	@override String get discoverMeaning => 'Что вызвало разрыв?';
}

// Path: randomEvent.actionHints.immersion
class _Translations$randomEvent$actionHints$immersion$ru extends Translations$randomEvent$actionHints$immersion$en {
	_Translations$randomEvent$actionHints$immersion$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get immersion => 'Ощущение';
}

// Path: randomEvent.actionHints.keyedEvent
class _Translations$randomEvent$actionHints$keyedEvent$ru extends Translations$randomEvent$actionHints$keyedEvent$en {
	_Translations$randomEvent$actionHints$keyedEvent$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get keyedEventList => 'Ваши заготовленные события';
	@override String get plotPoint => 'Если заготовок нет';
}

// Path: randomEvent.actionHints.newCharacter
class _Translations$randomEvent$actionHints$newCharacter$ru extends Translations$randomEvent$actionHints$newCharacter$en {
	_Translations$randomEvent$actionHints$newCharacter$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get npc => 'Бросить по таблицам НИП';
	@override String get name => 'Бросить 3d20';
}

// Path: randomEvent.actionHints.npcAction
class _Translations$randomEvent$actionHints$npcAction$ru extends Translations$randomEvent$actionHints$npcAction$en {
	_Translations$randomEvent$actionHints$npcAction$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get characterList => 'Какой НИП действует';
	@override String get npcAction => 'Что он делает';
	@override String get companion => 'Если НИП нет рядом';
}

// Path: randomEvent.actionHints.remoteEvent
class _Translations$randomEvent$actionHints$remoteEvent$ru extends Translations$randomEvent$actionHints$remoteEvent$en {
	_Translations$randomEvent$actionHints$remoteEvent$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get locationList => 'Где это происходит';
	@override String get locationGrid => 'Если списка нет';
	@override String get discoverMeaning => 'Что там случилось?';
}

// Path: settlement.results.detailTitles
class _Translations$settlement$results$detailTitles$ru extends Translations$settlement$results$detailTitles$en {
	_Translations$settlement$results$detailTitles$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get establishment => 'Заведение в поселении';
	@override String get artisan => 'Ремесленник в поселении';
	@override String get news => 'Новости поселения';
}

// Path: treasure.tables.trinket
class _Translations$treasure$tables$trinket$ru extends Translations$treasure$tables$trinket$en {
	_Translations$treasure$tables$trinket$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get qualities => [
		'Сломанный',
		'Повреждённый',
		'Потёртый',
		'Простой',
		'Превосходный',
		'Магический',
	];
	@override List<String> get materials => [
		'деревянный',
		'костяной',
		'кожаный',
		'серебряный',
		'золотой',
		'самоцветный',
	];
	@override List<String> get types => [
		'игровой набор',
		'флакон',
		'музыкальный инструмент',
		'амулет',
		'инструмент',
		'ключ',
	];
}

// Path: treasure.tables.treasure
class _Translations$treasure$tables$treasure$ru extends Translations$treasure$tables$treasure$en {
	_Translations$treasure$tables$treasure$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get qualities => [
		'в пыли',
		'потёртого вида',
		'крепкой работы',
		'тонкой работы',
		'с иголочки',
		'с богатой отделкой',
	];
	@override List<String> get containers => [
		'Нет',
		'Кошель',
		'Ларец',
		'Ранец',
		'Ящик',
		'Сундук',
	];
	@override List<String> get contents => [
		'еда',
		'произведения искусства',
		'купчая',
		'серебряные монеты',
		'золотые монеты',
		'самоцветы',
	];
}

// Path: treasure.tables.document
class _Translations$treasure$tables$document$ru extends Translations$treasure$tables$document$en {
	_Translations$treasure$tables$document$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get types => [
		'Песня',
		'Картина',
		'Письмо/записка',
		'Свиток',
		'Дневник',
		'Книга',
	];
	@override List<String> get contents => [
		'непристойность',
		'обыденность',
		'карта',
		'пророчество',
		'тайное знание',
		'запретное знание',
	];
	@override List<String> get subjects => [
		'религия',
		'искусство',
		'наука',
		'существа',
		'история',
		'магия',
	];
}

// Path: treasure.tables.accessory
class _Translations$treasure$tables$accessory$ru extends Translations$treasure$tables$accessory$en {
	_Translations$treasure$tables$accessory$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get qualities => [
		'Испорченный',
		'Грубый',
		'Простой',
		'Изящный',
		'Искусный',
		'Магический',
	];
	@override List<String> get materials => [
		'деревянный',
		'костяной',
		'кожаный',
		'серебряный',
		'золотой',
		'самоцветный',
	];
	@override List<String> get types => [
		'венец',
		'знак отличия',
		'ушной обруч',
		'браслет',
		'кулон',
		'перстень',
	];
}

// Path: treasure.tables.weapon
class _Translations$treasure$tables$weapon$ru extends Translations$treasure$tables$weapon$en {
	_Translations$treasure$tables$weapon$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get qualities => [
		'Сломанный',
		'Самодельный',
		'Грубый',
		'Простой',
		'Боевой',
		'Мастерский',
	];
	@override List<String> get materials => [
		'деревянный',
		'костяной',
		'стальной',
		'серебряный',
		'мифриловый',
		'адамантиновый',
	];
	@override List<String> get types => [
		'топор/молот',
		'бердыш/протазан',
		'меч/кинжал',
		'посох/жезл',
		'лук',
		'экзотический образец',
	];
}

// Path: treasure.tables.armor
class _Translations$treasure$tables$armor$ru extends Translations$treasure$tables$armor$en {
	_Translations$treasure$tables$armor$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get qualities => [
		'Сломанный',
		'Грубый',
		'Топорный',
		'Простой',
		'Боевой',
		'Мастерский',
	];
	@override List<String> get materials => [
		'тканевый',
		'кожаный',
		'костяной',
		'стальной',
		'мифриловый',
		'адамантиновый',
	];
	@override List<String> get types => [
		'шлем',
		'нагрудник',
		'наруч',
		'наголенник',
		'щит',
		'полный доспех',
	];
}

// Path: wilderness.display.followUpHint
class _Translations$wilderness$display$followUpHint$ru extends Translations$wilderness$display$followUpHint$en {
	_Translations$wilderness$display$followUpHint$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get monster => 'Бросьте встречу с монстром';
	@override String get naturalHazard => 'Бросьте природную опасность';
	@override String get weather => 'Бросьте погоду';
	@override String get challenge => 'Бросьте испытание';
	@override String get dungeon => 'Бросьте подземелье';
	@override String get feature => 'Бросьте ориентир';
	@override String get other => 'Бросьте, чтобы узнать подробности';
}

// Path: details.guidance.texts.negativeEmotion
class _Translations$details$guidance$texts$negativeEmotion$ru extends Translations$details$guidance$texts$negativeEmotion$en with DetailGuidanceText {
	_Translations$details$guidance$texts$negativeEmotion$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'Эта «вещь» должна вызвать у вашего персонажа негативную эмоцию.';
	@override String get prompt => 'Какую негативную эмоцию она вызывает?';
	@override List<String> get examples => [
		'Зазубренный, ржавый, окровавленный меч → отвращение',
		'Письмо со знакомой восковой печатью → страх',
		'Пустая комната, где кто-то должен быть → тревога',
	];
}

// Path: details.guidance.texts.disfavorsPc
class _Translations$details$guidance$texts$disfavorsPc$ru extends Translations$details$guidance$texts$disfavorsPc$en with DetailGuidanceText {
	_Translations$details$guidance$texts$disfavorsPc$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'Что бы это ни было, оно работает против вашего персонажа.';
	@override String get prompt => 'Чем это вредит вам или мешает?';
	@override List<String> get examples => [
		'Гриб с ядовитыми спорами',
		'Дверь, запертая с той стороны',
		'Свидетель, который видел вас на месте',
	];
}

// Path: details.guidance.texts.disfavorsThread
class _Translations$details$guidance$texts$disfavorsThread$ru extends Translations$details$guidance$texts$disfavorsThread$en with DetailGuidanceText {
	_Translations$details$guidance$texts$disfavorsThread$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'У этой «вещи» есть деталь, которая мешает одной из ваших активных линий или квестов.';
	@override String get prompt => 'Какой линии это мешает? Как?';
	@override List<String> get examples => [
		'Из письма ясно, что враг уже сбежал',
		'Нужный ключ сгорел при пожаре',
		'Ваш связной перешёл на другую сторону',
	];
}

// Path: details.guidance.texts.disfavorsNpc
class _Translations$details$guidance$texts$disfavorsNpc$ru extends Translations$details$guidance$texts$disfavorsNpc$en with DetailGuidanceText {
	_Translations$details$guidance$texts$disfavorsNpc$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'У этой «вещи» есть деталь, которая вредит НИП из вашего списка персонажей.';
	@override String get prompt => 'Какому НИП это вредит? Как?';
	@override List<String> get examples => [
		'Осложнение, выгодное вашему сопернику',
		'Новость, которая угрожает положению союзника',
		'Предмет, который раскрывает тайну НИП',
	];
}

// Path: details.guidance.texts.history
class _Translations$details$guidance$texts$history$ru extends Translations$details$guidance$texts$history$en with DetailGuidanceText {
	_Translations$details$guidance$texts$history$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'Эта «вещь» связана с чем-то из прошлого. Бросьте по таблице Прошлого.';
	@override String get prompt => 'С каким прошлым событием это связано?';
	@override List<String> get examples => [
		'Этот символ уже был в одной из прошлых сцен',
		'Вы узнаёте это по своей предыстории',
		'Это связано с более ранней линией',
	];
}

// Path: details.guidance.texts.property
class _Translations$details$guidance$texts$property$ru extends Translations$details$guidance$texts$property$en with DetailGuidanceText {
	_Translations$details$guidance$texts$property$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'У этой «вещи» есть заметные свойства. Бросьте по таблице Свойств.';
	@override String get prompt => 'Какие у неё свойства?';
	@override List<String> get examples => [
		'Изучите Возраст, Прочность, Ценность предмета…',
		'Определите Стиль, Силу, Редкость НИП…',
		'Опишите Размер, Качество, Узнаваемость места…',
	];
}

// Path: details.guidance.texts.favorsNpc
class _Translations$details$guidance$texts$favorsNpc$ru extends Translations$details$guidance$texts$favorsNpc$en with DetailGuidanceText {
	_Translations$details$guidance$texts$favorsNpc$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'У этой «вещи» есть деталь, которая помогает НИП из вашего списка персонажей.';
	@override String get prompt => 'Какому НИП это помогает? Как?';
	@override List<String> get examples => [
		'Сведения, которые обеляют имя союзника',
		'Ресурсы, которые укрепляют положение друга',
		'Событие, которое приближает чью-то цель',
	];
}

// Path: details.guidance.texts.favorsThread
class _Translations$details$guidance$texts$favorsThread$ru extends Translations$details$guidance$texts$favorsThread$en with DetailGuidanceText {
	_Translations$details$guidance$texts$favorsThread$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'У этой «вещи» есть деталь, которая продвигает одну из ваших активных линий или квестов.';
	@override String get prompt => 'Какую линию это продвигает? Как?';
	@override List<String> get examples => [
		'Письмо с подсказкой, где искать врага',
		'Карта с тайным входом',
		'Улика, которая подтверждает ваши подозрения',
	];
}

// Path: details.guidance.texts.favorsPc
class _Translations$details$guidance$texts$favorsPc$ru extends Translations$details$guidance$texts$favorsPc$en with DetailGuidanceText {
	_Translations$details$guidance$texts$favorsPc$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'Что бы это ни было, оно идёт на пользу вашему персонажу.';
	@override String get prompt => 'Чем это помогает вам?';
	@override List<String> get examples => [
		'Тайный ход, через который можно сбежать',
		'Документ, который доказывает вашу невиновность',
		'Зелье — ровно то, что было нужно',
	];
}

// Path: details.guidance.texts.positiveEmotion
class _Translations$details$guidance$texts$positiveEmotion$ru extends Translations$details$guidance$texts$positiveEmotion$en with DetailGuidanceText {
	_Translations$details$guidance$texts$positiveEmotion$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get description => 'Эта «вещь» должна вызвать у вашего персонажа позитивную эмоцию.';
	@override String get prompt => 'Какую позитивную эмоцию она вызывает?';
	@override List<String> get examples => [
		'Знакомый герб на щите → облегчение, узнавание',
		'Тайник с припасами → радость, надежда',
		'Записка от старого друга → тепло, ностальгия',
	];
}

// Path: nextScene.alterExamples.alterAdd.ally
class _Translations$nextScene$alterExamples$alterAdd$ally$ru extends Translations$nextScene$alterExamples$alterAdd$ally$en {
	_Translations$nextScene$alterExamples$alterAdd$ally$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Союзник';
	@override String get text => 'Неожиданно появляется друг';
}

// Path: nextScene.alterExamples.alterAdd.enemy
class _Translations$nextScene$alterExamples$alterAdd$enemy$ru extends Translations$nextScene$alterExamples$alterAdd$enemy$en {
	_Translations$nextScene$alterExamples$alterAdd$enemy$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Враг';
	@override String get text => 'В сцене появляется соперник';
}

// Path: nextScene.alterExamples.alterAdd.environment
class _Translations$nextScene$alterExamples$alterAdd$environment$ru extends Translations$nextScene$alterExamples$alterAdd$environment$en {
	_Translations$nextScene$alterExamples$alterAdd$environment$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Местность';
	@override String get text => 'Погода или рельеф начинают играть роль';
}

// Path: nextScene.alterExamples.alterRemove.environmentArctic
class _Translations$nextScene$alterExamples$alterRemove$environmentArctic$ru extends Translations$nextScene$alterExamples$alterRemove$environmentArctic$en {
	_Translations$nextScene$alterExamples$alterRemove$environmentArctic$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Местность → Арктика';
	@override String get text => 'Утро выдалось жарким: вместо снега ясное небо';
}

// Path: nextScene.alterExamples.alterRemove.enemy
class _Translations$nextScene$alterExamples$alterRemove$enemy$ru extends Translations$nextScene$alterExamples$alterRemove$enemy$en {
	_Translations$nextScene$alterExamples$alterRemove$enemy$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Враг';
	@override String get text => 'Вашего врага нет на месте, или он отвлёкся';
}

// Path: nextScene.alterExamples.alterRemove.community
class _Translations$nextScene$alterExamples$alterRemove$community$ru extends Translations$nextScene$alterExamples$alterRemove$community$en {
	_Translations$nextScene$alterExamples$alterRemove$community$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get focus => 'Община';
	@override String get text => 'Привычной толпы нет';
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
			'challenge.physicalSkills.0' => 'Медицина',
			'challenge.physicalSkills.1' => 'Выживание',
			'challenge.physicalSkills.2' => 'Уход за животными',
			'challenge.physicalSkills.3' => 'Выступление',
			'challenge.physicalSkills.4' => 'Запугивание',
			'challenge.physicalSkills.5' => 'Внимательность',
			'challenge.physicalSkills.6' => 'Ловкость рук',
			'challenge.physicalSkills.7' => 'Скрытность',
			'challenge.physicalSkills.8' => 'Акробатика',
			'challenge.physicalSkills.9' => 'Атлетика',
			'challenge.mentalSkills.0' => 'Инструменты',
			'challenge.mentalSkills.1' => 'Природа',
			'challenge.mentalSkills.2' => 'Анализ',
			'challenge.mentalSkills.3' => 'Убеждение',
			'challenge.mentalSkills.4' => 'Обман',
			'challenge.mentalSkills.5' => 'Языки',
			'challenge.mentalSkills.6' => 'Религия',
			'challenge.mentalSkills.7' => 'Магия',
			'challenge.mentalSkills.8' => 'История',
			'challenge.mentalSkills.9' => 'Проницательность',
			'challenge.types.physical' => 'Физическое',
			'challenge.types.mental' => 'Умственное',
			'challenge.dcMethods.random' => 'Случайная',
			'challenge.dcMethods.easy' => 'Лёгкая',
			'challenge.dcMethods.hard' => 'Трудная',
			'challenge.dcMethods.balanced' => 'Средняя',
			'challenge.chances.veryUnlikely' => 'Почти невероятно',
			'challenge.chances.unlikely' => 'Маловероятно',
			'challenge.chances.possible' => 'Возможно',
			'challenge.chances.evenOdds' => '50 на 50',
			'challenge.chances.likely' => 'Вероятно',
			'challenge.chances.veryLikely' => 'Очень вероятно',
			'challenge.chances.almostCertain' => 'Почти наверняка',
			'challenge.results.fullTitle' => 'Испытание',
			'challenge.results.dcTitle' => 'DC',
			'challenge.results.quickDcTitle' => 'Быстрая DC',
			'challenge.results.physicalTitle' => 'Физическое испытание',
			'challenge.results.mentalTitle' => 'Умственное испытание',
			'challenge.results.percentTitle' => 'Шанс в %',
			'challenge.results.dc' => ({required Object dc}) => 'DC ${dc}',
			'challenge.results.dcMethod' => ({required Object method, required Object dice}) => '${method} (${dice})',
			'challenge.results.dcWithMethod' => ({required Object dc, required Object method}) => 'DC ${dc} (${method})',
			'challenge.results.skill' => ({required Object skill, required Object dc}) => '${skill} (DC ${dc})',
			'challenge.results.full' => ({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} (DC ${physicalDc}) ИЛИ ${mental} (DC ${mentalDc})',
			'challenge.results.percentRange' => ({required Object min, required Object max}) => '${min}–${max}%',
			'challenge.display.roll' => ({required Object roll}) => 'Бросок: ${roll}',
			'challenge.display.method' => ({required Object method}) => '(${method})',
			'challenge.dialog.title' => 'Испытание',
			'challenge.dialog.procedureTitle' => 'Как проводить испытание',
			'challenge.dialog.procedure' => '1. Бросьте физическое и умственное испытание с DC\n2. Придумайте ситуацию, где уместны оба\n3. Выберите ОДИН путь — достаточно пройти один!\n4. Провал — Плата за провал (может закрыть другой путь)',
			'challenge.dialog.fullChallenge' => 'Полное испытание',
			'challenge.dialog.fullChallengeHint' => '1 физическое + 1 умственное, у каждого своя DC:',
			'challenge.dialog.randomDcs' => 'Случайные DC',
			'challenge.dialog.randomDcsHint' => '1d10 на каждую',
			'challenge.dialog.easyDcs' => 'Лёгкие DC',
			'challenge.dialog.easyDcsHint' => 'преимущество',
			'challenge.dialog.hardDcs' => 'Трудные DC',
			'challenge.dialog.hardDcsHint' => 'помеха',
			'challenge.dialog.dcMethods' => 'Способы DC',
			'challenge.dialog.dcMethodsHint' => '5 способов получить DC:',
			'challenge.dialog.quickDc' => 'Быстрая DC',
			'challenge.dialog.randomDc' => 'Случайная DC',
			'challenge.dialog.balancedDc' => 'Средняя DC',
			'challenge.dialog.balancedDcHint' => '1d100, колокол',
			'challenge.dialog.easyDc' => 'Лёгкая DC',
			'challenge.dialog.hardDc' => 'Трудная DC',
			'challenge.dialog.middleDcs' => 'средние DC',
			'challenge.dialog.lowerDc' => 'DC пониже',
			'challenge.dialog.higherDc' => 'DC повыше',
			'challenge.dialog.individualSkills' => 'Отдельные навыки',
			'challenge.dialog.skillsHint' => ({required Object first, required Object second, required Object third}) => '${first}, ${second}, ${third}…',
			'challenge.dialog.examples' => 'Примеры',
			'challenge.dialog.example' => ({required InlineSpan physical, required InlineSpan mental, required InlineSpan scenario}) => TextSpan(children: [ physical, const TextSpan(text: ' или '), mental, const TextSpan(text: ' — '), scenario, ]), 
			'challenge.dialog.scenarios.elusiveCreature' => 'Поймать неуловимое существо',
			'challenge.dialog.scenarios.natives' => 'Объясниться с местными',
			'challenge.dialog.scenarios.martialArts' => 'Показать боевое искусство или тайцзи',
			'common.cancel' => 'Отмена',
			'common.close' => 'Закрыть',
			'common.retry' => 'Повторить',
			'common.clear' => 'Очистить',
			'common.create' => 'Создать',
			'common.switchTo' => 'Перейти',
			'common.languageName' => 'Русский',
			'common.language' => 'Язык',
			'common.languageSaveFailed' => 'Не удалось сохранить язык. Попробуйте ещё раз.',
			'common.systemLanguage' => 'Как в системе',
			'common.relativeTime.justNow' => 'Только что',
			'common.relativeTime.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} мин назад', few: '${n} мин назад', many: '${n} мин назад', other: '${n} мин назад', ), 
			'common.relativeTime.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} ч назад', few: '${n} ч назад', many: '${n} ч назад', other: '${n} ч назад', ), 
			'common.relativeTime.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} дн. назад', few: '${n} дн. назад', many: '${n} дн. назад', other: '${n} дн. назад', ), 
			'common.dateAtTime' => ({required Object date, required Object time}) => '${date} в ${time}',
			'conversation.informationTypes.0' => 'Связь с ПИ',
			'conversation.informationTypes.1' => 'Связь с антагонистом',
			'conversation.informationTypes.2' => 'Связь с НИП',
			'conversation.informationTypes.3' => 'Денежная выгода',
			'conversation.informationTypes.4' => 'Денежная потеря',
			'conversation.informationTypes.5' => 'Рост влияния',
			'conversation.informationTypes.6' => 'Потеря влияния',
			'conversation.informationTypes.7' => 'Упущенная возможность',
			'conversation.informationTypes.8' => 'Материальная выгода',
			'conversation.informationTypes.9' => 'Материальная потеря',
			'conversation.informationTypes.10' => 'Прояснение ума',
			'conversation.informationTypes.11' => 'Помрачение ума',
			'conversation.informationTypes.12' => 'Перемена к худшему',
			'conversation.informationTypes.13' => 'Телесная сила',
			'conversation.informationTypes.14' => 'Телесный урон',
			'conversation.informationTypes.15' => 'Перемена к лучшему',
			'conversation.informationTypes.16' => 'Важное озарение',
			'conversation.informationTypes.17' => 'Духовный подъём',
			'conversation.informationTypes.18' => 'Духовный упадок',
			'conversation.informationTypes.19' => 'Новая возможность',
			'conversation.informationTypes.20' => 'Изменение',
			'conversation.informationTypes.21' => 'Засада',
			'conversation.informationTypes.22' => 'Душевный подъём',
			'conversation.informationTypes.23' => 'Душевная рана',
			'conversation.informationTypes.24' => 'Сведения о прошлом',
			'conversation.informationTypes.25' => 'Плохие вести',
			'conversation.informationTypes.26' => 'Хорошие вести',
			'conversation.informationTypes.27' => 'Обретение способности',
			'conversation.informationTypes.28' => 'Обретение власти',
			'conversation.informationTypes.29' => 'Истинная личность',
			'conversation.informationTypes.30' => 'Местонахождение',
			'conversation.informationTypes.31' => 'Утрата способности',
			'conversation.informationTypes.32' => 'Утрата власти',
			'conversation.informationTypes.33' => 'Правда — полная противоположность тому, что думали ПИ',
			'conversation.informationTopics.0' => 'любимый НИП',
			'conversation.informationTopics.1' => 'благодетель ПИ',
			'conversation.informationTopics.2' => 'воинственный НИП',
			'conversation.informationTopics.3' => 'опасное для ПИ место',
			'conversation.informationTopics.4' => 'презираемый НИП',
			'conversation.informationTopics.5' => 'далёкое место',
			'conversation.informationTopics.6' => 'группа, которая поддерживает ПИ',
			'conversation.informationTopics.7' => 'главный антагонист',
			'conversation.informationTopics.8' => 'артефакт, нужный для исполнения клятвы',
			'conversation.informationTopics.9' => 'предмет, без которого не исполнить клятву',
			'conversation.informationTopics.10' => 'человек с важными сведениями о побочном квесте',
			'conversation.informationTopics.11' => 'человек с важными сведениями о важной линии',
			'conversation.informationTopics.12' => 'прежде неизвестный персонаж, связанный с сюжетом',
			'conversation.informationTopics.13' => 'безопасное для ПИ место',
			'conversation.informationTopics.14' => 'тайное логово врага',
			'conversation.informationTopics.15' => 'один из ПИ',
			'conversation.informationTopics.16' => 'особое положение главного антагониста',
			'conversation.informationTopics.17' => 'особое положение ПИ',
			'conversation.informationTopics.18' => 'особое положение НИП',
			'conversation.informationTopics.19' => 'предатель среди союзников ПИ',
			'conversation.informationTopics.20' => 'вражеский вожак',
			'conversation.informationTopics.21' => 'вражеский слуга',
			'conversation.informationTopics.22' => 'вражеский шпион',
			'conversation.informationTopics.23' => 'вражеская твердыня',
			'conversation.informationTopics.24' => 'бывший враг, ставший союзником',
			'conversation.informationTopics.25' => 'нынешний план врага',
			'conversation.informationTopics.26' => 'будущий план врага',
			'conversation.informationTopics.27' => 'важная линия',
			'conversation.informationTopics.28' => 'враждебная группа, но не главный антагонист',
			'conversation.informationTopics.29' => 'нынешнее место действия',
			'conversation.informationTopics.30' => 'ближайшая цель',
			'conversation.informationTopics.31' => 'все ПИ вместе',
			'conversation.informationTopics.32' => 'дорога или путь к следующей локации',
			'conversation.informationTopics.33' => 'основополагающая истина мира',
			'conversation.informationLine' => ({required Object type, required Object topic}) => '${type}: ${topic}',
			'conversation.companionResponses.0' => 'Ты шутишь, если думаешь, что я на это пойду.',
			'conversation.companionResponses.1' => 'Я отказываюсь участвовать в этом плане.',
			'conversation.companionResponses.2' => 'Это не сработает, потому что… Должен быть способ получше.',
			'conversation.companionResponses.3' => 'Ни за что, это слишком…',
			'conversation.companionResponses.4' => 'Какая нам польза от…?',
			'conversation.companionResponses.5' => 'Мне не нравится эта идея.',
			'conversation.companionResponses.6' => 'Нам нужно задержаться здесь и заняться…',
			'conversation.companionResponses.7' => 'А ты не думаешь, что есть риск…?',
			'conversation.companionResponses.8' => 'А нам хватит… для этого?',
			'conversation.companionResponses.9' => 'Это вариант, но я бы лучше…',
			'conversation.companionResponses.10' => 'Иди вперёд. Я догоню позже.',
			'conversation.companionResponses.11' => 'Сомневаюсь, но если немного подправить…',
			'conversation.companionResponses.12' => 'По-моему, это неправильно…',
			'conversation.companionResponses.13' => 'Да, но сначала нужно…',
			'conversation.companionResponses.14' => 'Сначала надо разобраться с делами поважнее.',
			'conversation.companionResponses.15' => 'Можно рискнуть, но нужен запасной план.',
			'conversation.companionResponses.16' => 'Ладно, пойдёт, но только если подстрахуемся.',
			'conversation.companionResponses.17' => 'Я в деле, но давай не упустим последствия.',
			'conversation.companionResponses.18' => 'Не думаю, что это хорошо кончится.',
			'conversation.companionResponses.19' => 'А можно ещё и…?',
			'conversation.companionResponses.20' => 'Погоди, а если сделать ровно наоборот?',
			'conversation.companionResponses.21' => 'А если пойти совсем неожиданным путём к…?',
			'conversation.companionResponses.22' => 'У меня есть безумный план, и он может сработать…',
			'conversation.companionResponses.23' => 'Да, но давай удивим их…',
			'conversation.companionResponses.24' => 'Можно, но нужно убавить…',
			'conversation.companionResponses.25' => 'Кому это выгодно?',
			'conversation.companionResponses.26' => 'Что дальше?',
			'conversation.companionResponses.27' => 'Когда нам…?',
			'conversation.companionResponses.28' => 'Где нам…?',
			'conversation.companionResponses.29' => 'И как ты собираешься…?',
			'conversation.companionResponses.30' => 'Чего ты хочешь?',
			'conversation.companionResponses.31' => 'До тебя только сейчас дошло?',
			'conversation.companionResponses.32' => 'А как насчёт…?',
			'conversation.companionResponses.33' => 'Ха!',
			'conversation.companionResponses.34' => 'Это немного нечестно.',
			'conversation.companionResponses.35' => 'Это очень плохая идея!',
			'conversation.companionResponses.36' => 'Мне нужно кое-что тебе сказать…',
			'conversation.companionResponses.37' => 'Почему это происходит?',
			'conversation.companionResponses.38' => 'Это всё слишком для меня!',
			'conversation.companionResponses.39' => 'На помощь!',
			'conversation.companionResponses.40' => 'Берегись!',
			'conversation.companionResponses.41' => 'Идём!',
			'conversation.companionResponses.42' => 'Я хочу домой!',
			'conversation.companionResponses.43' => 'Сейчас не время!',
			'conversation.companionResponses.44' => 'Конечно, я за.',
			'conversation.companionResponses.45' => 'Звучит хорошо, я в деле.',
			'conversation.companionResponses.46' => 'Давай попробуем.',
			'conversation.companionResponses.47' => 'Давай сделаем, возражений нет.',
			'conversation.companionResponses.48' => 'Ладно, тут я с тобой.',
			'conversation.companionResponses.49' => 'Решено, вперёд!',
			'conversation.dialogTopics.0' => 'Раскрытая тайна ПИ',
			'conversation.dialogTopics.1' => 'Личная травма',
			'conversation.dialogTopics.2' => 'Недавние перемены в семье НИП',
			'conversation.dialogTopics.3' => 'Недавние перемены в собственной семье',
			'conversation.dialogTopics.4' => 'Недавнее бездействие и его последствия',
			'conversation.dialogTopics.5' => 'Важная смерть',
			'conversation.dialogTopics.6' => 'Источник богатства',
			'conversation.dialogTopics.7' => 'Определённое место',
			'conversation.dialogTopics.8' => 'Раскрытая тайна врага',
			'conversation.dialogTopics.9' => 'Что все знают о враге',
			'conversation.dialogTopics.10' => 'Текущие события',
			'conversation.dialogTopics.11' => 'Знаменитости',
			'conversation.dialogTopics.12' => 'Знаменитые места',
			'conversation.dialogTopics.13' => 'Общие сведения о краях',
			'conversation.dialogTopics.14' => 'Важные политические связи',
			'conversation.dialogTopics.15' => 'Важные связи в обществе',
			'conversation.dialogTopics.16' => 'Недавно открытые сведения',
			'conversation.dialogTopics.17' => 'Хитроумные или безумные идеи',
			'conversation.dialogTopics.18' => 'Важные предметы',
			'conversation.dialogTopics.19' => 'Легенды о подвигах',
			'conversation.dialogTopics.20' => 'Легенды о реликвиях',
			'conversation.dialogTopics.21' => 'Местные отряды',
			'conversation.dialogTopics.22' => 'Особое снаряжение ремесла или занятия',
			'conversation.dialogTopics.23' => 'Особые навыки ремесла или занятия',
			'conversation.dialogTopics.24' => 'Влиятельные люди',
			'conversation.dialogTopics.25' => 'Недавние политические перемены',
			'conversation.dialogTopics.26' => 'Слухи о встречах с Перворождёнными',
			'conversation.dialogTopics.27' => 'Слухи о прошлом ПИ',
			'conversation.dialogTopics.28' => 'Слухи о прошлом НИП',
			'conversation.dialogTopics.29' => 'Меняющиеся политические союзы',
			'conversation.dialogTopics.30' => 'Мелкая работа или побочные квесты',
			'conversation.dialogTopics.31' => 'Как добыть знания',
			'conversation.dialogTopics.32' => 'Прошлое ПИ',
			'conversation.dialogTopics.33' => 'Прошлое НИП',
			'conversation.dialogTopics.34' => 'Прошлое общины',
			'conversation.dialogTopics.35' => 'Обычаи общины',
			'conversation.dialogTopics.36' => 'Нынешняя власть',
			'conversation.dialogTopics.37' => 'Кому достаётся богатство',
			'conversation.dialogTopics.38' => 'Неудачи ПИ',
			'conversation.dialogTopics.39' => 'Неудачи НИП',
			'conversation.dialogTopics.40' => 'Будущее общины',
			'conversation.dialogTopics.41' => 'Самый ценный опыт',
			'conversation.dialogTopics.42' => 'Кратчайший путь к славе',
			'conversation.dialogTopics.43' => 'Ценность опыта',
			'conversation.dialogTopics.44' => 'Собственное прошлое',
			'conversation.dialogTopics.45' => 'Собственные неудачи',
			'conversation.dialogTopics.46' => 'Предстоящие события',
			'conversation.dialogTopics.47' => 'Полезные знакомства',
			'conversation.dialogTopics.48' => 'У кого настоящая власть',
			'conversation.dialogTopics.49' => 'Почему власть пора сменить',
			'conversation.favor.stronglyOpposed' => 'Резко против',
			'conversation.favor.hesitant' => 'Колеблется',
			'conversation.favor.neutralQuestioning' => 'Нейтрально/вопрос',
			'conversation.favor.cautiousSupport' => 'Осторожно за',
			'conversation.favor.stronglyInFavor' => 'Горячо за',
			'conversation.results.informationTitle' => 'Сведения от НИП (2d100)',
			'conversation.results.companionTitle' => 'Ответ спутника (1d100)',
			'conversation.results.companionTitleInFavor' => 'Ответ спутника (1d100@+ за)',
			'conversation.results.companionTitleOpposed' => 'Ответ спутника (1d100@- против)',
			'conversation.results.dialogTopicTitle' => 'Тема разговора (1d100)',
			'conversation.display.dialogTopic' => 'ТЕМА',
			'conversation.dialog.title' => 'Расширенный разговор с НИП',
			'conversation.dialog.sections' => 'Знание сюжета • Ответы спутника • Темы разговоров',
			'conversation.dialog.intro' => 'Замена мини-игре «Сетка диалога». НИП оживляют мир!',
			'conversation.dialog.information' => 'Сведения',
			'conversation.dialog.informationHint' => 'Бросьте 2d100 и узнайте, о чём говорит НИП. Это может быть ответ на расспросы или подслушанный разговор.',
			'conversation.dialog.rollInformation' => 'Бросить сведения',
			'conversation.dialog.rollInformationHint' => 'Тип + тема (2d100)',
			'conversation.dialog.companionResponse' => 'Ответ спутника',
			'conversation.dialog.companionResponseHint' => 'Ответы на «план». Чем больше число, тем сильнее спутник за, чем меньше — тем сильнее против.',
			'conversation.dialog.attitudeBias' => 'Настрой',
			'conversation.dialog.skewNone' => 'Нет',
			'conversation.dialog.skewOpposed' => '@- Против',
			'conversation.dialog.skewInFavor' => '@+ За',
			'conversation.dialog.rollCompanionResponse' => 'Бросить ответ спутника',
			'conversation.dialog.rollCompanionResponseHint' => '1d100',
			'conversation.dialog.rollCompanionResponseHintOpposed' => '1d100 @- против',
			'conversation.dialog.rollCompanionResponseHintInFavor' => '1d100 @+ за',
			'conversation.dialog.dialogTopic' => 'Тема разговора',
			'conversation.dialog.dialogTopicHint' => 'О чём говорят НИП? Тем больше, чем в стандартной таблице. Подходит и для новостей, писем, книг, надписей на стенах.',
			'conversation.dialog.rollDialogTopic' => 'Бросить тему разговора',
			'conversation.dialog.rollDialogTopicHint' => 'О чём говорят НИП (1d100)',
			'conversation.dialog.favorLevels' => 'Насколько спутник за',
			'conversation.dialog.favor.stronglyOpposed' => 'Резко против',
			'conversation.dialog.favor.hesitant' => 'Колеблется',
			'conversation.dialog.favor.neutralQuestioning' => 'Нейтрально / вопрос',
			'conversation.dialog.favor.cautiousSupport' => 'Осторожно за',
			'conversation.dialog.favor.stronglyInFavor' => 'Горячо за',
			'conversation.dialog.tip' => 'Совет: для мини-игры с отслеживанием позиции откройте «Сетку диалога» (кнопка «Диалог»).',
			'details.types.color' => 'Цвет',
			'details.types.property' => 'Свойство',
			'details.types.detail' => 'Деталь',
			'details.types.history' => 'Прошлое',
			'details.colors.0.short' => 'Сумрак',
			'details.colors.0.full' => 'Сумрачно-чёрный',
			'details.colors.1.short' => 'Кожа',
			'details.colors.1.full' => 'Кожано-коричневый',
			'details.colors.2.short' => 'Солнце',
			'details.colors.2.full' => 'Солнечно-жёлтый',
			'details.colors.3.short' => 'Лес',
			'details.colors.3.full' => 'Лесной зелёный',
			'details.colors.4.short' => 'Кобальт',
			'details.colors.4.full' => 'Кобальтово-синий',
			'details.colors.5.short' => 'Багрянец',
			'details.colors.5.full' => 'Багрово-красный',
			'details.colors.6.short' => 'Пурпур',
			'details.colors.6.full' => 'Царский пурпур',
			'details.colors.7.short' => 'Сталь',
			'details.colors.7.full' => 'Стально-серебристый',
			'details.colors.8.short' => 'Мидас',
			'details.colors.8.full' => 'Золото Мидаса',
			'details.colors.9.short' => 'Святость',
			'details.colors.9.full' => 'Священно-белый',
			'details.properties.0' => 'Возраст',
			'details.properties.1' => 'Прочность',
			'details.properties.2' => 'Узнаваемость',
			'details.properties.3' => 'Сила',
			'details.properties.4' => 'Качество',
			'details.properties.5' => 'Редкость',
			'details.properties.6' => 'Размер',
			'details.properties.7' => 'Стиль',
			'details.properties.8' => 'Ценность',
			'details.properties.9' => 'Вес',
			'details.intensities.0' => 'Минимально',
			'details.intensities.1' => 'Слабо',
			'details.intensities.2' => 'Обыденно',
			'details.intensities.3' => 'Умеренно',
			'details.intensities.4' => 'Сильно',
			'details.intensities.5' => 'Максимально',
			'details.unknownIntensity' => 'Неизвестно',
			'details.modifiers.negativeEmotion' => 'Негативная эмоция',
			'details.modifiers.disfavorsPc' => 'Во вред ПИ',
			'details.modifiers.disfavorsThread' => 'Во вред линии',
			'details.modifiers.disfavorsNpc' => 'Во вред НИП',
			'details.modifiers.history' => 'Прошлое',
			'details.modifiers.property' => 'Свойство',
			'details.modifiers.favorsNpc' => 'На пользу НИП',
			'details.modifiers.favorsThread' => 'На пользу линии',
			'details.modifiers.favorsPc' => 'На пользу ПИ',
			'details.modifiers.positiveEmotion' => 'Позитивная эмоция',
			'details.histories.0' => 'Предыстория',
			'details.histories.1' => 'Давняя линия',
			'details.histories.2' => 'Прошлая линия',
			'details.histories.3' => 'Давняя сцена',
			'details.histories.4' => 'Прошлая сцена',
			'details.histories.5' => 'Текущая линия',
			'details.histories.6' => 'Давнее действие',
			'details.histories.7' => 'Текущая сцена',
			'details.histories.8' => 'Прошлое действие',
			'details.histories.9' => 'Текущее действие',
			'details.guidance.texts.negativeEmotion.description' => 'Эта «вещь» должна вызвать у вашего персонажа негативную эмоцию.',
			'details.guidance.texts.negativeEmotion.prompt' => 'Какую негативную эмоцию она вызывает?',
			'details.guidance.texts.negativeEmotion.examples.0' => 'Зазубренный, ржавый, окровавленный меч → отвращение',
			'details.guidance.texts.negativeEmotion.examples.1' => 'Письмо со знакомой восковой печатью → страх',
			'details.guidance.texts.negativeEmotion.examples.2' => 'Пустая комната, где кто-то должен быть → тревога',
			'details.guidance.texts.disfavorsPc.description' => 'Что бы это ни было, оно работает против вашего персонажа.',
			'details.guidance.texts.disfavorsPc.prompt' => 'Чем это вредит вам или мешает?',
			'details.guidance.texts.disfavorsPc.examples.0' => 'Гриб с ядовитыми спорами',
			'details.guidance.texts.disfavorsPc.examples.1' => 'Дверь, запертая с той стороны',
			'details.guidance.texts.disfavorsPc.examples.2' => 'Свидетель, который видел вас на месте',
			'details.guidance.texts.disfavorsThread.description' => 'У этой «вещи» есть деталь, которая мешает одной из ваших активных линий или квестов.',
			'details.guidance.texts.disfavorsThread.prompt' => 'Какой линии это мешает? Как?',
			'details.guidance.texts.disfavorsThread.examples.0' => 'Из письма ясно, что враг уже сбежал',
			'details.guidance.texts.disfavorsThread.examples.1' => 'Нужный ключ сгорел при пожаре',
			'details.guidance.texts.disfavorsThread.examples.2' => 'Ваш связной перешёл на другую сторону',
			'details.guidance.texts.disfavorsNpc.description' => 'У этой «вещи» есть деталь, которая вредит НИП из вашего списка персонажей.',
			'details.guidance.texts.disfavorsNpc.prompt' => 'Какому НИП это вредит? Как?',
			'details.guidance.texts.disfavorsNpc.examples.0' => 'Осложнение, выгодное вашему сопернику',
			'details.guidance.texts.disfavorsNpc.examples.1' => 'Новость, которая угрожает положению союзника',
			'details.guidance.texts.disfavorsNpc.examples.2' => 'Предмет, который раскрывает тайну НИП',
			'details.guidance.texts.history.description' => 'Эта «вещь» связана с чем-то из прошлого. Бросьте по таблице Прошлого.',
			'details.guidance.texts.history.prompt' => 'С каким прошлым событием это связано?',
			'details.guidance.texts.history.examples.0' => 'Этот символ уже был в одной из прошлых сцен',
			'details.guidance.texts.history.examples.1' => 'Вы узнаёте это по своей предыстории',
			'details.guidance.texts.history.examples.2' => 'Это связано с более ранней линией',
			'details.guidance.texts.property.description' => 'У этой «вещи» есть заметные свойства. Бросьте по таблице Свойств.',
			'details.guidance.texts.property.prompt' => 'Какие у неё свойства?',
			'details.guidance.texts.property.examples.0' => 'Изучите Возраст, Прочность, Ценность предмета…',
			'details.guidance.texts.property.examples.1' => 'Определите Стиль, Силу, Редкость НИП…',
			'details.guidance.texts.property.examples.2' => 'Опишите Размер, Качество, Узнаваемость места…',
			'details.guidance.texts.favorsNpc.description' => 'У этой «вещи» есть деталь, которая помогает НИП из вашего списка персонажей.',
			'details.guidance.texts.favorsNpc.prompt' => 'Какому НИП это помогает? Как?',
			'details.guidance.texts.favorsNpc.examples.0' => 'Сведения, которые обеляют имя союзника',
			'details.guidance.texts.favorsNpc.examples.1' => 'Ресурсы, которые укрепляют положение друга',
			'details.guidance.texts.favorsNpc.examples.2' => 'Событие, которое приближает чью-то цель',
			'details.guidance.texts.favorsThread.description' => 'У этой «вещи» есть деталь, которая продвигает одну из ваших активных линий или квестов.',
			'details.guidance.texts.favorsThread.prompt' => 'Какую линию это продвигает? Как?',
			'details.guidance.texts.favorsThread.examples.0' => 'Письмо с подсказкой, где искать врага',
			'details.guidance.texts.favorsThread.examples.1' => 'Карта с тайным входом',
			'details.guidance.texts.favorsThread.examples.2' => 'Улика, которая подтверждает ваши подозрения',
			'details.guidance.texts.favorsPc.description' => 'Что бы это ни было, оно идёт на пользу вашему персонажу.',
			'details.guidance.texts.favorsPc.prompt' => 'Чем это помогает вам?',
			'details.guidance.texts.favorsPc.examples.0' => 'Тайный ход, через который можно сбежать',
			'details.guidance.texts.favorsPc.examples.1' => 'Документ, который доказывает вашу невиновность',
			'details.guidance.texts.favorsPc.examples.2' => 'Зелье — ровно то, что было нужно',
			'details.guidance.texts.positiveEmotion.description' => 'Эта «вещь» должна вызвать у вашего персонажа позитивную эмоцию.',
			'details.guidance.texts.positiveEmotion.prompt' => 'Какую позитивную эмоцию она вызывает?',
			'details.guidance.texts.positiveEmotion.examples.0' => 'Знакомый герб на щите → облегчение, узнавание',
			'details.guidance.texts.positiveEmotion.examples.1' => 'Тайник с припасами → радость, надежда',
			'details.guidance.texts.positiveEmotion.examples.2' => 'Записка от старого друга → тепло, ностальгия',
			'details.guidance.followUpRolls.thread' => 'Бросьте по списку линий',
			'details.guidance.followUpRolls.npc' => 'Бросьте по списку персонажей',
			'details.guidance.followUpRolls.history' => 'Бросьте Прошлое (d10)',
			'details.guidance.followUpRolls.property' => 'Бросьте Свойство (d10 + d6)',
			'details.guidance.skewNotes.emotion' => 'Идеи для эмоций — в столбце «и это вызывает» таблицы Погружения.',
			'details.guidance.skewNotes.history' => 'Преимущество → ближе к настоящему. Помеха → дальше в прошлое.',
			'details.results.propertiesTitle' => 'Свойства',
			'details.results.property' => ({required Object property, required Object intensity}) => '${property} (${intensity})',
			'details.results.properties' => ({required Object first, required Object second}) => '${first} + ${second}',
			'details.results.withEmoji' => ({required Object emoji, required Object text}) => '${emoji} ${text}',
			'details.results.followUp' => ({required Object detail, required Object followUp}) => '${detail} → ${followUp}',
			'details.dialog.title' => 'Детали',
			'details.dialog.subtitle' => 'Первая страница',
			'details.dialog.intro' => 'Добавьте красок НИП, предметам и поселениям или истолкуйте ответ оракула.',
			'details.dialog.colorTitle' => 'Цвет',
			'details.dialog.colorDescription' => 'Цвет глаз и волос, отделка доспехов, знамёна, порода дракона…',
			'details.dialog.rollColor' => 'Бросить цвет',
			'details.dialog.propertyTitle' => 'Свойство',
			'details.dialog.essential' => 'ГЛАВНОЕ',
			'details.dialog.propertyQuote' => '«Если брать отсюда только одну таблицу — берите эту».',
			'details.dialog.property' => 'Свойство',
			'details.dialog.propertyExamples' => 'Возраст • Размер • Ценность • Стиль • Сила • Качество…',
			'details.dialog.intensity' => 'Интенсивность',
			'details.dialog.intensityScale' => 'Минимально → Слабо → Обыденно → Сильно → Максимально',
			'details.dialog.twoProperties' => 'Свойство ×2',
			'details.dialog.recommended' => 'Рекомендуем',
			'details.dialog.oneProperty' => '×1',
			'details.dialog.single' => 'Одно',
			'details.dialog.detailTitle' => 'Деталь',
			'details.dialog.detailDescription' => 'Оракул подкинул сюрприз? Привяжите смысл к линии, персонажу или эмоции.',
			'details.dialog.rollDetail' => 'Бросить деталь',
			'details.dialog.rollDetailHint' => 'Эмоция / На пользу / Во вред (ПИ, линия, НИП)',
			'details.dialog.positive' => 'Позитив',
			'details.dialog.favorable' => 'Благоприятно',
			'details.dialog.negative' => 'Негатив',
			'details.dialog.unfavorable' => 'Неблагоприятно',
			'details.dialog.historyTitle' => 'Прошлое',
			'details.dialog.historyDescription' => 'Свяжите элементы с прошлым: предысторией, прошлыми сценами, действиями или линиями.',
			'details.dialog.rollHistory' => 'Бросить прошлое',
			'details.dialog.rollHistoryHint' => 'Предыстория → Давняя линия → Текущее действие…',
			'details.dialog.recent' => 'Недавнее',
			'details.dialog.present' => 'Настоящее',
			'details.dialog.distant' => 'Давнее',
			'details.dialog.past' => 'Прошлое',
			'dialogGenerator.fragments.fact' => 'Факт',
			'dialogGenerator.fragments.query' => 'Вопрос',
			'dialogGenerator.fragments.need' => 'Нужда',
			'dialogGenerator.fragments.want' => 'Желание',
			'dialogGenerator.fragments.action' => 'Действие',
			'dialogGenerator.fragments.denial' => 'Отказ',
			'dialogGenerator.fragments.support' => 'Поддержка',
			'dialogGenerator.fragmentDescriptions.fact' => 'НИП сообщает факт или наблюдение',
			'dialogGenerator.fragmentDescriptions.query' => 'НИП задаёт вопрос',
			'dialogGenerator.fragmentDescriptions.need' => 'НИП говорит, что ему нужно',
			'dialogGenerator.fragmentDescriptions.want' => 'НИП говорит, чего он хочет',
			'dialogGenerator.fragmentDescriptions.action' => 'НИП описывает или предлагает действие',
			'dialogGenerator.fragmentDescriptions.denial' => 'НИП отрицает, отказывает или спорит',
			'dialogGenerator.fragmentDescriptions.support' => 'НИП поддерживает или соглашается',
			'dialogGenerator.tones.neutral' => 'Нейтральный',
			'dialogGenerator.tones.defensive' => 'Настороженный',
			'dialogGenerator.tones.aggressive' => 'Агрессивный',
			'dialogGenerator.tones.helpful' => 'Дружелюбный',
			'dialogGenerator.subjects.them' => 'Они',
			'dialogGenerator.subjects.me' => 'Я',
			'dialogGenerator.subjects.you' => 'Вы',
			'dialogGenerator.subjects.us' => 'Мы',
			'dialogGenerator.tenses.past' => 'Прошлое',
			'dialogGenerator.tenses.present' => 'Настоящее',
			'dialogGenerator.results.title' => 'Диалог',
			'dialogGenerator.results.move' => ({required Object fragment, required Object tense, required Object tone, required Object subject}) => '→ ${fragment} (${tense}) [тон: ${tone}, о ком: ${subject}]',
			'dialogGenerator.results.doubles' => ({required Object tone, required Object subject}) => '[тон: ${tone}, о ком: ${subject}] ДУБЛЬ — разговор окончен',
			'dialogGenerator.results.movement' => ({required Object from, required Object arrow, required Object to}) => '${from} ${arrow} ${to}',
			'dialogGenerator.results.movementEnds' => 'Разговор окончен (дубль)',
			'dialogGenerator.display.doubles' => 'ДУБЛЬ!',
			'dialogGenerator.display.conversationEnds' => 'Разговор окончен',
			'dialogGenerator.display.conversationEndsHint' => 'НИП хочет закончить. Возможно, ему больше нечего сказать, он уходит или отступает.',
			'dialogGenerator.display.aboutPast' => '📜 О прошлом',
			'dialogGenerator.display.aboutPresent' => '📍 О настоящем',
			'dialogGenerator.display.tone' => 'Тон',
			'dialogGenerator.display.subject' => 'О ком',
			'dialogGenerator.dialog.title' => 'Сетка диалога НИП',
			'dialogGenerator.dialog.intro' => 'Мини-игра, которая подсказывает, что говорит НИП.',
			'dialogGenerator.dialog.rules' => '• Нажмите любую клетку, чтобы выбрать начало\n• Бросьте 2d10: 1-й — направление и тон, 2-й — о ком речь\n• Дубль — разговор окончен\n• С края сетки переходите на противоположный',
			'dialogGenerator.dialog.gridLegend' => ({required InlineSpanBuilder past, required InlineSpanBuilder present}) => TextSpan(children: [ const TextSpan(text: 'Верхние 2 ряда — '), past('прошлое'), const TextSpan(text: ' / нижние 3 — '), present('настоящее'), ]), 
			'dialogGenerator.dialog.conversationActive' => 'Разговор идёт',
			'dialogGenerator.dialog.conversationEnded' => 'Разговор окончен',
			'dialogGenerator.dialog.current' => 'Сейчас: ',
			'dialogGenerator.dialog.roll' => 'Бросить 2d10',
			'dialogGenerator.dialog.rollNew' => 'Бросить (заново)',
			'dialogGenerator.dialog.reset' => 'Вернуться к «Факту» (центр)',
			_ => null,
		} ?? switch (path) {
			'dialogGenerator.dialog.firstDie' => '1-й кубик (направление + тон):',
			'dialogGenerator.dialog.secondDie' => '2-й кубик (о ком):',
			'dialogGenerator.dialog.subjectLegend' => ({required Object them, required Object me, required Object you, required Object us}) => '1–2: ${them}  •  3–5: ${me}  •  6–8: ${you}  •  9–0: ${us}',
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
			'dungeon.areaTypes.passage' => 'Проход',
			'dungeon.areaTypes.smallChamber3Doors' => 'Малая комната: 3 двери',
			'dungeon.areaTypes.largeChamber3Doors' => 'Большая комната: 3 двери',
			'dungeon.areaTypes.smallChamber2Doors' => 'Малая комната: 2 двери',
			'dungeon.areaTypes.smallChamber1Door' => 'Малая комната: 1 дверь',
			'dungeon.areaTypes.lockedDoor' => 'Запертая дверь',
			'dungeon.areaTypes.knownExpected' => 'Известное / ожидаемое',
			'dungeon.areaTypes.exitStairs' => 'Выход / лестница',
			'dungeon.areaTypes.connection' => 'Связь с прежней зоной',
			'dungeon.passages.0' => 'Тупик',
			'dungeon.passages.1' => 'Узкий лаз',
			'dungeon.passages.2' => 'Мост',
			'dungeon.passages.3' => 'Длинный',
			'dungeon.passages.4' => 'Широкий',
			'dungeon.passages.5' => 'Как ожидалось',
			'dungeon.passages.6' => 'Поворот под прямым углом',
			'dungeon.passages.7' => 'Боковой проход',
			'dungeon.passages.8' => 'Развилка на 3 пути',
			'dungeon.passages.9' => 'Перекрёсток на 4 пути',
			'dungeon.conditions.0' => 'Частично обрушено',
			'dungeon.conditions.1' => 'Дыры в полу',
			'dungeon.conditions.2' => 'Затоплено',
			'dungeon.conditions.3' => 'Пепел / гарь',
			'dungeon.conditions.4' => 'Повреждено',
			'dungeon.conditions.5' => 'Как ожидалось',
			'dungeon.conditions.6' => 'Голые стены',
			'dungeon.conditions.7' => 'Следы стоянки',
			'dungeon.conditions.8' => 'Переделано под другое',
			'dungeon.conditions.9' => 'Нетронуто',
			'dungeon.names.types.0' => 'Катакомбы',
			'dungeon.names.types.1' => 'Пещера',
			'dungeon.names.types.2' => 'Склеп',
			'dungeon.names.types.3' => 'Крепость',
			'dungeon.names.types.4' => 'Убежище',
			'dungeon.names.types.5' => 'Логово',
			'dungeon.names.types.6' => 'Копи',
			'dungeon.names.types.7' => 'Руины',
			'dungeon.names.types.8' => 'Святилище',
			'dungeon.names.types.9' => 'Храм',
			'dungeon.names.descriptions.0' => 'окровавленной',
			'dungeon.names.descriptions.1' => 'хаотичной',
			'dungeon.names.descriptions.2' => 'бесконечной',
			'dungeon.names.descriptions.3' => 'павшей',
			'dungeon.names.descriptions.4' => 'запретной',
			'dungeon.names.descriptions.5' => 'забытой',
			'dungeon.names.descriptions.6' => 'разбитой',
			'dungeon.names.descriptions.7' => 'сокрытой',
			'dungeon.names.descriptions.8' => 'безмолвной',
			'dungeon.names.descriptions.9' => 'неведомой',
			'dungeon.names.subjects.0' => 'стали',
			'dungeon.names.subjects.1' => 'порчи',
			'dungeon.names.subjects.2' => 'тьмы',
			'dungeon.names.subjects.3' => 'ярости',
			'dungeon.names.subjects.4' => 'лжи',
			'dungeon.names.subjects.5' => 'одержимости',
			'dungeon.names.subjects.6' => 'мглы',
			'dungeon.names.subjects.7' => 'ворожбы',
			'dungeon.names.subjects.8' => 'руны',
			'dungeon.names.subjects.9' => 'жути',
			'dungeon.names.full' => ({required Object type, required Object description, required Object subject}) => '${type} ${description} ${subject}',
			'dungeon.encounters.monster' => 'Монстр',
			'dungeon.encounters.naturalHazard' => 'Природная опасность',
			'dungeon.encounters.challenge' => 'Испытание',
			'dungeon.encounters.immersion' => 'Погружение',
			'dungeon.encounters.safety' => 'Безопасность',
			'dungeon.encounters.known' => 'Известное',
			'dungeon.encounters.trap' => 'Ловушка',
			'dungeon.encounters.feature' => 'Ориентир',
			'dungeon.encounters.key' => 'Ключ',
			'dungeon.encounters.treasure' => 'Сокровище',
			'dungeon.monster.descriptors.0' => 'Ловкое',
			'dungeon.monster.descriptors.1' => 'Звериное',
			'dungeon.monster.descriptors.2' => 'Одетое',
			'dungeon.monster.descriptors.3' => 'Составное',
			'dungeon.monster.descriptors.4' => 'Истлевшее',
			'dungeon.monster.descriptors.5' => 'Стихийное',
			'dungeon.monster.descriptors.6' => 'Покрытое письменами',
			'dungeon.monster.descriptors.7' => 'Грозное',
			'dungeon.monster.descriptors.8' => 'Парящее',
			'dungeon.monster.descriptors.9' => 'Кошмарное',
			'dungeon.monster.abilities.0' => 'лазание',
			'dungeon.monster.abilities.1' => 'чутьё',
			'dungeon.monster.abilities.2' => 'иссушение',
			'dungeon.monster.abilities.3' => 'опутывание',
			'dungeon.monster.abilities.4' => 'иллюзии',
			'dungeon.monster.abilities.5' => 'неуязвимость',
			'dungeon.monster.abilities.6' => 'магия',
			'dungeon.monster.abilities.7' => 'паралич',
			'dungeon.monster.abilities.8' => 'пронзание',
			'dungeon.monster.abilities.9' => 'дальний бой',
			'dungeon.monster.full' => ({required Object descriptor, required Object ability}) => '${descriptor} существо — ${ability}',
			'dungeon.trap.actions.0' => 'Засада',
			'dungeon.trap.actions.1' => 'Обвал',
			'dungeon.trap.actions.2' => 'Отвлечение',
			'dungeon.trap.actions.3' => 'Подделка',
			'dungeon.trap.actions.4' => 'Приманка',
			'dungeon.trap.actions.5' => 'Завеса',
			'dungeon.trap.actions.6' => 'Призыв',
			'dungeon.trap.actions.7' => 'Сюрприз',
			'dungeon.trap.actions.8' => 'Окружение',
			'dungeon.trap.actions.9' => 'Растяжка',
			'dungeon.trap.subjects.0' => 'тревога',
			'dungeon.trap.subjects.1' => 'преграда',
			'dungeon.trap.subjects.2' => 'тлен',
			'dungeon.trap.subjects.3' => 'обитатель',
			'dungeon.trap.subjects.4' => 'падение',
			'dungeon.trap.subjects.5' => 'огонь',
			'dungeon.trap.subjects.6' => 'свет',
			'dungeon.trap.subjects.7' => 'путь',
			'dungeon.trap.subjects.8' => 'яд',
			'dungeon.trap.subjects.9' => 'снаряд',
			'dungeon.trap.full' => ({required Object action, required Object subject}) => '${action} — ${subject}',
			'dungeon.features.0' => 'Библиотека',
			'dungeon.features.1' => 'Фреска',
			'dungeon.features.2' => 'Грибы',
			'dungeon.features.3' => 'Темница',
			'dungeon.features.4' => 'Руны',
			'dungeon.features.5' => 'Алтарь',
			'dungeon.features.6' => 'Кладовая',
			'dungeon.features.7' => 'Хранилище',
			'dungeon.features.8' => 'Колодец',
			'dungeon.features.9' => 'Мастерская',
			'dungeon.detailKinds.passage' => 'Проход',
			'dungeon.detailKinds.condition' => 'Состояние',
			'dungeon.detailKinds.encounter' => 'Встреча',
			'dungeon.detailKinds.feature' => 'Ориентир',
			'dungeon.detailKinds.naturalHazard' => 'Природная опасность',
			'dungeon.phases.entering' => 'Вход',
			'dungeon.phases.exploring' => 'Исследование',
			'dungeon.trapOutcomes.avoid' => 'ОБХОД',
			'dungeon.trapOutcomes.locate' => 'НАХОДКА',
			'dungeon.trapOutcomes.trigger' => 'СРАБАТЫВАНИЕ',
			'dungeon.trapOutcomeDescriptions.avoid' => 'Вы находите ловушку и полностью её обходите. Без последствий.',
			'dungeon.trapOutcomeDescriptions.locate' => 'Вы находите ловушку, но её нужно обезвредить или обойти.',
			'dungeon.trapOutcomeDescriptions.trigger' => 'Вы задеваете ловушку и получаете последствия.',
			'dungeon.results.nameTitle' => 'Название подземелья',
			'dungeon.results.phaseWithDice' => ({required Object phase, required Object dice}) => '${phase} (${dice})',
			'dungeon.results.areaTitle' => ({required Object phase}) => 'Зона подземелья (${phase})',
			'dungeon.results.fullAreaTitle' => 'Зона подземелья',
			'dungeon.results.detailTitle' => ({required Object kind}) => 'Подземелье: ${kind}',
			'dungeon.results.detailWithDice' => ({required Object kind, required Object dice}) => '${kind} (${dice})',
			'dungeon.results.monsterTitle' => 'Монстр подземелья',
			'dungeon.results.trapTitle' => 'Ловушка подземелья',
			'dungeon.results.encounterTitle' => 'Встреча в подземелье',
			'dungeon.results.trapProcedureTitle' => 'Проверка ловушки',
			'dungeon.results.twoPassTitle.beforeDoubles' => 'Карта в два прохода (1d10@+ до 1-го дубля)',
			'dungeon.results.twoPassTitle.afterDoubles' => 'Карта в два прохода (1d10@- после 1-го дубля)',
			'dungeon.results.twoPassTitle.stop' => 'Карта в два прохода (2-й ДУБЛЬ — СТОП!)',
			'dungeon.results.withPassage' => ({required Object area, required Object passage}) => '${area}: ${passage}',
			'dungeon.results.doublesSwitch' => ({required Object text}) => '${text} (ДУБЛЬ! Переходите к исследованию)',
			'dungeon.results.doubles' => ({required Object text}) => '${text} (ДУБЛЬ!)',
			'dungeon.results.withCondition' => ({required Object area, required Object condition}) => '${area} (${condition})',
			'dungeon.results.via' => ({required Object text, required Object passage}) => '${text}, проход: ${passage}',
			'dungeon.results.secondDoubles' => ({required Object text, required Object deadEnd}) => '${text} [2-й ДУБЛЬ — все неоткрытые пути → ${deadEnd}]',
			'dungeon.results.firstDoubles' => ({required Object text}) => '${text} [ДУБЛЬ — для остальных зон бросайте с @-]',
			'dungeon.results.withDetail' => ({required Object encounter, required Object detail}) => '${encounter}: ${detail}',
			'dungeon.results.perceptionDc' => ({required Object dc}) => 'Внимательность, DC ${dc}',
			'dungeon.results.perceptionDcEasy' => ({required Object dc}) => 'Внимательность, DC ${dc} (легко)',
			'dungeon.results.perceptionDcHard' => ({required Object dc}) => 'Внимательность, DC ${dc} (трудно)',
			'dungeon.results.searching' => ({required Object pass, required Object fail}) => 'Поиск (10 мин, @+): успех = ${pass}, провал = ${fail}',
			'dungeon.results.passive' => ({required Object pass, required Object fail}) => 'Пассивная внимательность: успех = ${pass}, провал = ${fail}',
			'dungeon.display.encounter' => ({required Object type}) => 'Встреча: ${type}',
			'dungeon.display.monster' => ({required Object monster}) => 'Монстр: ${monster}',
			'dungeon.display.trap' => ({required Object trap}) => 'Ловушка: ${trap}',
			'dungeon.display.doubles' => '🎲 ДУБЛЬ!',
			'dungeon.display.passage' => ({required Object passage}) => 'Проход: ${passage}',
			'dungeon.display.condition' => ({required Object condition}) => 'Состояние: ${condition}',
			'dungeon.display.secretTreasure' => '⚡ Тайник или сокровище!',
			'dungeon.display.dc' => ({required Object dc}) => 'DC ${dc}',
			'dungeon.dialog.title' => 'Подземелье',
			'dungeon.dialog.resetTooltip' => 'Сбросить карту подземелья',
			'dungeon.dialog.status.twoPassAfterDoubles' => '1d10@- (после 1-го дубля)',
			'dungeon.dialog.status.twoPassBeforeDoubles' => '1d10@+ (до 1-го дубля)',
			'dungeon.dialog.status.entering' => '1d10@- Вход (до дубля)',
			'dungeon.dialog.status.exploring' => '1d10@+ Исследование (после дубля)',
			'dungeon.dialog.firstDoubles' => '1-й',
			'dungeon.dialog.secondDoubles' => '2-й',
			'dungeon.dialog.nameSection' => 'Название подземелья',
			'dungeon.dialog.generateName' => 'Создать название (3d10)',
			'dungeon.dialog.generateNameHint' => '[Тип] [описание] [суть]',
			'dungeon.dialog.mapSection' => 'Создание карты',
			'dungeon.dialog.onePass' => 'В один проход',
			'dungeon.dialog.twoPass' => 'В два прохода',
			'dungeon.dialog.twoPassInfo' => 'В два прохода: сначала создайте карту, потом исследуйте\n• Начните с 1d10@+ → 1-й дубль → 1d10@-\n• 2-й дубль → СТОП (оставшиеся пути — тупики)\n• Встречи бросайте во время исследования',
			'dungeon.dialog.onePassInfo' => 'В один проход: исследуйте по мере создания\n• Начните с 1d10@- → дубль → переходите на 1d10@+\n• Бросайте встречу, входя в каждую комнату\n• Как в «Скайриме»: долгий путь внутрь, короткий наружу',
			'dungeon.dialog.nextArea' => 'Следующая зона',
			'dungeon.dialog.layoutOnly' => ({required Object dice}) => 'Только планировка (${dice})',
			'dungeon.dialog.areaAndPassage' => 'Зона + проход, если нужен',
			'dungeon.dialog.secondDoublesStop' => ({required Object deadEnd}) => '🎲 2-й ДУБЛЬ! КАРТА ГОТОВА\nВсе оставшиеся пути → ${deadEnd}',
			'dungeon.dialog.firstDoublesSwitch' => '🎲 1-й ДУБЛЬ! Для остальных зон — @-',
			'dungeon.dialog.doublesExploring' => '🎲 ДУБЛЬ! Переход к исследованию (@+)',
			'dungeon.dialog.fullArea' => 'Полная зона + состояние',
			'dungeon.dialog.fullAreaTwoPassHint' => 'Зона + состояние (без встреч)',
			'dungeon.dialog.fullAreaHint' => 'Зона + состояние + проход',
			'dungeon.dialog.passage' => 'Проход',
			'dungeon.dialog.passageHint' => ({required Object dice}) => 'Отдельный бросок прохода (${dice})',
			'dungeon.dialog.condition' => 'Состояние',
			'dungeon.dialog.conditionHint' => ({required Object dice}) => 'Состояние комнаты (${dice})',
			'dungeon.dialog.passageSettings' => 'Настройки прохода и состояния',
			'dungeon.dialog.passageSettingsHint' => 'd6 = линейное / пустое  •  d10 = ветвистое / обжитое\n@- = меньше / хуже  •  @+ = больше / лучше',
			'dungeon.dialog.encounterSection' => 'Встреча в подземелье',
			'dungeon.dialog.encounterHeading' => '10 мин: 1d6 (ПО: d6); ловушка: поиск 10 мин @+ О/Н, пассивно Н/С',
			'dungeon.dialog.encounterSettingsHint' => 'd6 = задержка 10+ мин в опасной зоне\nd10 = первый вход в зону\n@+ = встречи лучше, @- = хуже',
			'dungeon.dialog.linger' => 'd6 Задержка',
			'dungeon.dialog.entry' => 'd10 Вход',
			'dungeon.dialog.encounterType' => 'Тип встречи',
			'dungeon.dialog.encounterTypeHint' => ({required Object dice}) => 'Что вы находите? (${dice})',
			'dungeon.dialog.fullEncounter' => 'Полная встреча',
			'dungeon.dialog.fullEncounterHint' => 'Тип + монстр / ловушка / ориентир, если есть',
			'dungeon.dialog.detailsSection' => 'Подробности встречи',
			'dungeon.dialog.monster' => 'Монстр (2d10)',
			'dungeon.dialog.monsterHint' => 'Описание + способность',
			'dungeon.dialog.trap' => 'Ловушка (2d10)',
			'dungeon.dialog.trapHint' => 'Действие + элемент',
			'dungeon.dialog.trapSearching' => 'Проверка ловушки (поиск)',
			'dungeon.dialog.trapSearchingHint' => 'Ловушка + DC (10 мин, @+): успех = обход, провал = находка',
			'dungeon.dialog.trapPassive' => 'Проверка ловушки (пассивно)',
			'dungeon.dialog.trapPassiveHint' => 'Ловушка + DC (пассивно): успех = находка, провал = срабатывание',
			'dungeon.dialog.feature' => 'Ориентир (1d10)',
			'dungeon.dialog.featureHint' => 'Библиотека, Фреска, Грибы, Темница…',
			'dungeon.dialog.trapProcedure' => 'Проверка ловушки',
			'dungeon.dialog.trapProcedureSteps' => '1. ДО встречи: решите, обыскивать ли зону (10 мин)\n2. Если обыскиваете: активная Внимательность @+ против DC\n   • Успех = ОБХОД (полностью обойти)\n   • Провал = НАХОДКА (нужно обезвредить или обойти)\n3. Если НЕ обыскиваете: пассивная Внимательность против DC\n   • Успех = НАХОДКА (нужно обезвредить или обойти)\n   • Провал = СРАБАТЫВАНИЕ (получите последствия)\n\nЗадержались в небезопасной комнате дольше 10 мин —\nбросьте ещё одну встречу (d6). «Бесплатно» лишь одно действие в комнате.',
			'dungeon.dialog.encounterReference' => 'Справка по встречам',
			'dungeon.dialog.encounterReferenceTable' => '1: Монстр       6: Известное\n2: Прир. опасн. 7: Ловушка\n3: Испытание    8: Ориентир\n4: Погружение   9: Ключ\n5: Безопасность 0: Сокровище',
			'expectationCheck.outcomes.labels.expectedIntensified' => 'Ожидаемо (с усилением)',
			'expectationCheck.outcomes.labels.expected' => 'Ожидаемо',
			'expectationCheck.outcomes.labels.nextMostExpected' => 'Второе по ожидаемости',
			'expectationCheck.outcomes.labels.favorable' => 'Благоприятно',
			'expectationCheck.outcomes.labels.modifiedIdea' => 'Изменённая идея',
			'expectationCheck.outcomes.labels.unfavorable' => 'Неблагоприятно',
			'expectationCheck.outcomes.labels.opposite' => 'Наоборот',
			'expectationCheck.outcomes.labels.oppositeIntensified' => 'Наоборот (с усилением)',
			'expectationCheck.outcomes.descriptions.expectedIntensified' => 'Ваше ожидание полностью верно, и даже с лихвой!',
			'expectationCheck.outcomes.descriptions.expected' => 'Ваше ожидание верно.',
			'expectationCheck.outcomes.descriptions.nextMostExpected' => 'Случается не первое ожидание, а второе по вероятности.',
			'expectationCheck.outcomes.descriptions.favorable' => 'Ожидание меняется так, что это ПОМОГАЕТ вашему персонажу.',
			'expectationCheck.outcomes.descriptions.modifiedIdea' => 'Ожидание меняют модификатор и идея ниже. Используйте их, чтобы исказить то, что вы ждали.',
			'expectationCheck.outcomes.descriptions.unfavorable' => 'Ожидание меняется так, что это ВРЕДИТ вашему персонажу.',
			'expectationCheck.outcomes.descriptions.opposite' => 'Случается противоположное ожиданию.',
			'expectationCheck.outcomes.descriptions.oppositeIntensified' => 'Случается противоположное ожиданию, и даже с лихвой!',
			'expectationCheck.outcomes.npcBehavior.expectedIntensified' => 'НИП делает ровно то, что вы ждали, и даже с лихвой!',
			'expectationCheck.outcomes.npcBehavior.expected' => 'НИП делает то, что вы ждали.',
			'expectationCheck.outcomes.npcBehavior.nextMostExpected' => 'НИП делает то, что вы считали вторым по вероятности.',
			'expectationCheck.outcomes.npcBehavior.favorable' => 'НИП ведёт себя выгоднее для вас, чем вы ждали.',
			'expectationCheck.outcomes.npcBehavior.modifiedIdea' => 'Действие НИП подсказывают модификатор и идея. Как они меняют его поведение?',
			'expectationCheck.outcomes.npcBehavior.unfavorable' => 'НИП помогает меньше, чем вы ждали.',
			'expectationCheck.outcomes.npcBehavior.opposite' => 'НИП делает противоположное тому, что вы ждали.',
			'expectationCheck.outcomes.npcBehavior.oppositeIntensified' => 'НИП делает противоположное тому, что вы ждали, и даже с лихвой!',
			'expectationCheck.outcomes.guidance.favorable' => 'Ожидание в основном верно, но с поворотом в вашу пользу.',
			'expectationCheck.outcomes.guidance.unfavorable' => 'Ожидание в основном верно, но с поворотом, который создаёт трудности.',
			'expectationCheck.outcomes.guidance.modifiedIdea' => 'Что-то неожиданное. Пусть эти слова подскажут, как исказится ожидание.',
			'expectationCheck.outcomes.modifiedIdeaPrompts.0' => 'Что новое это добавляет в ситуацию?',
			'expectationCheck.outcomes.modifiedIdeaPrompts.1' => 'Как это меняет то, чего вы ждали?',
			'expectationCheck.results.title' => 'Проверка ожиданий',
			'expectationCheck.results.withMeaning' => ({required Object outcome, required Object meaning}) => '${outcome}: ${meaning}',
			'expectationCheck.display.twistedForYou' => 'Ожидание повернулось в вашу пользу',
			'expectationCheck.display.twistedAgainstYou' => 'Ожидание повернулось против вас',
			'expectationCheck.display.twistHeader' => 'Исказите ожидание с помощью этого:',
			'expectationCheck.display.modifier' => 'Модификатор',
			'expectationCheck.display.idea' => 'Идея',
			'expectationCheck.display.askYourself' => 'Спросите себя:',
			'expectationCheck.dialog.title' => 'Проверка ожиданий',
			'expectationCheck.dialog.intro' => 'Вместо вопроса «Правда ли X?» вы считаете, что X правда, и проверяете, оправдается ли ожидание.',
			'expectationCheck.dialog.storyEvents' => 'События сюжета',
			'expectationCheck.dialog.storyEventsExample' => '«В таверне людно…»',
			'expectationCheck.dialog.npcBehavior' => 'Поведение НИП',
			'expectationCheck.dialog.npcBehaviorExample' => '«Стражник меня пропустит…»',
			'expectationCheck.dialog.outcomes' => 'Исходы 2dF',
			'expectationCheck.dialog.chips.expectedIntensified' => 'Ожидаемо!',
			'expectationCheck.dialog.chips.expected' => 'Ожидаемо',
			'expectationCheck.dialog.chips.nextMost' => 'Второе',
			'expectationCheck.dialog.chips.favorable' => 'Благоприятно*',
			'expectationCheck.dialog.chips.unfavorable' => 'Неблагоприятно*',
			'expectationCheck.dialog.chips.modifiedIdea' => 'Мод+идея*',
			'expectationCheck.dialog.chips.opposite' => 'Наоборот',
			'expectationCheck.dialog.chips.oppositeIntensified' => 'Наоборот!',
			'expectationCheck.dialog.tooltips.favorable' => 'ПОМОГАЕТ положению персонажа.\nСпросите: какое изменение ему на пользу?',
			'expectationCheck.dialog.tooltips.unfavorable' => 'ВРЕДИТ положению персонажа.\nСпросите: какое изменение работает против него?',
			'expectationCheck.dialog.tooltips.modifiedIdea' => 'Исказите ожидание с помощью\nавтоматически выпавших модификатора и идеи.',
			'expectationCheck.dialog.roll' => 'Бросить 2dF',
			'expectationCheck.dialog.rollHint' => 'Проверить ожидание',
			'expectationCheck.dialog.tip' => 'Совет: перед броском продумайте самый вероятный И второй по вероятности исход!',
			'fateCheck.likelihoods.unlikely' => 'Маловероятно',
			'fateCheck.likelihoods.evenOdds' => '50 на 50',
			'fateCheck.likelihoods.likely' => 'Вероятно',
			'fateCheck.outcomes.labels.noAnd' => 'Нет, и…',
			'fateCheck.outcomes.labels.noBecause' => 'Нет, потому что…',
			'fateCheck.outcomes.labels.no' => 'Нет',
			'fateCheck.outcomes.labels.noBut' => 'Нет, но…',
			'fateCheck.outcomes.labels.unfavorable' => 'Неблагоприятно',
			'fateCheck.outcomes.labels.favorable' => 'Благоприятно',
			'fateCheck.outcomes.labels.yesBut' => 'Да, но…',
			'fateCheck.outcomes.labels.yes' => 'Да',
			'fateCheck.outcomes.labels.yesBecause' => 'Да, потому что…',
			'fateCheck.outcomes.labels.yesAnd' => 'Да, и…',
			'fateCheck.outcomes.descriptions.noAnd' => 'Твёрдое «нет» — и ещё одно неприятное последствие',
			'fateCheck.outcomes.descriptions.noBecause' => 'Нет — узнайте ПОЧЕМУ, а интенсивность подскажет вес причины',
			'fateCheck.outcomes.descriptions.no' => 'Простое «нет» (режимы «вероятно» и «маловероятно»)',
			'fateCheck.outcomes.descriptions.noBut' => 'Нет — но есть и светлая сторона',
			'fateCheck.outcomes.descriptions.unfavorable' => 'Ответ — тот исход, который сильнее всего НАВРЕДИТ вашему персонажу в этой ситуации',
			'fateCheck.outcomes.descriptions.favorable' => 'Ответ — тот исход, который сильнее всего ПОМОЖЕТ вашему персонажу в этой ситуации',
			'fateCheck.outcomes.descriptions.yesBut' => 'Да — но с осложнением',
			'fateCheck.outcomes.descriptions.yes' => 'Простое «да» (режимы «вероятно» и «маловероятно»)',
			'fateCheck.outcomes.descriptions.yesBecause' => 'Да — узнайте ПОЧЕМУ, а интенсивность подскажет вес причины',
			'fateCheck.outcomes.descriptions.yesAnd' => 'Твёрдое «да» — и ещё одна выгода',
			'fateCheck.outcomes.guidance.favorable' => 'Вспомните текущую цель персонажа. Какой ответ поможет ему добиться своего?',
			'fateCheck.outcomes.guidance.unfavorable' => 'Вспомните текущую цель персонажа. Какой ответ создаст ему больше всего трудностей?',
			'fateCheck.outcomes.guidance.yesBecause' => 'Да! Теперь по интенсивности придумайте, ПОЧЕМУ. Чем выше, тем весомее причина.',
			'fateCheck.outcomes.guidance.noBecause' => 'Нет. Теперь по интенсивности придумайте, ПОЧЕМУ. Чем выше, тем весомее причина.',
			'fateCheck.outcomes.examples.favorable.0' => 'Ищете кого-то? → «Нет, народу мало» (его легко заметить)',
			'fateCheck.outcomes.examples.favorable.1' => 'Хотите спрятаться? → «Да, людно» (проще затеряться)',
			'fateCheck.outcomes.examples.unfavorable.0' => 'Ищете кого-то? → «Да, людно» (его трудно найти)',
			'fateCheck.outcomes.examples.unfavorable.1' => 'Хотите спрятаться? → «Нет, народу мало» (вы на виду)',
			'fateCheck.outcomes.examples.yesBecause.0' => 'Малая (1–2): «Да, людно как никогда — празднуют день рождения»',
			'fateCheck.outcomes.examples.yesBecause.1' => 'Большая (5–6): «Да, яблоку негде упасть — играют знаменитые музыканты!»',
			'fateCheck.outcomes.examples.noBecause.0' => 'Малая (1–2): «Нет, тише обычного — сонный полдень»',
			'fateCheck.outcomes.examples.noBecause.1' => 'Большая (5–6): «Нет, ни души — все сбежали из города»',
			'fateCheck.triggers.labels.randomEvent' => 'Случайное событие!',
			'fateCheck.triggers.labels.invalidAssumption' => 'Неверное допущение!',
			'fateCheck.triggers.descriptions.randomEvent' => 'Происходит что-то неожиданное. Случайное событие уже выброшено — смотрите ниже.',
			'fateCheck.triggers.descriptions.invalidAssumption' => 'Ваш вопрос опирался на ложное допущение. Пересмотрите то, что считали правдой.',
			'fateCheck.triggers.invalidAssumptionGuidance' => 'Что вы считали правдой, задавая вопрос? Это допущение неверно — узнайте почему.',
			'fateCheck.triggers.invalidAssumptionExamples.0' => '«В таверне людно?» → Таверна закрыта',
			'fateCheck.triggers.invalidAssumptionExamples.1' => '«Этот гриб ядовит?» → Это вовсе не гриб',
			'fateCheck.intensities.0' => 'Минимальная',
			'fateCheck.intensities.1' => 'Малая',
			'fateCheck.intensities.2' => 'Обыденная',
			'fateCheck.intensities.3' => 'Умеренная',
			'fateCheck.intensities.4' => 'Большая',
			'fateCheck.intensities.5' => 'Максимальная',
			'fateCheck.intensityUnknown' => 'Неизвестно',
			'fateCheck.becauseExamples.0' => 'Минимальная: причина почти не важна — мелочь или слабое оправдание.',
			'fateCheck.becauseExamples.1' => 'Малая: причина небольшая — лёгкое влияние или второстепенный фактор.',
			'fateCheck.becauseExamples.2' => 'Обыденная: причина обычная — привычная или ожидаемая.',
			'fateCheck.becauseExamples.3' => 'Умеренная: причина существенная — ясная и значимая.',
			'fateCheck.becauseExamples.4' => 'Большая: причина драматичная — сильная и весомая.',
			'fateCheck.becauseExamples.5' => 'Максимальная: причина подавляющая — она меняет всё.',
			'fateCheck.becausePrompts.0' => 'Потому что… это почти не важно. (Например, случайная реплика, слабый ветер, мелкая помеха.)',
			'fateCheck.becausePrompts.1' => 'Потому что… чашу весов склонила мелочь. (Например, едва заметная улика, небольшое препятствие.)',
			'fateCheck.becausePrompts.2' => 'Потому что… так и должно было быть. (Например, рутина, обычный ход дел, чего вы и ждали.)',
			'fateCheck.becausePrompts.3' => 'Потому что… есть явная причина. (Например, весомая улика, прямая причина, важное событие.)',
			'fateCheck.becausePrompts.4' => 'Потому что… случилось что-то драматичное. (Например, крутой поворот, могучая сила, громкое разоблачение.)',
			'fateCheck.becausePrompts.5' => 'Потому что… причина непреодолима. (Например, вмешалась судьба, всё перевернулось, игра изменилась.)',
			'fateCheck.results.title' => ({required Object likelihood}) => 'Проверка судьбы (${likelihood})',
			'fateCheck.results.join' => ({required Object first, required Object second}) => '${first} + ${second}',
			'fateCheck.display.helpsCharacter' => 'Что поможет вашему персонажу?',
			'fateCheck.display.hurtsCharacter' => 'Что навредит вашему персонажу?',
			'fateCheck.display.examples' => 'Примеры:',
			'fateCheck.display.wrongAssumption' => 'Какое допущение оказалось неверным?',
			'fateCheck.display.why' => ({required Object intensity, required Object value}) => 'Почему? Интенсивность: ${intensity} (${value})',
			'fateCheck.display.scaleMin' => 'Малая',
			'fateCheck.display.scaleMax' => 'Большая',
			'fateCheck.display.intensity' => ({required Object intensity}) => 'Интенсивность: ${intensity}',
			'fateCheck.display.focus' => ({required Object focus}) => 'Фокус: ${focus}',
			'fateCheck.display.event' => ({required Object modifier, required Object idea}) => '${modifier}: ${idea}',
			'fateCheck.fateRoll.positive' => ({required Object total}) => 'Положительный (+${total})',
			'fateCheck.fateRoll.negative' => ({required Object total}) => 'Отрицательный (${total})',
			'fateCheck.fateRoll.neutral' => 'Нейтральный (0)',
			'fateCheck.dialog.title' => 'Проверка судьбы',
			'fateCheck.dialog.intro' => 'Задайте вопрос о мире, на который можно ответить «да» или «нет». Кубики ответят с интенсивностью и оттенками.',
			'fateCheck.dialog.howLikely' => 'Насколько это вероятно?',
			'fateCheck.dialog.unlikelyHint' => 'Если на любом кубике −, ответ ближе к «нет»',
			'fateCheck.dialog.evenOddsHint' => 'Обычная трактовка 50 на 50',
			'fateCheck.dialog.likelyHint' => 'Если на любом кубике +, ответ ближе к «да»',
			'fateCheck.dialog.quickReference' => 'Краткая справка',
			'fateCheck.dialog.reference.yesAnd' => 'Да, и',
			'fateCheck.dialog.reference.yesBecause' => 'Да, потому что*',
			'fateCheck.dialog.reference.yesBut' => 'Да, но',
			'fateCheck.dialog.reference.favorable' => 'Благоприятно*',
			'fateCheck.dialog.reference.randomEvent' => 'Случайное событие',
			'fateCheck.dialog.reference.invalid' => 'Неверное допущение*',
			'fateCheck.dialog.reference.unfavorable' => 'Неблагоприятно*',
			'fateCheck.dialog.reference.noBut' => 'Нет, но',
			'fateCheck.dialog.reference.noBecause' => 'Нет, потому что*',
			'fateCheck.dialog.reference.noAnd' => 'Нет, и',
			'fateCheck.dialog.tooltips.because' => 'Интенсивность задаёт вес причины',
			'fateCheck.dialog.tooltips.favorable' => 'Ответ = то, что ПОМОЖЕТ персонажу',
			'fateCheck.dialog.tooltips.invalid' => 'В вопросе есть ложное допущение',
			'fateCheck.dialog.tooltips.unfavorable' => 'Ответ = то, что НАВРЕДИТ персонажу',
			'fateCheck.dialog.diceInfo' => '2dF (основной + вспомогательный) + 1d6 на интенсивность',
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
			'icons.results.title' => 'Абстрактные иконки',
			'icons.display.grid' => ({required Object row, required Object column}) => 'Сетка: (${row}, ${column})',
			'icons.dialog.title' => 'Абстрактные иконки',
			'icons.dialog.tagline' => 'Визуальное вдохновение • Толкование символов',
			'icons.dialog.intro' => 'Бросьте 1d10 + 1d6, чтобы выбрать иконку. Абстрактные картинки вдохновляют вместо слов. Идея навеяна Rory\'s Story Cubes.',
			'icons.dialog.iconGrid' => 'Сетка иконок',
			'icons.dialog.gridSize' => '10 × 6 = 60 иконок',
			'icons.dialog.rowDie' => '1d10 → ряд',
			'icons.dialog.columnDie' => '1d6 → столбец',
			'icons.dialog.uses' => 'Применение',
			'icons.dialog.useMeaning' => 'Замена словесным таблицам смысла',
			'icons.dialog.useInspiration' => 'Визуальное вдохновение для сцен и встреч',
			'icons.dialog.useInterpret' => 'Толкуйте символ в текущем контексте',
			'icons.dialog.useMultiple' => 'Берите несколько иконок для сложных ситуаций',
			'icons.dialog.roll' => 'Бросить 1d10 + 1d6',
			'icons.dialog.gridReference' => 'Ряды: 1–9, 0  •  Столбцы: 1–6',
			'immersion.senses.see' => 'видите',
			'immersion.senses.hear' => 'слышите',
			'immersion.senses.smell' => 'чуете',
			'immersion.senses.feel' => 'ощущаете',
			'immersion.details.see.0' => 'что-то сломанное',
			'immersion.details.see.1' => 'что-то яркое',
			'immersion.details.see.2' => 'что-то брошенное',
			'immersion.details.see.3' => 'что-то съедобное',
			'immersion.details.see.4' => 'что-то жидкое',
			'immersion.details.see.5' => 'что-то природное',
			'immersion.details.see.6' => 'что-то странное',
			_ => null,
		} ?? switch (path) {
			'immersion.details.see.7' => 'что-то круглое',
			'immersion.details.see.8' => 'что-то блестящее',
			'immersion.details.see.9' => 'что-то с надписью',
			'immersion.details.hear.0' => 'капель',
			'immersion.details.hear.1' => 'треск огня',
			'immersion.details.hear.2' => 'шаги',
			'immersion.details.hear.3' => 'рычание',
			'immersion.details.hear.4' => 'смех',
			'immersion.details.hear.5' => 'музыку',
			'immersion.details.hear.6' => 'царапанье',
			'immersion.details.hear.7' => 'тишину',
			'immersion.details.hear.8' => 'разговор',
			'immersion.details.hear.9' => 'вой ветра',
			'immersion.details.smell.0' => 'спиртное',
			'immersion.details.smell.1' => 'кровь',
			'immersion.details.smell.2' => 'дым',
			'immersion.details.smell.3' => 'стряпню',
			'immersion.details.smell.4' => 'гниль',
			'immersion.details.smell.5' => 'пыль',
			'immersion.details.smell.6' => 'цветы',
			'immersion.details.smell.7' => 'кожу',
			'immersion.details.smell.8' => 'масло',
			'immersion.details.smell.9' => 'сырую землю',
			'immersion.details.feel.0' => 'что-то холодное',
			'immersion.details.feel.1' => 'что-то влажное',
			'immersion.details.feel.2' => 'что-то гибкое',
			'immersion.details.feel.3' => 'что-то пушистое',
			'immersion.details.feel.4' => 'что-то шершавое',
			'immersion.details.feel.5' => 'что-то острое',
			'immersion.details.feel.6' => 'что-то скользкое',
			'immersion.details.feel.7' => 'что-то гладкое',
			'immersion.details.feel.8' => 'что-то липкое',
			'immersion.details.feel.9' => 'что-то тёплое',
			'immersion.where.0' => 'сверху',
			'immersion.where.1' => 'позади',
			'immersion.where.2' => 'впереди',
			'immersion.where.3' => 'в воздухе',
			'immersion.where.4' => 'вдалеке',
			'immersion.where.5' => 'в соседней комнате',
			'immersion.where.6' => 'в тени',
			'immersion.where.7' => 'рядом с вами',
			'immersion.where.8' => 'на земле',
			'immersion.where.9' => 'внизу',
			'immersion.negativeEmotions.0' => 'Отчаяние',
			'immersion.negativeEmotions.1' => 'Паника',
			'immersion.negativeEmotions.2' => 'Страх',
			'immersion.negativeEmotions.3' => 'Отвращение',
			'immersion.negativeEmotions.4' => 'Гнев',
			'immersion.negativeEmotions.5' => 'Грусть',
			'immersion.negativeEmotions.6' => 'Высокомерие',
			'immersion.negativeEmotions.7' => 'Растерянность',
			'immersion.negativeEmotions.8' => 'Апатия',
			'immersion.negativeEmotions.9' => 'Дежавю',
			'immersion.positiveEmotions.0' => 'Надежда',
			'immersion.positiveEmotions.1' => 'Облегчение',
			'immersion.positiveEmotions.2' => 'Смелость',
			'immersion.positiveEmotions.3' => 'Желание',
			'immersion.positiveEmotions.4' => 'Спокойствие',
			'immersion.positiveEmotions.5' => 'Радость',
			'immersion.positiveEmotions.6' => 'Самоотверженность',
			'immersion.positiveEmotions.7' => 'Ясность',
			'immersion.positiveEmotions.8' => 'Ностальгия',
			'immersion.positiveEmotions.9' => 'Благоговение',
			'immersion.causes.0' => 'помощь уже в пути',
			'immersion.causes.1' => 'оно приближается',
			'immersion.causes.2' => 'это может быть ценным',
			'immersion.causes.3' => 'это напоминает о детстве',
			'immersion.causes.4' => 'это напоминает о недавнем',
			'immersion.causes.5' => 'источник неизвестен',
			'immersion.causes.6' => 'потом оно вдруг исчезает',
			'immersion.causes.7' => 'вы это узнаёте',
			'immersion.causes.8' => 'вас об этом предупреждали',
			'immersion.causes.9' => 'вы этого не ждали',
			'immersion.results.sensoryTitle' => 'Ощущение',
			'immersion.results.emotionalTitle' => 'Эмоциональный фон',
			'immersion.results.fullTitle' => 'Полное погружение',
			'immersion.results.sensory' => ({required Object sense, required Object detail, required Object where}) => 'Вы ${sense} ${detail} ${where}',
			'immersion.results.emotional' => ({required Object emotion, required Object cause}) => '${emotion} охватывает вас, потому что ${cause}',
			'immersion.results.full' => ({required Object sense, required Object detail, required Object where, required Object emotion, required Object cause}) => 'Вы ${sense} ${detail} ${where}, и вас охватывает ${emotion}, потому что ${cause}',
			'immersion.display.sensory' => ({required InlineSpan sense, required InlineSpan detail, required InlineSpan where}) => TextSpan(children: [ const TextSpan(text: 'Вы '), sense, const TextSpan(text: ' '), detail, const TextSpan(text: ' '), where, ]), 
			'immersion.display.causes' => ({required InlineSpan emotion}) => TextSpan(children: [ const TextSpan(text: 'Вас охватывает '), emotion, ]), 
			'immersion.display.because' => ({required InlineSpan cause}) => TextSpan(children: [ const TextSpan(text: 'потому что '), cause, ]), 
			'immersion.display.versus' => ({required Object emotion}) => '(↔ ${emotion})',
			'immersion.display.positive' => 'Светлее',
			'immersion.display.negative' => 'Мрачнее',
			'immersion.display.closer' => 'Ближе',
			'immersion.display.further' => 'Дальше',
			'immersion.dialog.title' => 'Погружение',
			'immersion.dialog.subtitle' => 'Станьте своим персонажем',
			'immersion.dialog.intro' => 'Смотрите его глазами, чувствуйте то же, что и он. Выручает, когда вы «застряли»: подсказывает детали окружения.',
			'immersion.dialog.fullTitle' => 'Полное погружение',
			'immersion.dialog.complete' => 'ПОЛНОЕ',
			'immersion.dialog.fullQuote' => '«Вы [ощущаете] [деталь] [где], и вас охватывает [эмоция], потому что [причина]»',
			'immersion.dialog.fullHint' => '5d10 + 1dF → полная картина ощущений',
			'immersion.dialog.sensoryTitle' => 'Ощущение',
			'immersion.dialog.sense' => 'Чувство',
			'immersion.dialog.senseValues' => 'Зрение (1–3), слух (4–6), обоняние (7–8), осязание (9–0)',
			'immersion.dialog.detail' => 'Деталь',
			'immersion.dialog.detailValues' => 'Зависит от чувства (сломанное, яркое, блестящее…)',
			'immersion.dialog.where' => 'Где',
			'immersion.dialog.whereValues' => 'Сверху, позади, вдалеке, рядом с вами…',
			'immersion.dialog.diceReference' => ({required Object label}) => '${label} → ',
			'immersion.dialog.sensoryHint' => '3d10 → «Вы [ощущаете] [деталь] [где]»',
			'immersion.dialog.closer' => 'Ближе',
			'immersion.dialog.nearYou' => 'Рядом с вами',
			'immersion.dialog.further' => 'Дальше',
			'immersion.dialog.farAway' => 'Вдалеке',
			'immersion.dialog.distantSenses' => 'Только дальние чувства',
			'immersion.dialog.distantSensesHint' => 'd6 → только зрение или слух (разведка)',
			'immersion.dialog.emotionalTitle' => 'Эмоциональный фон',
			'immersion.dialog.polarity' => 'знак: (−/пусто) негативная, (+) позитивная',
			'immersion.dialog.opposites' => 'Эмоции идут парами противоположностей: отчаяние↔надежда, страх↔смелость, гнев↔спокойствие…',
			'immersion.dialog.basicSix' => 'Базовые 6: радость, грусть, страх, гнев, отвращение, удивление',
			'immersion.dialog.emotionalHint' => '2d10 + 1dF → «Вас охватывает [эмоция], потому что [причина]»',
			'immersion.dialog.positive' => 'Позитивная',
			'immersion.dialog.hopeful' => 'Светлее',
			'immersion.dialog.negative' => 'Негативная',
			'immersion.dialog.darker' => 'Мрачнее',
			'immersion.dialog.basicEmotions' => 'Только базовые эмоции',
			'immersion.dialog.basicEmotionsHint' => 'd6 → радость, грусть, страх, гнев, отвращение, удивление',
			'immersion.dialog.example' => '«Вы видите что-то брошенное позади, и вас охватывает радость, потому что вас об этом предупреждали»',
			'ironsworn.outcomes.strongHit' => 'Сильный успех',
			'ironsworn.outcomes.weakHit' => 'Частичный успех',
			'ironsworn.outcomes.miss' => 'Провал',
			'ironsworn.outcomeDescriptions.strongHit' => 'Результат действия выше обоих кубов испытания. Успех!',
			'ironsworn.outcomeDescriptions.weakHit' => 'Результат действия выше одного куба испытания. Успех, но с ценой или осложнением.',
			'ironsworn.outcomeDescriptions.miss' => 'Результат действия не выше ни одного куба. Неудача или серьёзное осложнение.',
			'ironsworn.odds.almostCertain' => 'Почти наверняка',
			'ironsworn.odds.likely' => 'Вероятно',
			'ironsworn.odds.fiftyFifty' => '50/50',
			'ironsworn.odds.unlikely' => 'Маловероятно',
			'ironsworn.odds.smallChance' => 'Слабый шанс',
			'ironsworn.oddsShort.almostCertain' => 'ПН',
			'ironsworn.oddsShort.likely' => 'В',
			'ironsworn.oddsShort.fiftyFifty' => '50/50',
			'ironsworn.oddsShort.unlikely' => 'МВ',
			'ironsworn.oddsShort.smallChance' => 'СШ',
			'ironsworn.yesOnRange' => ({required Object from}) => '«Да» на ${from}–100',
			'ironsworn.results.actionTitle' => 'Бросок действия',
			'ironsworn.results.actionTitleWithBonus' => ({required Object bonus}) => 'Бросок действия ${bonus}',
			'ironsworn.results.progressTitle' => 'Бросок прогресса',
			'ironsworn.results.oracleTitle' => 'Бросок оракула',
			'ironsworn.results.oracleTableTitle' => ({required Object table}) => 'Оракул: ${table}',
			'ironsworn.results.yesNoTitle' => ({required Object odds}) => 'Вопрос оракулу (${odds})',
			'ironsworn.results.cursedTitle' => 'Проклятый бросок оракула',
			'ironsworn.results.cursedTableTitle' => ({required Object table}) => 'Проклятый оракул: ${table}',
			'ironsworn.results.momentumBurnTitle' => 'Бросок действия (сожжён импульс)',
			'ironsworn.results.withMatch' => ({required Object outcome}) => '${outcome} с дублем!',
			'ironsworn.results.oracleMatch' => ({required Object roll}) => '${roll} (дубль — поворот!)',
			'ironsworn.results.answers.yes' => 'Да',
			'ironsworn.results.answers.no' => 'Нет',
			'ironsworn.results.answers.extremeYes' => 'Да! (крайний исход/поворот)',
			'ironsworn.results.answers.extremeNo' => 'Нет! (крайний исход/поворот)',
			'ironsworn.results.cursedMatch' => ({required Object roll}) => '${roll} + дубль',
			'ironsworn.results.cursedTriggered' => ({required Object roll}) => '${roll} + ПРОКЛЯТИЕ!',
			'ironsworn.results.cursedMatchTriggered' => ({required Object roll}) => '${roll} + дубль + ПРОКЛЯТИЕ!',
			'ironsworn.results.burnUpgraded' => ({required Object original, required Object burned}) => '${original} → ${burned} (импульс сожжён!)',
			'ironsworn.results.burnKept' => ({required Object outcome, required Object momentum}) => '${outcome} (импульс: ${momentum})',
			'ironsworn.display.versus' => 'против',
			'ironsworn.display.progress' => 'Прогресс',
			'ironsworn.display.yes' => 'ДА',
			'ironsworn.display.no' => 'НЕТ',
			'ironsworn.display.extremeResult' => 'Крайний исход!',
			'ironsworn.display.cursedDie' => 'Проклятый d10:',
			'ironsworn.display.curseTriggered' => 'ПРОКЛЯТИЕ СРАБОТАЛО!',
			'ironsworn.display.curseHint' => 'Возьмите карту из колоды проклятий или сверьтесь с таблицей проклятий',
			'ironsworn.display.burned' => 'Сожжён!',
			'ironsworn.display.match' => 'Дубль!',
			'ironsworn.dialog.rollKinds.action' => 'Действие',
			'ironsworn.dialog.rollKinds.progress' => 'Прогресс',
			'ironsworn.dialog.rollKinds.oracle' => 'Оракул',
			'ironsworn.dialog.rollKinds.yesNo' => 'Да/Нет',
			'ironsworn.dialog.rollKinds.cursed' => 'Проклятый',
			'ironsworn.dialog.rollKindHints.action' => '1d6 + атрибут против 2d10',
			'ironsworn.dialog.rollKindHints.progress' => 'Прогресс против 2d10',
			'ironsworn.dialog.rollKindHints.oracle' => 'Таблицы d6/d20/d100',
			'ironsworn.dialog.rollKindHints.yesNo' => 'Задать вопрос оракулу',
			'ironsworn.dialog.rollKindHints.cursed' => 'd10 из Sundered Isles',
			'ironsworn.dialog.stat' => 'Атрибут',
			'ironsworn.dialog.adds' => 'Бонусы',
			'ironsworn.dialog.actionInfo' => 'Бросьте 1d6 + атрибут + бонусы против 2d10 (кубы испытания).\n• Сильный успех: выше обоих кубов\n• Частичный успех: выше одного куба\n• Провал: не выше ни одного\n• Дубль: на обоих кубах испытания одно и то же число',
			'ironsworn.dialog.momentumBurn' => 'Сжечь импульс',
			'ironsworn.dialog.decreaseMomentum' => 'Уменьшить импульс',
			'ironsworn.dialog.increaseMomentum' => 'Увеличить импульс',
			'ironsworn.dialog.momentumHint' => 'Сожгите импульс, чтобы заменить результат действия значением импульса.',
			'ironsworn.dialog.progressScore' => 'Очки прогресса',
			'ironsworn.dialog.progressInfo' => 'Сравните очки прогресса (0–10) с 2d10 (кубы испытания).\nДля ходов «Исполнить клятву», «Достичь вехи» и других.\n• Сильный успех: выше обоих кубов\n• Частичный успех: выше одного куба\n• Провал: не выше ни одного',
			'ironsworn.dialog.oracleDice.d6' => 'Простые оракулы',
			'ironsworn.dialog.oracleDice.d20' => 'Оракулы персонажей',
			'ironsworn.dialog.oracleDice.d100' => 'Стандартные оракулы',
			'ironsworn.dialog.oracleInfo' => 'Бросок по таблицам оракулов Ironsworn/Starforged.\n• d6: простые таблицы (1–6)\n• d20: оракулы персонажей и существ\n• d100: стандартные процентные оракулы',
			'ironsworn.dialog.selectOdds' => 'Выберите шансы',
			'ironsworn.dialog.yesOnThreshold' => ({required Object threshold}) => '«Да» на ${threshold}+',
			'ironsworn.dialog.yesNoInfo' => 'Задайте оракулу вопрос, на который можно ответить «да» или «нет».\nБросьте d100 и сравните с порогом, который зависит от шансов.',
			'ironsworn.dialog.sunderedIsles' => 'Sundered Isles',
			'ironsworn.dialog.cursedTagline' => 'Проклятый куб делает броски оракула опаснее',
			'ironsworn.dialog.cursedInfo' => 'Бросьте d100 для оракула + проклятый d10.\n• 10 на проклятом кубе = срабатывает проклятие!\n• Возьмите карту из колоды проклятий или сверьтесь с таблицей проклятий.\nВ Sundered Isles так отражают сверхъестественную угрозу.',
			'ironsworn.dialog.preview.action' => ({required Object dice}) => '${dice} против 2d10',
			'ironsworn.dialog.preview.actionWithMomentum' => ({required Object dice, required Object momentum}) => '${dice} против 2d10 (И:${momentum})',
			'ironsworn.dialog.preview.progress' => ({required Object progress}) => '${progress} против 2d10',
			'ironsworn.dialog.preview.yesNo' => ({required Object odds}) => 'd100 ${odds}',
			'ironsworn.dialog.preview.cursed' => 'd100 + проклятый d10',
			'location.directions.north' => 'Север',
			'location.directions.northEast' => 'Северо-восток',
			'location.directions.east' => 'Восток',
			'location.directions.southEast' => 'Юго-восток',
			'location.directions.south' => 'Юг',
			'location.directions.southWest' => 'Юго-запад',
			'location.directions.west' => 'Запад',
			'location.directions.northWest' => 'Северо-запад',
			'location.directions.center' => 'Центр',
			'location.distances.center' => 'Центр',
			'location.distances.close' => 'Близко',
			'location.distances.far' => 'Далеко',
			'location.compassLetters.north' => 'С',
			'location.compassLetters.east' => 'В',
			'location.compassLetters.south' => 'Ю',
			'location.compassLetters.west' => 'З',
			'location.here' => 'Здесь (центр)',
			'location.compass' => ({required Object direction, required Object distance}) => '${direction}, ${distance}',
			'location.zoom' => ({required Object row, required Object column}) => 'Клетка сетки [${row},${column}]',
			'location.results.title' => 'Сетка локаций',
			'location.display.grid' => ({required Object row, required Object column}) => 'Сетка [${row},${column}]',
			'location.dialog.title' => 'Сетка локаций',
			'location.dialog.intro' => 'Сетка 5×5 в виде мишени. Бросьте 1d100 — получите и направление, и расстояние.',
			'location.dialog.compassTitle' => 'Метод компаса',
			'location.dialog.compassDescription' => 'Представьте, что ваш ПИ в центре. Бросок даёт:\n• Направление (С, Ю, В, З, СВ, СЗ, ЮВ, ЮЗ)\n• Расстояние (близко или далеко — по кольцу)',
			'location.dialog.compassUseFor' => 'Ближайший город, население гекса, дни пути, дороги',
			'location.dialog.zoomTitle' => 'Метод приближения',
			'location.dialog.zoomDescription' => 'Приближайтесь шаг за шагом:\n1. Сетка накрывает карту мира → бросок, чтобы приблизиться\n2. Сетка накрывает регион → ещё бросок\n3. Сетка накрывает поселение → бросок на здание\n4. Приближайтесь, пока не получите ответ',
			'location.dialog.zoomUseFor' => 'Удалённые события, места тайников с сокровищами',
			'location.dialog.roll' => 'Бросить 1d100',
			'meaning.adjectives.0' => 'Древний',
			'meaning.adjectives.1' => 'Предать',
			'meaning.adjectives.2' => 'Скрыть',
			'meaning.adjectives.3' => 'Опасный',
			'meaning.adjectives.4' => 'Полезный',
			'meaning.adjectives.5' => 'Громкий',
			'meaning.adjectives.6' => 'Могучий',
			'meaning.adjectives.7' => 'Раскрыть',
			'meaning.adjectives.8' => 'Преобразить',
			'meaning.adjectives.9' => 'Неожиданный',
			'meaning.adjectives.10' => 'Искусственный',
			'meaning.adjectives.11' => 'Пылающий',
			'meaning.adjectives.12' => 'Общаться',
			'meaning.adjectives.13' => 'Обмануть',
			'meaning.adjectives.14' => 'Грязный',
			'meaning.adjectives.15' => 'Неприятный',
			'meaning.adjectives.16' => 'Противостоять',
			'meaning.adjectives.17' => 'Мирный',
			'meaning.adjectives.18' => 'Ободряющий',
			'meaning.adjectives.19' => 'Особый',
			'meaning.nouns.0' => 'Бремя',
			'meaning.nouns.1' => 'Сложность',
			'meaning.nouns.2' => 'Конфликт',
			'meaning.nouns.3' => 'Контроль',
			'meaning.nouns.4' => 'Направление',
			'meaning.nouns.5' => 'Счастье',
			'meaning.nouns.6' => 'Память',
			'meaning.nouns.7' => 'Движение',
			'meaning.nouns.8' => 'Тень',
			'meaning.nouns.9' => 'Доверие',
			'meaning.nouns.10' => 'Помощь',
			'meaning.nouns.11' => 'Разрыв',
			'meaning.nouns.12' => 'Приказ',
			'meaning.nouns.13' => 'Задержка',
			'meaning.nouns.14' => 'Срок',
			'meaning.nouns.15' => 'Неудача',
			'meaning.nouns.16' => 'Схватка',
			'meaning.nouns.17' => 'Уход',
			'meaning.nouns.18' => 'Жертва',
			'meaning.nouns.19' => 'Порог',
			'meaning.phrase' => ({required Object adjective, required Object noun}) => '${adjective} · ${noun}',
			'meaning.results.title' => 'Поиск смысла',
			'monster.monsters.0.0' => 'Волк',
			'monster.monsters.0.1' => 'Ледяной мефит',
			'monster.monsters.0.2' => 'Зимний волк',
			'monster.monsters.0.3' => 'Йети',
			'monster.monsters.0.4' => 'Медведь-оборотень',
			'monster.monsters.1.0' => 'Скелет',
			'monster.monsters.1.1' => 'Скелет боевого коня',
			'monster.monsters.1.2' => 'Умертвие',
			'monster.monsters.1.3' => 'Кошмар',
			'monster.monsters.1.4' => 'Призрак',
			'monster.monsters.2.0' => 'Дроу',
			'monster.monsters.2.1' => 'Гигантский паук',
			'monster.monsters.2.2' => 'Квагот',
			'monster.monsters.2.3' => 'Фазовый паук',
			'monster.monsters.2.4' => 'Драук',
			'monster.monsters.3.0' => 'Гоблин',
			'monster.monsters.3.1' => 'Ворг',
			'monster.monsters.3.2' => 'Хобгоблин',
			'monster.monsters.3.3' => 'Багбир',
			'monster.monsters.3.4' => 'Хобгоблин-капитан',
			'monster.monsters.4.0' => 'Орк',
			'monster.monsters.4.1' => 'Орог',
			'monster.monsters.4.2' => 'Орк Глаз Груумша',
			'monster.monsters.4.3' => 'Тролль',
			'monster.monsters.4.4' => 'Вождь орков',
			'monster.monsters.5.0' => 'Кобольд',
			'monster.monsters.5.1' => 'Гигантская ласка',
			'monster.monsters.5.2' => 'Крылатый кобольд',
			'monster.monsters.5.3' => 'Стирж',
			'monster.monsters.5.4' => 'Молодой дракон',
			'monster.monsters.6.0' => 'Людоящер',
			'monster.monsters.6.1' => 'Гигантская ящерица',
			'monster.monsters.6.2' => 'Людоящер-шаман',
			'monster.monsters.6.3' => 'Гигантский крокодил',
			'monster.monsters.6.4' => 'Король людоящеров',
			'monster.monsters.7.0' => 'Зомби',
			'monster.monsters.7.1' => 'Упырь',
			'monster.monsters.7.2' => 'Мумия',
			'monster.monsters.7.3' => 'Зомби-огр',
			'monster.monsters.7.4' => 'Отродье вампира',
			'monster.monsters.8.0' => 'Чистокровный юань-ти',
			'monster.monsters.8.1' => 'Кокатрис',
			'monster.monsters.8.2' => 'Юань-ти проклинатель',
			'monster.monsters.8.3' => 'Василиск',
			'monster.monsters.8.4' => 'Медуза',
			'monster.monsters.9.0' => 'Гнолл',
			'monster.monsters.9.1' => 'Гигантская гиена',
			'monster.monsters.9.2' => 'Гнолл — вожак стаи',
			'monster.monsters.9.3' => 'Шакал-оборотень',
			'monster.monsters.9.4' => 'Ламия',
			'monster.monsters.10.0' => 'Веточная зараза',
			'monster.monsters.10.1' => 'Игольчатая зараза',
			'monster.monsters.10.2' => 'Лозовая зараза',
			'monster.monsters.10.3' => 'Ползучий холм',
			'monster.monsters.10.4' => 'Зелёная карга',
			'monster.monsters.11.0' => 'Бандит',
			'monster.monsters.11.1' => 'Головорез',
			'monster.monsters.11.2' => 'Разведчик',
			'monster.monsters.11.3' => 'Ветеран',
			'monster.monsters.11.4' => 'Главарь бандитов',
			'monster.halfCr' => ({required Object name}) => '${name} (½ CR)',
			'monster.doubleCr' => ({required Object name}) => '${name} (2× CR)',
			'monster.difficulties.easy' => 'Лёгкая (1–4)',
			'monster.difficulties.medium' => 'Средняя (5–8)',
			'monster.difficulties.hard' => 'Трудная (9–0)',
			'monster.difficulties.boss' => 'Босс (дубль)',
			'monster.results.encounterTitle' => 'Встреча с монстром',
			'monster.results.tracksTitle' => 'Следы монстра',
			'monster.results.tracks' => ({required Object tracks, required Object modifier}) => '${tracks} (модификатор: ${modifier})',
			'monster.results.deadly' => ({required Object monster}) => '${monster} 💀',
			'monster.results.doubles' => ({required Object monster}) => '${monster} (дубль!)',
			'monster.results.boss' => ({required Object name}) => '1× ${name} (босс)',
			'monster.results.count' => ({required Object count, required Object name}) => '${count}× ${name}',
			'monster.results.listSeparator' => ', ',
			'monster.results.noMonsters' => 'Нет монстров',
			'monster.results.summaryBoss' => ({required Object name}) => '1× ${name} (босс)',
			'monster.results.summaryCount' => ({required Object count, required Object name}) => '${count}× ${name}',
			'monster.results.noMonstersAppeared' => 'Монстры не появились',
			'monster.display.fullEncounter' => 'ПОЛНАЯ ВСТРЕЧА',
			'monster.display.encounter' => 'ВСТРЕЧА',
			'monster.display.tracks' => 'СЛЕДЫ',
			'monster.display.rowDice' => ({required Object dice}) => 'Строка ${dice}: ',
			'monster.display.difficultyDice' => ({required Object dice}) => 'Сложн. ${dice}: ',
			'monster.display.forestBlights' => 'ЛЕС→ЗАРАЗЫ',
			'monster.display.doubles' => 'ДУБЛЬ!',
			'monster.display.deadly' => 'СМЕРТЕЛЬНО',
			'monster.display.noMonsters' => 'Монстры не появились (у всех выпал 0)',
			'monster.display.modifier' => ({required Object modifier}) => 'Модификатор: ${modifier}',
			'monster.dialog.title' => 'Встреча с монстром',
			'monster.dialog.environment' => ({required Object name, required Object formula}) => 'Местность: ${name} (${formula})',
			'monster.dialog.fromWilderness' => ({required Object area}) => 'Из диких земель: ${area}',
			'monster.dialog.selectEnvironment' => 'Выберите местность',
			'monster.dialog.environmentOption' => ({required Object number, required Object name, required Object formula}) => '${number}. ${name} (${formula})',
			'monster.dialog.fullEncounter' => 'Полная встреча (по местности)',
			'monster.dialog.fullEncounterHint' => ({required Object formula}) => 'Строка (${formula}) + сложность (2d10) + число (1d6-1@)',
			'monster.dialog.quickRolls' => 'Быстрые броски',
			'monster.dialog.deadlyExplanation' => 'Смертельно, если сумма CR > суммы уровней ÷ (2 при уровне выше 4, иначе 4) или CR любого монстра > уровня',
			'monster.dialog.rollEncounter' => 'Бросить встречу',
			'monster.dialog.rollEncounterHint' => '2d10 на строку и сложность\nдубль — босс',
			'monster.dialog.rollTracks' => 'Бросить следы',
			'monster.dialog.rollTracksHint' => '1d6-1@ с помехой',
			'monster.dialog.byDifficulty' => 'По сложности',
			'monster.dialog.boss' => 'Босс',
			'monster.dialog.easyHint' => 'Монстры с низким CR',
			'monster.dialog.mediumHint' => 'Обычный CR',
			'monster.dialog.hardHint' => 'Монстры с высоким CR',
			'monster.dialog.bossHint' => 'Легендарный монстр',
			'monster.dialog.specialRows' => 'Особые строки',
			'monster.dialog.naturePlants' => '* (Природа/растения)',
			'monster.dialog.naturePlantsHint' => 'Заразы, карги, растительные существа',
			'monster.dialog.humanoids' => '** (Гуманоиды)',
			'monster.dialog.humanoidsHint' => 'Бандиты, разведчики, ветераны',
			'names.syllables.column1.0' => 'а',
			'names.syllables.column1.1' => 'э',
			'names.syllables.column1.2' => 'и',
			'names.syllables.column1.3' => 'о',
			'names.syllables.column1.4' => 'у',
			'names.syllables.column1.5' => 'де',
			'names.syllables.column1.6' => 'ка',
			'names.syllables.column1.7' => 'ли',
			'names.syllables.column1.8' => 'ма',
			'names.syllables.column1.9' => 'ро',
			'names.syllables.column1.10' => 'бе',
			'names.syllables.column1.11' => 'да',
			'names.syllables.column1.12' => 'ки',
			'names.syllables.column1.13' => 'ле',
			'names.syllables.column1.14' => 'ми',
			'names.syllables.column1.15' => 'не',
			'names.syllables.column1.16' => 'ру',
			'names.syllables.column1.17' => 'си',
			'names.syllables.column1.18' => 'та',
			'names.syllables.column1.19' => 'то',
			'names.syllables.column1Alt.0' => 'фа',
			'names.syllables.column1Alt.1' => 'пе',
			'names.syllables.column1Alt.2' => 'ви',
			'names.syllables.column1Alt.3' => 'но',
			'names.syllables.column1Alt.4' => 'су',
			'names.syllables.column2.0' => 'хал',
			'names.syllables.column2.1' => 'рис',
			'names.syllables.column2.2' => 'дел',
			'names.syllables.column2.3' => 'мор',
			'names.syllables.column2.4' => 'бар',
			'names.syllables.column2.5' => 'нет',
			'names.syllables.column2.6' => 'кел',
			'names.syllables.column2.7' => 'лим',
			'names.syllables.column2.8' => 'тур',
			'names.syllables.column2.9' => 'пен',
			'names.syllables.column2.10' => 'ронд',
			'names.syllables.column2.11' => 'кай',
			'names.syllables.column2.12' => 'джам',
			'names.syllables.column2.13' => 'ваш',
			'names.syllables.column2.14' => 'заб',
			'names.syllables.column2.15' => 'йос',
			'names.syllables.column2.16' => 'гран',
			'names.syllables.column2.17' => 'чед',
			'names.syllables.column2.18' => 'сарк',
			'names.syllables.column2.19' => 'кик',
			'names.syllables.column3.0' => 'ан',
			'names.syllables.column3.1' => 'ар',
			'names.syllables.column3.2' => 'ер',
			'names.syllables.column3.3' => 'иан',
			'names.syllables.column3.4' => 'ик',
			'names.syllables.column3.5' => 'ин',
			'names.syllables.column3.6' => 'о',
			'names.syllables.column3.7' => 'он',
			'names.syllables.column3.8' => 'ор',
			'names.syllables.column3.9' => 'ус',
			'names.syllables.column3.10' => 'а',
			'names.syllables.column3.11' => 'ея',
			'names.syllables.column3.12' => 'ая',
			'names.syllables.column3.13' => 'елль',
			'names.syllables.column3.14' => 'ене',
			'names.syllables.column3.15' => 'есс',
			'names.syllables.column3.16' => 'етта',
			'names.syllables.column3.17' => 'ис',
			'names.syllables.column3.18' => 'ид',
			'names.syllables.column3.19' => 'оса',
			'names.suffixes.o' => 'о',
			'names.suffixes.a' => 'а',
			'names.suffixes.i' => 'и',
			'names.styles.neutral' => 'Нейтральное',
			'names.styles.masculine' => 'Мужское (@-)',
			'names.styles.feminine' => 'Женское (@+)',
			'names.methods.simple' => 'Простой (3d20)',
			'names.methods.column1' => 'Только колонка 1',
			'names.methods.pattern' => 'Шаблон',
			'names.results.title' => ({required Object method}) => 'Генератор имён (${method})',
			'names.results.patternTitle' => ({required Object style, required Object pattern}) => 'Генератор имён (${style}, шаблон: ${pattern})',
			'names.display.masculine' => '♂ Муж.',
			'names.display.feminine' => '♀ Жен.',
			'names.display.pattern' => ({required Object pattern}) => 'Шаблон: ${pattern}',
			'names.display.column' => ({required Object column}) => 'К${column}',
			'names.display.suffix' => 'СУФФИКС',
			'names.display.methodSimple' => 'Метод: 3d20 по колонкам 1-2-3',
			'names.display.methodColumn1' => 'Метод: 3d20 только по колонке 1',
			'names.dialog.title' => 'Генератор имён',
			'names.dialog.simpleMethod' => 'Простой метод',
			'names.dialog.simpleMethodHint' => 'Быстрые случайные имена на 3d20',
			'names.dialog.allColumns' => '3d20 (колонки 1, 2, 3)',
			'names.dialog.allColumnsHint' => 'Бросок по всем трём колонкам',
			'names.dialog.column1Only' => '3d20 (только колонка 1)',
			'names.dialog.column1OnlyHint' => 'Три броска по колонке 1',
			'names.dialog.patternMethod' => 'Метод шаблонов',
			'names.dialog.patternMethodHint' => 'Имена по колонке шаблонов',
			'names.dialog.neutral' => 'Нейтральное',
			'names.dialog.neutralHint' => '1d20 на шаблон',
			'names.dialog.masculine' => 'Мужское',
			'names.dialog.masculineHint' => '@- (помеха)',
			'names.dialog.feminine' => 'Женское',
			'names.dialog.feminineHint' => '@+ (преимущество)',
			'names.dialog.examples' => 'Примеры',
			'names.dialog.examplesText' => '• Простое: Толимея, Майосид, Ненетар\n• Мужское: Осума, Ликел, Рисан\n• Женское: Недели, Эйоси, Кисора',
			'nextScene.sceneTypes.normal' => 'Обычная',
			'nextScene.sceneTypes.alterAdd' => 'Изменённая (добавить фокус)',
			'nextScene.sceneTypes.alterRemove' => 'Изменённая (убрать фокус)',
			'nextScene.sceneTypes.interruptFavorable' => 'Прерывание (благоприятное)',
			'nextScene.sceneTypes.interruptUnfavorable' => 'Прерывание (неблагоприятное)',
			'nextScene.sceneDescriptions.normal' => 'Сцена идёт так, как вы ожидали.',
			'nextScene.sceneDescriptions.alterAdd' => 'Сцена меняется — добавьте элемент. Бросьте по таблице Фокуса.',
			'nextScene.sceneDescriptions.alterRemove' => 'Сцена меняется — уберите элемент. Бросьте по таблице Фокуса.',
			'nextScene.sceneDescriptions.interruptFavorable' => 'Ожидаемую сцену прерывает что-то благоприятное. Бросьте по таблице Сюжетных поворотов.',
			'nextScene.sceneDescriptions.interruptUnfavorable' => 'Ожидаемую сцену прерывает что-то неблагоприятное. Бросьте по таблице Сюжетных поворотов.',
			'nextScene.followUps.focus' => 'Фокус',
			'nextScene.followUps.plotPoint' => 'Сюжетный поворот',
			'nextScene.focuses.0' => 'Враг',
			'nextScene.focuses.1' => 'Существо',
			'nextScene.focuses.2' => 'Событие',
			'nextScene.focuses.3' => 'Местность',
			'nextScene.focuses.4' => 'Община',
			'nextScene.focuses.5' => 'Персонаж',
			'nextScene.focuses.6' => 'Сведения',
			'nextScene.focuses.7' => 'Локация',
			'nextScene.focuses.8' => 'Предмет',
			'nextScene.focuses.9' => 'Союзник',
			'nextScene.alterGuidance.alterAdd' => 'Введите этот элемент в сцену или сделайте его заметнее.',
			'nextScene.alterGuidance.alterRemove' => 'Ослабьте влияние этого элемента на сцену или уберите его.',
			'nextScene.alterExamples.alterAdd.ally.focus' => 'Союзник',
			'nextScene.alterExamples.alterAdd.ally.text' => 'Неожиданно появляется друг',
			_ => null,
		} ?? switch (path) {
			'nextScene.alterExamples.alterAdd.enemy.focus' => 'Враг',
			'nextScene.alterExamples.alterAdd.enemy.text' => 'В сцене появляется соперник',
			'nextScene.alterExamples.alterAdd.environment.focus' => 'Местность',
			'nextScene.alterExamples.alterAdd.environment.text' => 'Погода или рельеф начинают играть роль',
			'nextScene.alterExamples.alterRemove.environmentArctic.focus' => 'Местность → Арктика',
			'nextScene.alterExamples.alterRemove.environmentArctic.text' => 'Утро выдалось жарким: вместо снега ясное небо',
			'nextScene.alterExamples.alterRemove.enemy.focus' => 'Враг',
			'nextScene.alterExamples.alterRemove.enemy.text' => 'Вашего врага нет на месте, или он отвлёкся',
			'nextScene.alterExamples.alterRemove.community.focus' => 'Община',
			'nextScene.alterExamples.alterRemove.community.text' => 'Привычной толпы нет',
			'nextScene.results.title' => 'Следующая сцена',
			'nextScene.results.focusTitle' => 'Фокус',
			'nextScene.results.withFollowUp' => ({required Object scene, required Object followUp}) => '${scene} → ${followUp}',
			'nextScene.display.rollFollowUp' => ({required Object table}) => '→ Бросьте: ${table}',
			'nextScene.display.focusLabel' => 'Фокус: ',
			'nextScene.display.addFocus' => ({required Object focus}) => 'Добавьте в сцену: «${focus}»',
			'nextScene.display.removeFocus' => ({required Object focus}) => 'Уберите из сцены: «${focus}»',
			'nextScene.display.examples' => 'Примеры:',
			'nextScene.display.exampleFocus' => ({required Object focus}) => '${focus}: ',
			'nextScene.dialog.title' => 'Следующая сцена',
			'nextScene.dialog.intro' => 'Проверьте, какой будет следующая сцена. Бросьте 2dF: сцена пойдёт как обычно, изменится или прервётся.',
			'nextScene.dialog.rollTransition' => 'Бросить переход сцены',
			'nextScene.dialog.quickRoll' => 'Быстрый бросок (2dF)',
			'nextScene.dialog.quickRollHint' => 'Только тип сцены, дальше бросайте вручную',
			'nextScene.dialog.fullRoll' => 'Полный бросок (авто)',
			'nextScene.dialog.fullRollHint' => 'Сам бросает фокус (изменение) или сюжетный поворот (прерывание)',
			'nextScene.dialog.fullRollSimpleHint' => 'Сам бросает модификатор + идею (изменение) или сюжетный поворот (прерывание)',
			'nextScene.dialog.followUpTables' => 'Таблицы для продолжения',
			'nextScene.dialog.focus' => 'Фокус',
			'nextScene.dialog.modPlusIdea' => 'Мод + идея',
			'nextScene.dialog.transitions' => 'Переходы сцен 2dF',
			'nextScene.dialog.alterAdd' => 'Изменение (+)',
			'nextScene.dialog.alterAddHint' => 'Бросьте фокус: введите этот элемент в сцену или сделайте его заметнее',
			'nextScene.dialog.alterRemove' => 'Изменение (−)',
			'nextScene.dialog.alterRemoveHint' => 'Бросьте фокус: ослабьте влияние этого элемента на сцену или уберите его',
			'nextScene.dialog.interruptFavorable' => 'Прерывание (+)',
			'nextScene.dialog.interruptUnfavorable' => 'Прерывание (−)',
			'nextScene.dialog.anyBlank' => 'Любой ○',
			'nextScene.dialog.normalOutcome' => '= Обычная (идёт как ожидалось)',
			'nextScene.dialog.simpleMode' => 'Простой режим: для изменения бросайте модификатор + идею вместо фокуса',
			'nextScene.dialog.exampleTitle' => 'Пример: ПИ снимает комнату и ждёт, что проснётся утром',
			'nextScene.dialog.exampleTypes.normal' => 'Обычн.',
			'nextScene.dialog.exampleTypes.alterAdd' => 'Изм.+',
			'nextScene.dialog.exampleTypes.alterRemove' => 'Изм.−',
			'nextScene.dialog.exampleTypes.interruptFavorable' => 'Пр. (+)',
			'nextScene.dialog.exampleTypes.interruptUnfavorable' => 'Пр. (−)',
			'nextScene.dialog.exampleResults.normal' => 'Просыпается, как и ждал.',
			'nextScene.dialog.exampleResults.alterAdd' => '«Союзник» → в дверь стучит друг.',
			'nextScene.dialog.exampleResults.alterRemove' => '«Арктика» → жара, лавки закрыты.',
			'nextScene.dialog.exampleResults.interruptFavorable' => '«Подкрепление» → шериф ловит вора.',
			'nextScene.dialog.exampleResults.interruptUnfavorable' => '«Битва» → приходит убийца!',
			'npcAction.personalities.0' => 'Осторожность',
			'npcAction.personalities.1' => 'Любопытство',
			'npcAction.personalities.2' => 'Беспечность',
			'npcAction.personalities.3' => 'Собранность',
			'npcAction.personalities.4' => 'Сдержанность',
			'npcAction.personalities.5' => 'Общительность',
			'npcAction.personalities.6' => 'Придирчивость',
			'npcAction.personalities.7' => 'Сострадание',
			'npcAction.personalities.8' => 'Уверенность',
			'npcAction.personalities.9' => 'Чувствительность',
			'npcAction.needs.0' => 'Пропитание',
			'npcAction.needs.1' => 'Кров',
			'npcAction.needs.2' => 'Восстановление',
			'npcAction.needs.3' => 'Безопасность',
			'npcAction.needs.4' => 'Стабильность',
			'npcAction.needs.5' => 'Дружба',
			'npcAction.needs.6' => 'Принятие',
			'npcAction.needs.7' => 'Статус',
			'npcAction.needs.8' => 'Признание',
			'npcAction.needs.9' => 'Самореализация',
			'npcAction.motives.history' => 'Прошлое',
			'npcAction.motives.family' => 'Семья',
			'npcAction.motives.experience' => 'Опыт',
			'npcAction.motives.flaws' => 'Недостатки',
			'npcAction.motives.reputation' => 'Репутация',
			'npcAction.motives.superiors' => 'Начальство',
			'npcAction.motives.wealth' => 'Богатство',
			'npcAction.motives.equipment' => 'Снаряжение',
			'npcAction.motives.treasure' => 'Сокровища',
			'npcAction.motives.focus' => 'Фокус',
			'npcAction.actions.0' => 'Неоднозначное действие',
			'npcAction.actions.1' => 'Говорит',
			'npcAction.actions.2' => 'Продолжает',
			'npcAction.actions.3' => 'Действует: в интересах ПИ',
			'npcAction.actions.4' => 'Самое логичное',
			'npcAction.actions.5' => 'Что-то даёт',
			'npcAction.actions.6' => 'Завершает встречу',
			'npcAction.actions.7' => 'Действует: в своих интересах',
			'npcAction.actions.8' => 'Что-то забирает',
			'npcAction.actions.9' => 'Вступает в бой',
			'npcAction.combatActions.0' => 'Защита',
			'npcAction.combatActions.1' => 'Смена цели',
			'npcAction.combatActions.2' => 'Захват',
			'npcAction.combatActions.3' => 'Запугивание',
			'npcAction.combatActions.4' => 'Преимущество',
			'npcAction.combatActions.5' => 'Слаженность',
			'npcAction.combatActions.6' => 'Приманка',
			'npcAction.combatActions.7' => 'Разрушение',
			'npcAction.combatActions.8' => 'Точность',
			'npcAction.combatActions.9' => 'Мощь',
			'npcAction.columns.personality' => 'Характер',
			'npcAction.columns.need' => 'Потребность',
			'npcAction.columns.motive' => 'Мотив/тема',
			'npcAction.columns.action' => 'Действие',
			'npcAction.columns.combat' => 'Бой',
			'npcAction.needSkews.none' => 'Нет',
			'npcAction.needSkews.primitive' => '@- Базовая',
			'npcAction.needSkews.complex' => '@+ Сложная',
			'npcAction.results.columnTitle' => ({required Object column}) => '${column} НИП',
			'npcAction.results.titleWithOptions' => ({required Object title, required Object options}) => '${title} (${options})',
			'npcAction.results.passive' => 'Пассивный',
			'npcAction.results.active' => 'Активный',
			'npcAction.results.motiveTitle' => 'Мотив НИП',
			'npcAction.results.simpleProfileTitle' => 'Простой профиль НИП',
			'npcAction.results.fullProfileTitle' => 'Полный профиль НИП',
			'npcAction.results.titleWithNeedSkew' => ({required Object title, required Object skew}) => '${title} (потребность: ${skew})',
			'npcAction.results.dualPersonalityTitle' => 'Двойственный характер',
			'npcAction.results.complexTitle' => 'Сложный НИП',
			'npcAction.results.dualPersonality' => ({required Object primary, required Object secondary}) => '${primary}, но ${secondary}',
			'npcAction.results.samePersonality' => ({required Object personality}) => '${personality} до крайности',
			'npcAction.results.followUp' => ({required Object from, required Object to}) => '${from} → ${to}',
			'npcAction.results.profile' => ({required Object personality, required Object need, required Object motive}) => '${personality} / ${need} / ${motive}',
			'npcAction.results.namedProfile' => ({required Object name, required Object profile}) => '${name}: ${profile}',
			'npcAction.results.property' => ({required Object property, required Object intensity}) => '${property} (${intensity})',
			'npcAction.results.properties' => ({required Object first, required Object second}) => '${first} + ${second}',
			'npcAction.display.motive' => 'Мотив',
			'npcAction.display.profileBadge' => 'ПРОФИЛЬ НИП',
			'npcAction.display.complexBadge' => 'СЛОЖНЫЙ НИП',
			'npcAction.display.dicePersonality' => 'Хар',
			'npcAction.display.diceNeed' => 'Потр',
			'npcAction.display.diceMotive' => 'Мот',
			'npcAction.display.diceColor' => 'Цвет',
			'npcAction.display.diceProperties' => 'Св-ва',
			'npcAction.display.personality' => 'Характер',
			'npcAction.display.need' => 'Потребность',
			'npcAction.display.color' => 'Цвет',
			'npcAction.display.properties' => 'Свойства',
			'npcAction.display.rowLabel' => ({required Object label}) => '${label}:',
			'npcAction.display.propertyList' => ({required Object first, required Object second}) => '${first}, ${second}',
			'npcAction.dialog.title' => 'НИП',
			'npcAction.dialog.headerFormula' => 'Настр: d10А/6П; Конт: @+А/-П',
			'npcAction.dialog.headerHits' => 'ЧУ: смена конт.; СУ: смена конт. и +/-1',
			'npcAction.dialog.creation' => 'Создание НИП',
			'npcAction.dialog.needSkewHint' => 'Смещение потребности (людям — @+, монстрам — @-)',
			'npcAction.dialog.complexInfo' => 'Сложные НИП (спутники, важные персонажи):\nИмя + 2 черты характера + потребность + мотив + цвет + 2 свойства.\nЛюдям — @+, монстрам — @-.',
			'npcAction.dialog.complexPerson' => 'Сложный НИП (человек)',
			'npcAction.dialog.complexPersonHint' => 'Имя + 2 черты + потребность@+ + мотив + цвет + свойства',
			'npcAction.dialog.complexMonster' => 'Сложный НИП (монстр)',
			'npcAction.dialog.complexMonsterHint' => 'Имя + 2 черты + потребность@- + мотив + цвет + свойства',
			'npcAction.dialog.profileOnly' => 'Только профиль (без имени)',
			'npcAction.dialog.profileOnlyHint' => ({required Object need}) => '2 черты + ${need} + мотив + цвет + свойства',
			'npcAction.dialog.need' => 'потребность',
			'npcAction.dialog.needWithSkew' => ({required Object skew}) => 'потребность ${skew}',
			'npcAction.dialog.dieWithSkew' => ({required Object die, required Object skew}) => '${die} ${skew}',
			'npcAction.dialog.individualRolls' => 'Отдельные броски',
			'npcAction.dialog.personality' => 'Характер',
			'npcAction.dialog.personalityHint' => 'd10 — бросьте дважды: основная и второстепенная черта',
			'npcAction.dialog.dualPersonality' => 'Двойственный характер',
			'npcAction.dialog.dualPersonalityHint' => '2d10 — «Основная, но второстепенная» (например, «Уверенность, но Сдержанность»)',
			'npcAction.dialog.motive' => 'Мотив / тема',
			'npcAction.dialog.motiveHint' => 'd10 — сам бросает по таблицам «Прошлое» и «Фокус»',
			'npcAction.dialog.actionTable' => 'Таблица действий',
			'npcAction.dialog.actionInfo' => 'Настрой (постоянный): пассивный = d6, активный = d10\nКонтекст (меняется): активный = @+, пассивный = @-',
			'npcAction.dialog.dispositionLabel' => 'Настр: ',
			'npcAction.dialog.contextLabel' => 'Конт: ',
			'npcAction.dialog.passiveD6' => 'Пассивный (d6)',
			'npcAction.dialog.activeD10' => 'Активный (d10)',
			'npcAction.dialog.passiveDisadvantage' => 'Пассивный (@-)',
			'npcAction.dialog.activeAdvantage' => 'Активный (@+)',
			'npcAction.dialog.rollAction' => 'Бросить действие',
			'npcAction.dialog.rollHint' => ({required Object dice, required Object first, required Object second}) => '${dice} — ${first} / ${second}',
			'npcAction.dialog.modes.passive' => 'пассивно',
			'npcAction.dialog.modes.active' => 'активно',
			'npcAction.dialog.modes.defensive' => 'оборона',
			'npcAction.dialog.modes.offensive' => 'наступление',
			'npcAction.dialog.combatTable' => 'Таблица боя',
			'npcAction.dialog.combatInfo' => 'Фокус: пассивный = d6 (предупреждения), активный = d10 (полноценный бой)\nЦель: оборона = @-, наступление = @+',
			'npcAction.dialog.focusLabel' => 'Фокус: ',
			'npcAction.dialog.objectiveLabel' => 'Цель: ',
			'npcAction.dialog.defensive' => 'Оборона (@-)',
			'npcAction.dialog.offensive' => 'Наступление (@+)',
			'npcAction.dialog.rollCombat' => 'Бросить бой',
			'npcAction.dialog.socialCheckTitle' => 'Последствия социальной проверки:',
			'npcAction.dialog.socialCheckEffects' => '• Частичный успех: смените контекст (активный ↔ пассивный)\n• Сильный успех: смените контекст И дайте +/-1 к броску',
			'payThePrice.consequences.0' => 'У действия непредвиденные последствия',
			'payThePrice.consequences.1' => 'Положение ухудшается',
			'payThePrice.consequences.2' => 'Задержка / невыгодное положение',
			'payThePrice.consequences.3' => 'Приходится действовать против своих намерений',
			'payThePrice.consequences.4' => 'Появилась новая опасность / новый враг',
			'payThePrice.consequences.5' => 'Человек / община под угрозой',
			'payThePrice.consequences.6' => 'Разлука с кем-то / потеря чего-то',
			'payThePrice.consequences.7' => 'Ценное потеряно / уничтожено',
			'payThePrice.consequences.8' => 'Внезапное осложнение',
			'payThePrice.consequences.9' => 'Тот, кому вы доверяли, предаёт вас',
			'payThePrice.majorTwists.0' => 'Ваши действия на руку врагу',
			'payThePrice.majorTwists.1' => 'Допущение неверно',
			'payThePrice.majorTwists.2' => 'Раскрыта мрачная тайна',
			'payThePrice.majorTwists.3' => 'У врага новые союзники',
			'payThePrice.majorTwists.4' => 'У врага с вами общая цель',
			'payThePrice.majorTwists.5' => 'Всё это был отвлекающий манёвр',
			'payThePrice.majorTwists.6' => 'Раскрыт тайный союз',
			'payThePrice.majorTwists.7' => 'Кто-то неожиданно возвращается',
			'payThePrice.majorTwists.8' => 'Несвязанные события оказались связаны',
			'payThePrice.majorTwists.9' => 'Вы опоздали',
			'payThePrice.results.consequenceTitle' => 'Плата за провал',
			'payThePrice.results.majorTwistTitle' => 'Крутой поворот',
			'payThePrice.display.consequenceBadge' => 'ПЛАТА ЗА ПРОВАЛ',
			'payThePrice.display.majorTwistBadge' => 'КРУТОЙ ПОВОРОТ',
			'payThePrice.dialog.title' => 'Плата за провал',
			'payThePrice.dialog.intro' => 'Вы провалили испытание. Пора платить! Этот бросок покажет, чем обернётся неудача.',
			'payThePrice.dialog.rollConsequence' => 'Плата за провал',
			'payThePrice.dialog.rollConsequenceHint' => 'Обычное последствие (1d10)',
			'payThePrice.dialog.possibleOutcomes' => 'Возможные исходы:',
			'payThePrice.dialog.outcomeChips.0' => 'Побочный эффект',
			'payThePrice.dialog.outcomeChips.1' => 'Стало хуже',
			'payThePrice.dialog.outcomeChips.2' => 'Задержка',
			'payThePrice.dialog.outcomeChips.3' => 'Против воли',
			'payThePrice.dialog.outcomeChips.4' => 'Новая угроза',
			'payThePrice.dialog.outcomeChips.5' => 'Люди в опасности',
			'payThePrice.dialog.outcomeChips.6' => 'Разлука',
			'payThePrice.dialog.outcomeChips.7' => 'Потеря',
			'payThePrice.dialog.outcomeChips.8' => 'Осложнение',
			'payThePrice.dialog.outcomeChips.9' => 'Предательство',
			'payThePrice.dialog.majorTwistHint' => 'При провале с дублем или критическом провале бросайте на крутой поворот:',
			'payThePrice.dialog.rollMajorTwist' => 'Крутой поворот',
			'payThePrice.dialog.rollMajorTwistHint' => 'Последствие критического провала (1d10)',
			'payThePrice.dialog.possibleTwists' => 'Возможные повороты:',
			'payThePrice.dialog.twistChips.0' => 'На руку врагу',
			'payThePrice.dialog.twistChips.1' => 'Ложное допущение',
			'payThePrice.dialog.twistChips.2' => 'Мрачная тайна',
			'payThePrice.dialog.twistChips.3' => 'Союзники врага',
			'payThePrice.dialog.twistChips.4' => 'Общая цель',
			'payThePrice.dialog.twistChips.5' => 'Отвлечение',
			'payThePrice.dialog.twistChips.6' => 'Тайный союз',
			'payThePrice.dialog.twistChips.7' => 'Кто-то вернулся',
			'payThePrice.dialog.twistChips.8' => 'Всё связано',
			'payThePrice.dialog.twistChips.9' => 'Слишком поздно',
			'plotPoint.categories.action' => 'Действие',
			'plotPoint.categories.tension' => 'Напряжение',
			'plotPoint.categories.mystery' => 'Загадка',
			'plotPoint.categories.social' => 'Общество',
			'plotPoint.categories.personal' => 'Личное',
			'plotPoint.events.action.0' => 'Похищение',
			'plotPoint.events.action.1' => 'Преграда',
			'plotPoint.events.action.2' => 'Битва',
			'plotPoint.events.action.3' => 'Погоня',
			'plotPoint.events.action.4' => 'Побочный ущерб',
			'plotPoint.events.action.5' => 'Крушение',
			'plotPoint.events.action.6' => 'Кульминация',
			'plotPoint.events.action.7' => 'Отвлечение',
			'plotPoint.events.action.8' => 'Вред',
			'plotPoint.events.action.9' => 'Обострение',
			'plotPoint.events.tension.0' => 'Выбор',
			'plotPoint.events.tension.1' => 'Истощение',
			'plotPoint.events.tension.2' => 'Враг',
			'plotPoint.events.tension.3' => 'Запугивание',
			'plotPoint.events.tension.4' => 'Ночь',
			'plotPoint.events.tension.5' => 'На виду',
			'plotPoint.events.tension.6' => 'Повторение',
			'plotPoint.events.tension.7' => 'Глушь',
			'plotPoint.events.tension.8' => 'Тёмное дело',
			'plotPoint.events.tension.9' => 'В ловушке',
			'plotPoint.events.mystery.0' => 'Иной вариант',
			'plotPoint.events.mystery.1' => 'Поведение',
			'plotPoint.events.mystery.2' => 'Взаимосвязь',
			'plotPoint.events.mystery.3' => 'Сведения',
			'plotPoint.events.mystery.4' => 'Перехват',
			'plotPoint.events.mystery.5' => 'Удача',
			'plotPoint.events.mystery.6' => 'Возвращение',
			'plotPoint.events.mystery.7' => 'Откровение',
			'plotPoint.events.mystery.8' => 'Тайна',
			'plotPoint.events.mystery.9' => 'Источник',
			'plotPoint.events.social.0' => 'Соглашение',
			'plotPoint.events.social.1' => 'Сборище',
			'plotPoint.events.social.2' => 'Власть',
			'plotPoint.events.social.3' => 'Несостоятельность',
			'plotPoint.events.social.4' => 'Несправедливость',
			'plotPoint.events.social.5' => 'Проступок',
			'plotPoint.events.social.6' => 'Изгой',
			'plotPoint.events.social.7' => 'Чужак',
			'plotPoint.events.social.8' => 'Подкрепление',
			'plotPoint.events.social.9' => 'Спаситель',
			'plotPoint.events.personal.0' => 'Вражда',
			'plotPoint.events.personal.1' => 'Связь',
			'plotPoint.events.personal.2' => 'Подопечный',
			'plotPoint.events.personal.3' => 'Мораль',
			'plotPoint.events.personal.4' => 'Бегство',
			'plotPoint.events.personal.5' => 'Друг',
			'plotPoint.events.personal.6' => 'Помощь',
			'plotPoint.events.personal.7' => 'Дом',
			'plotPoint.events.personal.8' => 'Унижение',
			'plotPoint.events.personal.9' => 'Предложение',
			'plotPoint.results.title' => 'Прерывание / Сюжетный поворот',
			'plotPoint.results.summary' => ({required Object category, required Object event}) => '${category}: ${event}',
			'quest.objectives.0' => 'Обрести',
			'quest.objectives.1' => 'Создать',
			'quest.objectives.2' => 'Доставить',
			'quest.objectives.3' => 'Уничтожить',
			'quest.objectives.4' => 'Добыть',
			'quest.objectives.5' => 'Проникнуть',
			'quest.objectives.6' => 'Расследовать',
			'quest.objectives.7' => 'Договориться',
			'quest.objectives.8' => 'Защитить',
			'quest.objectives.9' => 'Выжить',
			'quest.descriptions.0' => 'в забвении',
			'quest.descriptions.1' => 'в холоде',
			'quest.descriptions.2' => 'в ярких красках',
			'quest.descriptions.3' => 'со связями',
			'quest.descriptions.4' => 'во тьме',
			'quest.descriptions.5' => 'на нашей стороне',
			'quest.descriptions.6' => 'в секрете',
			'quest.descriptions.7' => 'под чарами',
			'quest.descriptions.8' => 'вдали',
			'quest.descriptions.9' => 'с ранами',
			'quest.focuses.enemy' => 'Враг',
			'quest.focuses.monster' => 'Существо',
			'quest.focuses.event' => 'Событие',
			'quest.focuses.environment' => 'Местность',
			'quest.focuses.community' => 'Община',
			'quest.focuses.person' => 'Персонаж',
			'quest.focuses.information' => 'Сведения',
			'quest.focuses.location' => 'Локация',
			'quest.focuses.object' => 'Предмет',
			'quest.focuses.ally' => 'Союзник',
			'quest.prepositions.0' => 'Вокруг',
			'quest.prepositions.1' => 'Позади',
			'quest.prepositions.2' => 'Впереди',
			'quest.prepositions.3' => 'Рядом',
			'quest.prepositions.4' => 'Наверху',
			'quest.prepositions.5' => 'На месте',
			'quest.prepositions.6' => 'Из',
			'quest.prepositions.7' => 'Внутри',
			'quest.prepositions.8' => 'Снаружи',
			'quest.prepositions.9' => 'Под',
			'quest.locations.community' => 'Община',
			'quest.locations.dungeonFeature' => 'Ориентир в подземелье',
			'quest.locations.dungeon' => 'Подземелье',
			'quest.locations.environment' => 'Местность',
			'quest.locations.event' => 'Событие',
			'quest.locations.naturalHazard' => 'Природная опасность',
			'quest.locations.outpost' => 'Аванпост',
			'quest.locations.settlement' => 'Поселение',
			'quest.locations.transportation' => 'Транспорт',
			'quest.locations.wildernessFeature' => 'Ориентир в диких землях',
			'quest.sentence' => ({required Object objective, required Object focus, required Object description, required Object preposition, required Object location}) => '${objective}: ${focus} ${description}. ${preposition}: ${location}',
			'quest.expanded' => ({required Object entry, required Object value}) => '${entry} (${value})',
			'quest.results.title' => 'Квест',
			'quest.display.hook' => 'Завязка квеста',
			'quest.display.objective' => 'Цель',
			'quest.display.chipCaption' => ({required Object caption}) => '(${caption})',
			'randomEvent.focuses.advanceTime' => 'Ход времени',
			'randomEvent.focuses.closeThread' => 'Закрытие линии',
			'randomEvent.focuses.convergeThread' => 'Сближение линий',
			'randomEvent.focuses.divergeThread' => 'Уход от линии',
			'randomEvent.focuses.immersion' => 'Погружение',
			'randomEvent.focuses.keyedEvent' => 'Заготовленное событие',
			'randomEvent.focuses.newCharacter' => 'Новый персонаж',
			'randomEvent.focuses.npcAction' => 'Действие НИП',
			'randomEvent.focuses.plotArmor' => 'Сюжетная броня',
			'randomEvent.focuses.remoteEvent' => 'Далёкое событие',
			'randomEvent.focusDescriptions.advanceTime' => 'Время в игре идёт. День сменяется ночью, наступает новое время года, меняется стража, завершаются ритуалы. Ведите учёт: бросьте погоду, проверьте факелы, съешьте паёк. Если вы в поселении — бросьте Новости.',
			'randomEvent.focusDescriptions.closeThread' => 'Бросьте по списку линий. Эта линия закончилась без вашего участия. Решите, ПОЧЕМУ она закончилась и что это значит для истории, затем вычеркните её.',
			'randomEvent.focusDescriptions.convergeThread' => 'Бросьте по списку линий. Что-то приближает вас к этой линии и сплетает её с текущим сюжетом. Какая связь только что открылась?',
			'randomEvent.focusDescriptions.divergeThread' => 'Бросьте по списку линий. Что-то уводит вас от этой линии. Если это текущая линия — возможно, она делится на две. Какое препятствие или отвлечение появилось?',
			'randomEvent.focusDescriptions.immersion' => 'Бросьте по таблице Погружения и вплетите ощущения в то, что происходит сейчас. Что вы видите, слышите, чуете или чувствуете?',
			'randomEvent.focusDescriptions.keyedEvent' => 'Случается то, чего вы ХОТИТЕ! Загляните в список заготовленных событий. Заготовок нет? Бросьте Сюжетный поворот.',
			'randomEvent.focusDescriptions.newCharacter' => 'В сцене появляется новый НИП. Бросьте по таблицам НИП и имён, добавьте его в список персонажей. Это может быть человек, существо или важный предмет.',
			'randomEvent.focusDescriptions.npcAction' => 'Бросьте по списку персонажей. Этот НИП что-то делает. Если его нет рядом — флешбэк, смена сцены или действует ваш спутник.',
			'randomEvent.focusDescriptions.plotArmor' => '✨ Проблема, с которой вы бьётесь, РЕШЕНА. ✨ Это спасательный круг в беспощадном мире. Ничего больше бросать не нужно — примите подарок!',
			'randomEvent.focusDescriptions.remoteEvent' => 'Где-то далеко происходит то, о чём вы пока не знаете. Бросьте по списку локаций или по Сетке локаций. Добавьте в Новости для следующего визита в поселение.',
			'randomEvent.focusPrompts.advanceTime' => 'Что изменилось, пока шло время?',
			'randomEvent.focusPrompts.closeThread' => 'Почему линия закончилась? Что это значит для истории?',
			'randomEvent.focusPrompts.convergeThread' => 'Какая связь между этими линиями только что открылась?',
			'randomEvent.focusPrompts.divergeThread' => 'Какое препятствие или отвлечение уводит вас в сторону?',
			'randomEvent.focusPrompts.immersion' => 'Какое ощущение сейчас привлекает ваше внимание?',
			'randomEvent.focusPrompts.keyedEvent' => 'Какое из заготовленных событий случается сейчас?',
			'randomEvent.focusPrompts.newCharacter' => 'Кто или что появляется в сцене?',
			'randomEvent.focusPrompts.npcAction' => 'Что делает этот персонаж? Почему именно сейчас?',
			'randomEvent.focusPrompts.plotArmor' => 'Как ваша проблема вдруг решилась?',
			'randomEvent.focusPrompts.remoteEvent' => 'Что происходит вдалеке, о чём вы пока не знаете?',
			'randomEvent.focusGuidance.advanceTime' => 'Это напоминание вести учёт — не пропускайте его! Время меняет мир: погода меняется, НИП доделывают дела, злодеи продвигают планы.',
			'randomEvent.focusGuidance.closeThread' => 'Новые линии появляются сами по ходу игры. Так же естественно, что старые со временем заканчиваются без вас. Так список остаётся обозримым.',
			'randomEvent.focusGuidance.convergeThread' => 'Иногда несвязанные на вид сюжеты оказываются связаны теснее, чем казалось. Когда это открывается, сюжет становится захватывающим и сложным.',
			'randomEvent.focusGuidance.divergeThread' => 'Плохое случается. Персонаж отвлекается, вмешиваются внешние силы или дорога раздваивается. Если это текущая линия — возможно, она делится на две.',
			'randomEvent.focusGuidance.immersion' => 'Бросьте чувство (вижу, слышу, чую, ощущаю), место (позади, впереди и т. д.) и, по желанию, «что это вызывает» из таблицы эмоций. Тёмные эмоции часто дают более интересные препятствия.',
			'randomEvent.focusGuidance.keyedEvent' => 'Это как таймер — то, что должно когда-нибудь случиться. Например: «Нападение зомби», «Появляется главный злодей», «Землетрясение!»',
			'randomEvent.focusGuidance.newCharacter' => 'Персонаж не обязательно человек: разумный меч, дракон или важнейший для сюжета предмет. НИП оживляют мир!',
			'randomEvent.focusGuidance.npcAction' => 'НИП действует сам — он не сидит без дела. Учтите его характер, потребности и мотивы из таблиц НИП.',
			'randomEvent.focusGuidance.plotArmor' => 'Такое бывает редко — примите подарок! Оракул склонен к испытаниям и неудачам, а Сюжетная броня — ваш спасательный круг. Не объясняйте — просто радуйтесь победе.',
			'randomEvent.focusGuidance.remoteEvent' => 'Остальной мир тоже не стоит на месте. Событие может всплыть или стать важным позже — запишите его для будущих бросков Новостей.',
			'randomEvent.actions.weather' => 'Бросить погоду',
			'randomEvent.actions.news' => 'Бросить новости',
			'randomEvent.actions.threadList' => 'Бросить по списку линий',
			'randomEvent.actions.discoverMeaning' => 'Поиск смысла',
			'randomEvent.actions.immersion' => 'Бросить погружение',
			'randomEvent.actions.keyedEventList' => 'Проверить заготовки',
			'randomEvent.actions.plotPoint' => 'Бросить сюжетный поворот',
			'randomEvent.actions.npc' => 'Создать НИП',
			'randomEvent.actions.name' => 'Создать имя',
			'randomEvent.actions.characterList' => 'Бросить по списку персонажей',
			'randomEvent.actions.npcAction' => 'Действие НИП',
			'randomEvent.actions.companion' => 'Взять спутника',
			'randomEvent.actions.locationList' => 'Бросить по списку локаций',
			'randomEvent.actions.locationGrid' => 'Сетка локаций',
			'randomEvent.actionHints.advanceTime.weather' => 'Обновить условия',
			'randomEvent.actionHints.advanceTime.news' => 'Если в поселении',
			'randomEvent.actionHints.closeThread.threadList' => 'Какая линия закончилась',
			'randomEvent.actionHints.closeThread.discoverMeaning' => 'Почему она закончилась?',
			'randomEvent.actionHints.convergeThread.threadList' => 'Какая линия сближается',
			'randomEvent.actionHints.convergeThread.discoverMeaning' => 'Как они связаны?',
			'randomEvent.actionHints.divergeThread.threadList' => 'От какой линии уходите',
			'randomEvent.actionHints.divergeThread.discoverMeaning' => 'Что вызвало разрыв?',
			'randomEvent.actionHints.immersion.immersion' => 'Ощущение',
			'randomEvent.actionHints.keyedEvent.keyedEventList' => 'Ваши заготовленные события',
			'randomEvent.actionHints.keyedEvent.plotPoint' => 'Если заготовок нет',
			'randomEvent.actionHints.newCharacter.npc' => 'Бросить по таблицам НИП',
			'randomEvent.actionHints.newCharacter.name' => 'Бросить 3d20',
			'randomEvent.actionHints.npcAction.characterList' => 'Какой НИП действует',
			'randomEvent.actionHints.npcAction.npcAction' => 'Что он делает',
			'randomEvent.actionHints.npcAction.companion' => 'Если НИП нет рядом',
			'randomEvent.actionHints.remoteEvent.locationList' => 'Где это происходит',
			'randomEvent.actionHints.remoteEvent.locationGrid' => 'Если списка нет',
			'randomEvent.actionHints.remoteEvent.discoverMeaning' => 'Что там случилось?',
			'randomEvent.keyedEventExamples.0' => 'Нападение зомби',
			'randomEvent.keyedEventExamples.1' => 'Появляется главный злодей',
			'randomEvent.keyedEventExamples.2' => 'Землетрясение!',
			'randomEvent.keyedEventExamples.3' => 'Ритуал завершён',
			'randomEvent.modifierIdeaGuidance' => 'Используйте результат, чтобы изменить текущую сцену или решить, что будет дальше. Толкуйте пару свободно, исходя из ситуации.',
			'randomEvent.tables.modifier' => 'Модификатор',
			'randomEvent.tables.idea' => 'Идея',
			'randomEvent.tables.event' => 'Событие',
			'randomEvent.tables.person' => 'Персонаж',
			'randomEvent.tables.object' => 'Предмет',
			'randomEvent.modifiers.0' => 'Перемена',
			'randomEvent.modifiers.1' => 'Продолжение',
			'randomEvent.modifiers.2' => 'Спад',
			'randomEvent.modifiers.3' => 'Избыток',
			'randomEvent.modifiers.4' => 'Рост',
			'randomEvent.modifiers.5' => 'Обыденность',
			'randomEvent.modifiers.6' => 'Загадка',
			'randomEvent.modifiers.7' => 'Начало',
			'randomEvent.modifiers.8' => 'Остановка',
			'randomEvent.modifiers.9' => 'Странность',
			'randomEvent.ideas.0' => 'Внимание',
			'randomEvent.ideas.1' => 'Общение',
			'randomEvent.ideas.2' => 'Опасность',
			'randomEvent.ideas.3' => 'Стихия',
			'randomEvent.ideas.4' => 'Еда',
			'randomEvent.ideas.5' => 'Дом',
			'randomEvent.ideas.6' => 'Ресурс',
			'randomEvent.ideas.7' => 'Слух',
			'randomEvent.ideas.8' => 'Секрет',
			'randomEvent.ideas.9' => 'Клятва',
			'randomEvent.events.0' => 'Засада',
			'randomEvent.events.1' => 'Аномалия',
			'randomEvent.events.2' => 'Благословение',
			'randomEvent.events.3' => 'Караван',
			'randomEvent.events.4' => 'Проклятие',
			'randomEvent.events.5' => 'Открытие',
			'randomEvent.events.6' => 'Побег',
			'randomEvent.events.7' => 'Путешествие',
			'randomEvent.events.8' => 'Пророчество',
			'randomEvent.events.9' => 'Ритуал',
			'randomEvent.people.0' => 'Преступник',
			'randomEvent.people.1' => 'Артист',
			'randomEvent.people.2' => 'Знаток',
			'randomEvent.people.3' => 'Маг',
			'randomEvent.people.4' => 'Наёмник',
			'randomEvent.people.5' => 'Дворянин',
			'randomEvent.people.6' => 'Жрец',
			'randomEvent.people.7' => 'Следопыт',
			'randomEvent.people.8' => 'Солдат',
			'randomEvent.people.9' => 'Перевозчик',
			'randomEvent.objects.0' => 'Стрела',
			'randomEvent.objects.1' => 'Свеча',
			'randomEvent.objects.2' => 'Котёл',
			'randomEvent.objects.3' => 'Цепь',
			'randomEvent.objects.4' => 'Коготь',
			'randomEvent.objects.5' => 'Крюк',
			'randomEvent.objects.6' => 'Песочные часы',
			'randomEvent.objects.7' => 'Перо',
			'randomEvent.objects.8' => 'Роза',
			'randomEvent.objects.9' => 'Череп',
			'randomEvent.categoryDescriptions.idea' => 'Абстрактные понятия — то, о чём подумать: мотивы, неосязаемые вещи.',
			'randomEvent.categoryDescriptions.event' => 'То, что случается: завязки сюжета, происшествия, перемены в истории.',
			'randomEvent.categoryDescriptions.person' => 'Архетип НИП — бросьте по таблицам НИП, чтобы узнать больше.',
			'randomEvent.categoryDescriptions.object' => 'Символичный предмет — буквальный или как образ.',
			'randomEvent.phrase' => ({required Object modifier, required Object idea}) => '${modifier}: ${idea}',
			'randomEvent.results.eventTitle' => 'Случайное событие',
			'randomEvent.results.focusTitle' => 'Фокус случайного события',
			'randomEvent.results.event' => ({required Object focus, required Object phrase}) => '${focus} — ${phrase}',
			'randomEvent.display.simpleModeTip' => 'Простой режим: используйте вместо таблицы Фокуса случайного события.',
			'randomEvent.dialog.title' => 'Случайные таблицы',
			'randomEvent.dialog.intro' => '«Поиск смысла» даёт абстрактные понятия. Эти таблицы дают что-то конкретнее — существительные.',
			'randomEvent.dialog.simpleMode' => 'Простой режим / Изменённая сцена',
			'randomEvent.dialog.modifierPlusIdea' => 'Модификатор + идея',
			'randomEvent.dialog.modifierPlusIdeaHint' => 'Вместо таблицы Случайных событий • 2d10',
			'randomEvent.dialog.individualTables' => 'Отдельные таблицы (d10)',
			'randomEvent.dialog.modifierPlusCategory' => 'Модификатор + категория',
			'randomEvent.dialog.randomCategory' => 'Случайно',
			'randomEvent.dialog.randomCategoryHint' => ({required Object idea, required Object event, required Object person, required Object object}) => '1–3: ${idea}, 4–6: ${event}\n7–8: ${person}, 9–0: ${object}',
			'randomEvent.dialog.eventHint' => 'Завязки сцен',
			'randomEvent.dialog.personHint' => 'Создание НИП',
			'randomEvent.dialog.objectHint' => 'Предметы и вещи',
			'randomEvent.dialog.plusCategory' => ({required Object category}) => '+ ${category}',
			'randomEvent.dialog.modifierPlus' => ({required Object category}) => 'Модификатор + ${category}',
			'randomEvent.dialog.examples' => ({required Object words}) => '${words}…',
			'randomEvent.dialog.exampleSeparator' => ', ',
			'randomEvent.dialog.focusHeader' => 'Фокус случайного события',
			'randomEvent.dialog.focusHint' => 'При двух пустых гранях в Проверке судьбы (основной кубик — левый)',
			'randomEvent.dialog.focusOnly' => 'Только фокус',
			_ => null,
		} ?? switch (path) {
			'randomEvent.dialog.fullEvent' => 'Полное событие',
			'randomEvent.dialog.focusReference' => 'Справка по фокусам',
			'randomEvent.dialog.focusReferenceCompact' => '1 Время  2 Закрытие  3 Сближение  4 Уход  5 Погружение\n6 Заготовка  7 Персонаж  8 НИП  9 Броня  0 Далёкое',
			'randomEvent.dialog.tip' => 'Совет: Цвет + Предмет — готовое название для заведения!',
			'results.dice.advantage' => 'ПРЕИМ.',
			'results.dice.disadvantage' => 'ПОМЕХА',
			'results.dice.skew' => ({required Object skew}) => 'СМЕЩ. ${skew}',
			'results.dice.discarded' => 'Отброшено: ',
			'results.rollTag' => ({required Object label, required Object roll}) => '${label}: ${roll}',
			'scale.results.title' => 'Шкала',
			'scale.results.scaledValueTitle' => 'Новое значение',
			'scale.results.scaledValue' => ({required Object base, required Object scaled, required Object modifier}) => '${base} → ${scaled} (${modifier})',
			'scale.guidance.noChange' => 'Значение как и ожидалось. Менять ничего не нужно.',
			'scale.guidance.increase' => 'Значение выше ожидаемого. Подумайте, почему оно больше.',
			'scale.guidance.decrease' => 'Значение ниже ожидаемого. Подумайте, почему оно меньше.',
			'scale.examples.noChange.0' => 'Цена в лавке: обычная рыночная',
			'scale.examples.noChange.1' => 'Хиты монстра: стандартные для его вида',
			'scale.examples.noChange.2' => 'Время в пути: обычные условия',
			'scale.examples.plus10.0' => 'Цена в лавке: чуть завышена, ходовой товар',
			'scale.examples.plus10.1' => 'Хиты монстра: сытая, здоровая особь',
			'scale.examples.plus10.2' => 'Время в пути: небольшой крюк или задержка',
			'scale.examples.plus25.0' => 'Цена в лавке: высшее качество или мало в наличии',
			'scale.examples.plus25.1' => 'Хиты монстра: сильнее обычного, в боевых шрамах',
			'scale.examples.plus25.2' => 'Время в пути: плохая погода замедляет путь',
			'scale.examples.plus50.0' => 'Цена в лавке: редкий товар, большой спрос',
			'scale.examples.plus50.1' => 'Хиты монстра: вожак стаи, ветеран',
			'scale.examples.plus50.2' => 'Время в пути: серьёзные препятствия',
			'scale.examples.plus100.0' => 'Цена в лавке: крайний дефицит или предмет роскоши',
			'scale.examples.plus100.1' => 'Хиты монстра: легендарная особь, древняя',
			'scale.examples.plus100.2' => 'Время в пути: большие трудности, путь вдвое дольше',
			'scale.examples.minus10.0' => 'Цена в лавке: небольшая скидка, дружелюбный торговец',
			'scale.examples.minus10.1' => 'Хиты монстра: слегка ослаблен',
			'scale.examples.minus10.2' => 'Время в пути: хорошая погода, чистые дороги',
			'scale.examples.minus25.0' => 'Цена в лавке: распродажа или скидка за опт',
			'scale.examples.minus25.1' => 'Хиты монстра: ранен, не в полной силе',
			'scale.examples.minus25.2' => 'Время в пути: удачные условия, короткие пути',
			'scale.examples.minus50.0' => 'Цена в лавке: продавец в отчаянии, товар с изъяном',
			'scale.examples.minus50.1' => 'Хиты монстра: тяжело ранен, еле жив',
			'scale.examples.minus50.2' => 'Время в пути: отличные условия, быстрый путь',
			'scale.examples.minus100.0' => 'Цена в лавке: даром! Подарок или краденое',
			'scale.examples.minus100.1' => 'Хиты монстра: уже при смерти, сил на бой нет',
			'scale.examples.minus100.2' => 'Время в пути: мгновенно — телепортация?',
			'scale.display.examples' => 'Примеры:',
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
			'settlement.namePrefixes.0' => 'Хладо',
			'settlement.namePrefixes.1' => 'Высоко',
			'settlement.namePrefixes.2' => 'Долго',
			'settlement.namePrefixes.3' => 'Глухо',
			'settlement.namePrefixes.4' => 'Врано',
			'settlement.namePrefixes.5' => 'Щито',
			'settlement.namePrefixes.6' => 'Буре',
			'settlement.namePrefixes.7' => 'Мече',
			'settlement.namePrefixes.8' => 'Терно',
			'settlement.namePrefixes.9' => 'Волко',
			'settlement.nameSuffixes.0' => 'курган',
			'settlement.nameSuffixes.1' => 'ручей',
			'settlement.nameSuffixes.2' => 'пад',
			'settlement.nameSuffixes.3' => 'гавань',
			'settlement.nameSuffixes.4' => 'горье',
			'settlement.nameSuffixes.5' => 'речье',
			'settlement.nameSuffixes.6' => 'скал',
			'settlement.nameSuffixes.7' => 'двор',
			'settlement.nameSuffixes.8' => 'камень',
			'settlement.nameSuffixes.9' => 'лесье',
			'settlement.name' => ({required Object prefix, required Object suffix}) => '${prefix}${suffix}',
			'settlement.establishments.stable' => 'Конюшня',
			'settlement.establishments.tavern' => 'Таверна',
			'settlement.establishments.inn' => 'Постоялый двор',
			'settlement.establishments.entertainment' => 'Развлечения',
			'settlement.establishments.generalStore' => 'Лавка',
			'settlement.establishments.artisan' => 'Ремесленник',
			'settlement.establishments.courier' => 'Почтовая станция',
			'settlement.establishments.temple' => 'Храм',
			'settlement.establishments.guildHall' => 'Дом гильдии',
			'settlement.establishments.magicShop' => 'Магическая лавка',
			'settlement.establishmentDescriptions.stable' => 'Аренда и покупка лошадей, дорога в другие края за плату.',
			'settlement.establishmentDescriptions.tavern' => 'Еда, выпивка, истории, слухи. Отличное место для сведений от НИП и побочных квестов.',
			'settlement.establishmentDescriptions.inn' => 'Ночлег и безопасный отдых. Бывает совмещён с таверной.',
			'settlement.establishmentDescriptions.entertainment' => 'Рынок, баня, игорный дом, бордель и тому подобное.',
			'settlement.establishmentDescriptions.generalStore' => 'Самое нужное и обычные товары. Запаситесь пайками и факелами.',
			'settlement.establishmentDescriptions.artisan' => 'Мастер своего дела. Вещи получше, починка, работа на заказ.',
			'settlement.establishmentDescriptions.courier' => 'Отправка писем, денег, посылок. Новости из других поселений.',
			'settlement.establishmentDescriptions.temple' => 'Молитвы, благословения, снятие проклятий. Библиотека с летописями.',
			'settlement.establishmentDescriptions.guildHall' => 'Раздача квестов, услуги гильдии. Иногда есть еда и ночлег.',
			'settlement.establishmentDescriptions.magicShop' => 'Зелья, магические книги, тёмные тайны, безделушки, артефакторы.',
			'settlement.artisans.artist' => 'Художник',
			'settlement.artisans.baker' => 'Пекарь',
			'settlement.artisans.tailor' => 'Портной',
			'settlement.artisans.tanner' => 'Кожевник',
			'settlement.artisans.archer' => 'Мастер луков',
			'settlement.artisans.blacksmith' => 'Кузнец',
			'settlement.artisans.carpenter' => 'Плотник',
			'settlement.artisans.apothecary' => 'Аптекарь',
			'settlement.artisans.jeweler' => 'Ювелир',
			'settlement.artisans.scribe' => 'Писарь',
			'settlement.artisanDescriptions.artist' => 'Живописец, каллиграф, картограф, стеклодув.',
			'settlement.artisanDescriptions.baker' => 'Вкусная еда, хлеб, дорожные пайки.',
			'settlement.artisanDescriptions.tailor' => 'Одежда, костюмы, лёгкие доспехи.',
			'settlement.artisanDescriptions.tanner' => 'Кожаные доспехи (средние), аксессуары, сёдла.',
			'settlement.artisanDescriptions.archer' => 'Луки, тетивы, стрелы, колчаны.',
			'settlement.artisanDescriptions.blacksmith' => 'Оружие, тяжёлые доспехи, металлические изделия.',
			'settlement.artisanDescriptions.carpenter' => 'Повозки, постройки, мебель, деревянные изделия.',
			'settlement.artisanDescriptions.apothecary' => 'Лекарства, травы, снадобья. Знание растений.',
			'settlement.artisanDescriptions.jeweler' => 'Самоцветы, оценка, огранка, магическое насыщение, гравировка.',
			'settlement.artisanDescriptions.scribe' => 'Официальные письма, магические свитки, юридические бумаги, подделки.',
			'settlement.news.war' => 'Война',
			'settlement.news.sickness' => 'Болезнь',
			'settlement.news.naturalDisaster' => 'Стихийное бедствие',
			'settlement.news.crime' => 'Преступление',
			'settlement.news.succession' => 'Смена власти',
			'settlement.news.remoteEvent' => 'Далёкое событие',
			'settlement.news.arrival' => 'Прибытие',
			'settlement.news.mail' => 'Почта',
			'settlement.news.sale' => 'Распродажа',
			'settlement.news.celebration' => 'Праздник',
			'settlement.newsDescriptions.war' => 'Битва, гражданская война, торговая война, вражда банд, борьба лавок, спор.',
			'settlement.newsDescriptions.sickness' => 'Чума, болезнь знаменитости, грибок на посевах, гибель деревьев.',
			'settlement.newsDescriptions.naturalDisaster' => 'Пожар, землетрясение, наводнение, смерч.',
			'settlement.newsDescriptions.crime' => 'Убийство, кража, вымогательство, контрабанда.',
			'settlement.newsDescriptions.succession' => 'Смерть, конец срока, совершеннолетие, выборы, уход на покой.',
			'settlement.newsDescriptions.remoteEvent' => 'Вести издалека. Или продолжение прошлого далёкого события.',
			'settlement.newsDescriptions.arrival' => 'Кто-то или что-то приближается. Король? Армия? Музыканты? Искатели приключений?',
			'settlement.newsDescriptions.mail' => 'Вам письмо! Или посылка. Хорошие вести или дурные?',
			'settlement.newsDescriptions.sale' => 'Сегодня распродажа в лавке или на рынке. Успейте со скидкой!',
			'settlement.newsDescriptions.celebration' => 'Праздник или торжество. Выходной? День рождения? Годовщина?',
			'settlement.artisanEstablishment' => ({required Object artisan, required Object establishment}) => '${artisan} (${establishment})',
			'settlement.establishmentName' => ({required Object color, required Object object}) => '«${color} и ${object}»',
			'settlement.settlementTypes.village' => 'Деревня',
			'settlement.settlementTypes.city' => 'Город',
			'settlement.detailKinds.establishment' => 'Заведение',
			'settlement.detailKinds.artisan' => 'Ремесленник',
			'settlement.detailKinds.news' => 'Новости',
			'settlement.countSkews.village' => '@- (помеха)',
			'settlement.countSkews.city' => '@+ (преимущество)',
			'settlement.results.nameTitle' => 'Название поселения',
			'settlement.results.detailTitles.establishment' => 'Заведение в поселении',
			'settlement.results.detailTitles.artisan' => 'Ремесленник в поселении',
			'settlement.results.detailTitles.news' => 'Новости поселения',
			'settlement.results.countTitle' => 'Число заведений',
			'settlement.results.count' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} заведение', few: '${n} заведения', many: '${n} заведений', other: '${n} заведения', ), 
			'settlement.results.establishmentsTitle' => 'Заведения поселения',
			'settlement.results.listSeparator' => ', ',
			'settlement.results.fullTitle' => 'Поселение',
			'settlement.results.fullSummary' => ({required Object name, required Object establishment, required Object news}) => '${name} — ${establishment} — ${news}',
			'settlement.results.completeSummary' => ({required Object type, required Object name, required Object establishments, required Object news}) => '${type} ${name}\nЗаведения: ${establishments}\nНовости: ${news}',
			'settlement.results.establishmentNameTitle' => 'Название заведения',
			'settlement.results.propertiesTitle' => 'Свойства поселения',
			'settlement.results.propertiesSummary' => ({required Object first, required Object second}) => '${first} + ${second}',
			'settlement.results.simpleNpcTitle' => 'Простой НИП',
			'settlement.results.simpleNpcSummary' => ({required Object name, required Object personality, required Object need, required Object motive}) => '${name}: ${personality}, ${need}, ${motive}',
			'settlement.display.nameParts' => ({required Object prefix, required Object suffix}) => '${prefix} + ${suffix}',
			'settlement.display.property' => ({required Object property, required Object intensity}) => '${property} (${intensity})',
			'settlement.display.establishmentsHeader' => ({required Object count}) => 'Заведения (${count}):',
			'settlement.display.news' => ({required Object news}) => 'Новости: ${news}',
			'settlement.display.has' => ({required Object establishment}) => 'Есть: ${establishment}',
			'settlement.display.simpleNpcDice' => ({required Object nameDice, required Object profileDice}) => 'Имя: ${nameDice}, профиль: ${profileDice}',
			'settlement.dialog.title' => 'Поселение',
			'settlement.dialog.intro' => 'В поселении можно отдохнуть, пополнить припасы, взять квесты или поболтать с НИП.',
			'settlement.dialog.generateSection' => 'Создать поселение',
			'settlement.dialog.village' => 'Деревня',
			'settlement.dialog.villageSubtitle' => 'Поменьше, сельская',
			'settlement.dialog.villageMechanics' => '1d6@- заведений\nтипы по d6',
			'settlement.dialog.city' => 'Город',
			'settlement.dialog.citySubtitle' => 'Побольше, торговый',
			'settlement.dialog.cityMechanics' => '1d6@+ заведений\nтипы по d10',
			'settlement.dialog.roll' => 'Бросить',
			'settlement.dialog.individualSection' => 'Отдельные броски',
			'settlement.dialog.name' => 'Название (2d10)',
			'settlement.dialog.nameHint' => 'Годится и для фамилий НИП',
			'settlement.dialog.villageEstablishment' => 'Заведение (d6)',
			'settlement.dialog.villageEstablishmentHint' => 'Деревня: конюшня, таверна, постоялый двор, развлечения, лавка, ремесленник',
			'settlement.dialog.cityEstablishment' => 'Заведение (d10)',
			'settlement.dialog.cityEstablishmentHint' => 'Город: + почтовая станция, храм, дом гильдии, магическая лавка',
			'settlement.dialog.artisan' => 'Ремесленник (d10)',
			'settlement.dialog.artisanHint' => 'Художник, пекарь, портной, кожевник, мастер луков, кузнец, плотник, аптекарь, ювелир, писарь',
			'settlement.dialog.namingSection' => 'Названия и описание',
			'settlement.dialog.namingTip' => 'Называйте заведения по схеме Цвет + Предмет (например, «Багрянец и Песочные часы»). Цвет поможет отметить заведение на карте, предмет станет его эмблемой.',
			'settlement.dialog.establishmentName' => 'Название заведения',
			'settlement.dialog.establishmentNameHint' => 'Цвет + Предмет → «[Цвет] и [Предмет]»',
			'settlement.dialog.properties' => 'Свойства поселения',
			'settlement.dialog.propertiesHint' => 'Два свойства с интенсивностью (например, «Стиль (Сильно)» + «Вес (Минимально)»)',
			'settlement.dialog.simpleNpc' => 'Простой НИП',
			'settlement.dialog.simpleNpcHint' => 'Имя + характер + потребность + мотив (для владельцев заведений)',
			'settlement.dialog.newsSection' => 'Новости',
			'settlement.dialog.newsTip' => 'Бросайте, когда входите в поселение или когда случайное событие — «Ход времени». На почтовой станции спросите новости из других поселений.',
			'settlement.dialog.news' => 'Новости (d10)',
			'settlement.dialog.newsHint' => 'Война, болезнь, бедствие, преступление, смена власти, далёкое событие, прибытие, почта, распродажа, праздник',
			'treasure.categories.trinket' => 'Безделушка',
			'treasure.categories.treasure' => 'Сокровище',
			'treasure.categories.document' => 'Документ',
			'treasure.categories.accessory' => 'Украшение',
			'treasure.categories.weapon' => 'Оружие',
			'treasure.categories.armor' => 'Доспех',
			'treasure.columns.category' => 'Категория',
			'treasure.columns.quality' => 'Качество',
			'treasure.columns.material' => 'Материал',
			'treasure.columns.type' => 'Тип',
			'treasure.columns.container' => 'Тара',
			'treasure.columns.contents' => 'Содержимое',
			'treasure.columns.content' => 'Содержание',
			'treasure.columns.subject' => 'Тема',
			'treasure.tables.trinket.qualities.0' => 'Сломанный',
			'treasure.tables.trinket.qualities.1' => 'Повреждённый',
			'treasure.tables.trinket.qualities.2' => 'Потёртый',
			'treasure.tables.trinket.qualities.3' => 'Простой',
			'treasure.tables.trinket.qualities.4' => 'Превосходный',
			'treasure.tables.trinket.qualities.5' => 'Магический',
			'treasure.tables.trinket.materials.0' => 'деревянный',
			'treasure.tables.trinket.materials.1' => 'костяной',
			'treasure.tables.trinket.materials.2' => 'кожаный',
			'treasure.tables.trinket.materials.3' => 'серебряный',
			'treasure.tables.trinket.materials.4' => 'золотой',
			'treasure.tables.trinket.materials.5' => 'самоцветный',
			'treasure.tables.trinket.types.0' => 'игровой набор',
			'treasure.tables.trinket.types.1' => 'флакон',
			'treasure.tables.trinket.types.2' => 'музыкальный инструмент',
			'treasure.tables.trinket.types.3' => 'амулет',
			'treasure.tables.trinket.types.4' => 'инструмент',
			'treasure.tables.trinket.types.5' => 'ключ',
			'treasure.tables.treasure.qualities.0' => 'в пыли',
			'treasure.tables.treasure.qualities.1' => 'потёртого вида',
			'treasure.tables.treasure.qualities.2' => 'крепкой работы',
			'treasure.tables.treasure.qualities.3' => 'тонкой работы',
			'treasure.tables.treasure.qualities.4' => 'с иголочки',
			'treasure.tables.treasure.qualities.5' => 'с богатой отделкой',
			'treasure.tables.treasure.containers.0' => 'Нет',
			'treasure.tables.treasure.containers.1' => 'Кошель',
			'treasure.tables.treasure.containers.2' => 'Ларец',
			'treasure.tables.treasure.containers.3' => 'Ранец',
			'treasure.tables.treasure.containers.4' => 'Ящик',
			'treasure.tables.treasure.containers.5' => 'Сундук',
			'treasure.tables.treasure.contents.0' => 'еда',
			'treasure.tables.treasure.contents.1' => 'произведения искусства',
			'treasure.tables.treasure.contents.2' => 'купчая',
			'treasure.tables.treasure.contents.3' => 'серебряные монеты',
			'treasure.tables.treasure.contents.4' => 'золотые монеты',
			'treasure.tables.treasure.contents.5' => 'самоцветы',
			'treasure.tables.document.types.0' => 'Песня',
			'treasure.tables.document.types.1' => 'Картина',
			'treasure.tables.document.types.2' => 'Письмо/записка',
			'treasure.tables.document.types.3' => 'Свиток',
			'treasure.tables.document.types.4' => 'Дневник',
			'treasure.tables.document.types.5' => 'Книга',
			'treasure.tables.document.contents.0' => 'непристойность',
			'treasure.tables.document.contents.1' => 'обыденность',
			'treasure.tables.document.contents.2' => 'карта',
			'treasure.tables.document.contents.3' => 'пророчество',
			'treasure.tables.document.contents.4' => 'тайное знание',
			'treasure.tables.document.contents.5' => 'запретное знание',
			'treasure.tables.document.subjects.0' => 'религия',
			'treasure.tables.document.subjects.1' => 'искусство',
			'treasure.tables.document.subjects.2' => 'наука',
			'treasure.tables.document.subjects.3' => 'существа',
			'treasure.tables.document.subjects.4' => 'история',
			'treasure.tables.document.subjects.5' => 'магия',
			'treasure.tables.accessory.qualities.0' => 'Испорченный',
			'treasure.tables.accessory.qualities.1' => 'Грубый',
			'treasure.tables.accessory.qualities.2' => 'Простой',
			'treasure.tables.accessory.qualities.3' => 'Изящный',
			'treasure.tables.accessory.qualities.4' => 'Искусный',
			'treasure.tables.accessory.qualities.5' => 'Магический',
			'treasure.tables.accessory.materials.0' => 'деревянный',
			'treasure.tables.accessory.materials.1' => 'костяной',
			'treasure.tables.accessory.materials.2' => 'кожаный',
			'treasure.tables.accessory.materials.3' => 'серебряный',
			'treasure.tables.accessory.materials.4' => 'золотой',
			'treasure.tables.accessory.materials.5' => 'самоцветный',
			'treasure.tables.accessory.types.0' => 'венец',
			'treasure.tables.accessory.types.1' => 'знак отличия',
			'treasure.tables.accessory.types.2' => 'ушной обруч',
			'treasure.tables.accessory.types.3' => 'браслет',
			'treasure.tables.accessory.types.4' => 'кулон',
			'treasure.tables.accessory.types.5' => 'перстень',
			'treasure.tables.weapon.qualities.0' => 'Сломанный',
			'treasure.tables.weapon.qualities.1' => 'Самодельный',
			'treasure.tables.weapon.qualities.2' => 'Грубый',
			'treasure.tables.weapon.qualities.3' => 'Простой',
			'treasure.tables.weapon.qualities.4' => 'Боевой',
			'treasure.tables.weapon.qualities.5' => 'Мастерский',
			'treasure.tables.weapon.materials.0' => 'деревянный',
			'treasure.tables.weapon.materials.1' => 'костяной',
			'treasure.tables.weapon.materials.2' => 'стальной',
			'treasure.tables.weapon.materials.3' => 'серебряный',
			'treasure.tables.weapon.materials.4' => 'мифриловый',
			'treasure.tables.weapon.materials.5' => 'адамантиновый',
			'treasure.tables.weapon.types.0' => 'топор/молот',
			'treasure.tables.weapon.types.1' => 'бердыш/протазан',
			'treasure.tables.weapon.types.2' => 'меч/кинжал',
			'treasure.tables.weapon.types.3' => 'посох/жезл',
			'treasure.tables.weapon.types.4' => 'лук',
			'treasure.tables.weapon.types.5' => 'экзотический образец',
			'treasure.tables.armor.qualities.0' => 'Сломанный',
			'treasure.tables.armor.qualities.1' => 'Грубый',
			'treasure.tables.armor.qualities.2' => 'Топорный',
			'treasure.tables.armor.qualities.3' => 'Простой',
			'treasure.tables.armor.qualities.4' => 'Боевой',
			'treasure.tables.armor.qualities.5' => 'Мастерский',
			'treasure.tables.armor.materials.0' => 'тканевый',
			'treasure.tables.armor.materials.1' => 'кожаный',
			'treasure.tables.armor.materials.2' => 'костяной',
			'treasure.tables.armor.materials.3' => 'стальной',
			'treasure.tables.armor.materials.4' => 'мифриловый',
			'treasure.tables.armor.materials.5' => 'адамантиновый',
			'treasure.tables.armor.types.0' => 'шлем',
			'treasure.tables.armor.types.1' => 'нагрудник',
			'treasure.tables.armor.types.2' => 'наруч',
			'treasure.tables.armor.types.3' => 'наголенник',
			'treasure.tables.armor.types.4' => 'щит',
			'treasure.tables.armor.types.5' => 'полный доспех',
			'treasure.descriptions.item' => ({required Object quality, required Object material, required Object type}) => '${quality} ${material} ${type}',
			'treasure.descriptions.treasure' => ({required Object container, required Object quality, required Object contents}) => '${container} ${quality}, внутри — ${contents}',
			'treasure.descriptions.treasureNoContainer' => ({required Object contents, required Object quality}) => 'Без тары: ${contents} ${quality}',
			'treasure.descriptions.document' => ({required Object type, required Object content, required Object subject}) => '${type} (${content}, тема — ${subject})',
			'treasure.results.itemCreationTitle' => 'Создание предмета',
			'treasure.results.itemLine' => ({required Object category, required Object item}) => '${category}: ${item}',
			'treasure.results.propertyLine' => ({required Object property}) => '• ${property}',
			'treasure.results.colorLine' => ({required Object color}) => '• Цвет: ${color}',
			'treasure.results.rollDetail' => ({required Object label, required Object value, required Object roll}) => '${label}: ${value} (${roll})',
			'treasure.display.properties' => 'Свойства',
			'treasure.display.property' => ({required Object property, required Object intensity}) => '${property} (${intensity})',
			'treasure.dialog.title' => 'Сокровища',
			'treasure.dialog.procedureTitle' => 'Как создать предмет:',
			'treasure.dialog.procedureSteps' => '1. Бросьте 4d6 по таблице Предметов и сокровищ\n2. Бросьте два свойства (по 1d10+1d6)\n3. По желанию бросьте цвет — для внешнего вида или стихии',
			'treasure.dialog.includeColor' => 'Добавить цвет (вид/стихия)',
			'treasure.dialog.createFullItem' => 'Создать предмет целиком',
			'treasure.dialog.fullItemFormula' => ({required Object skew}) => '4d6 + 2 свойства${skew}',
			'treasure.dialog.fullItemFormulaWithColor' => ({required Object skew}) => '4d6 + 2 свойства + цвет${skew}',
			'treasure.dialog.skew' => 'Смещение:',
			'treasure.dialog.skewHint' => '@+ = лучше, @- = хуже',
			'treasure.dialog.skewNone' => 'Нет',
			'treasure.dialog.skewWorse' => '@- Хуже',
			'treasure.dialog.skewBetter' => '@+ Лучше',
			'treasure.dialog.roll4d6' => 'Бросить 4d6',
			'treasure.dialog.randomTreasure' => 'Случайное сокровище (4d6)',
			'treasure.dialog.randomTreasureHint' => ({required Object skew}) => 'Категория + свойства${skew}',
			'treasure.dialog.byCategory' => 'По категории (3d6)',
			'treasure.dialog.byCategoryHint' => 'Выберите категорию и бросьте 3d6 на её свойства:',
			'treasure.dialog.categoryColumns' => ({required Object first, required Object second, required Object third}) => '${first} + ${second} + ${third}',
			'treasure.dialog.examples' => 'Примеры',
			'treasure.dialog.basicExamplesTitle' => 'Простой бросок 4d6:',
			'treasure.dialog.basicExamples' => '2,5,4,2: Ранец с иголочки, внутри — произведения искусства.\n6,1,5,3: Сломанный мифриловый наруч.\n4,4,1,1: Изящный деревянный венец (корона).',
			'treasure.dialog.fullExamplesTitle' => 'Полное создание предмета:',
			'treasure.dialog.fullExamples' => '4,3,4,5 → «Украшение: Простой серебряный кулон»\n  Свойство: 9,5 → Ценность (Сильно)\n  Свойство: 5,4 → Сила (Умеренно)\n(С виду обычный кулон, а дарует силу!)',
			'wilderness.environments.0' => 'Арктика',
			'wilderness.environments.1' => 'Горы',
			'wilderness.environments.2' => 'Пещеры',
			'wilderness.environments.3' => 'Холмы',
			'wilderness.environments.4' => 'Степь',
			'wilderness.environments.5' => 'Лес',
			'wilderness.environments.6' => 'Болото',
			'wilderness.environments.7' => 'Водоём',
			'wilderness.environments.8' => 'Побережье',
			'wilderness.environments.9' => 'Пустыня',
			'wilderness.types.0' => 'под снегом',
			'wilderness.types.1' => 'среди скал',
			'wilderness.types.2' => 'без края',
			'wilderness.types.3' => 'на ветру',
			'wilderness.types.4' => 'в зарослях',
			'wilderness.types.5' => 'в тропиках',
			'wilderness.types.6' => 'во мраке',
			'wilderness.types.7' => 'диковинного вида',
			'wilderness.types.8' => 'в песках',
			'wilderness.types.9' => 'в засуху',
			'wilderness.encounters.naturalHazard' => 'Природная опасность',
			'wilderness.encounters.monster' => 'Монстр',
			'wilderness.encounters.weather' => 'Погода',
			'wilderness.encounters.challenge' => 'Испытание',
			'wilderness.encounters.dungeon' => 'Подземелье',
			'wilderness.encounters.riverRoad' => 'Река/Дорога',
			'wilderness.encounters.feature' => 'Ориентир',
			'wilderness.encounters.settlementCamp' => 'Поселение/Лагерь',
			'wilderness.encounters.advancePlot' => 'Развитие сюжета',
			'wilderness.encounters.destinationLost' => 'Цель/Заблудились',
			'wilderness.settlementCampRich' => ({required InlineSpanBuilder italic}) => TextSpan(children: [ italic('Поселение'), const TextSpan(text: '/Лагерь'), ]), 
			'wilderness.weather.0' => 'Метель',
			'wilderness.weather.1' => 'Снегопад',
			'wilderness.weather.2' => 'Лютый мороз',
			'wilderness.weather.3' => 'Гроза',
			'wilderness.weather.4' => 'Ливень',
			'wilderness.weather.5' => 'Морось',
			'wilderness.weather.6' => 'Тяжёлые тучи',
			'wilderness.weather.7' => 'Сильный ветер',
			'wilderness.weather.8' => 'Ясное небо',
			'wilderness.weather.9' => 'Палящий зной',
			'wilderness.naturalHazards.0' => 'Следы зверя',
			'wilderness.naturalHazards.1' => 'Пыльная буря',
			'wilderness.naturalHazards.2' => 'Наводнение',
			'wilderness.naturalHazards.3' => 'Туман',
			'wilderness.naturalHazards.4' => 'Камнепад',
			'wilderness.naturalHazards.5' => 'Зыбкая почва',
			'wilderness.naturalHazards.6' => 'Расщелина',
			'wilderness.naturalHazards.7' => 'Обрыв',
			'wilderness.naturalHazards.8' => 'Переправа через реку',
			'wilderness.naturalHazards.9' => 'Густые заросли',
			'wilderness.features.0' => 'Кости',
			'wilderness.features.1' => 'Груда камней',
			'wilderness.features.2' => 'Пропасть',
			'wilderness.features.3' => 'Каменный круг',
			'wilderness.features.4' => 'Родник',
			'wilderness.features.5' => 'Могила',
			'wilderness.features.6' => 'Монумент',
			'wilderness.features.7' => 'Башня',
			'wilderness.features.8' => 'Дерево',
			'wilderness.features.9' => 'Колодец',
			'wilderness.area' => ({required Object environment, required Object type}) => '${environment} ${type}',
			'wilderness.results.areaTitle' => 'Зона диких земель',
			'wilderness.results.transitionTitle' => 'Переход в диких землях',
			'wilderness.results.positionSetTitle' => 'Позиция в диких землях',
			'wilderness.results.encounterTitle' => 'Встреча в диких землях',
			'wilderness.results.weatherTitle' => 'Погода',
			'wilderness.results.monsterLevelTitle' => 'Уровень монстра',
			'wilderness.results.monsterLevel' => ({required Object level, required Object modifier, required Object advantage}) => 'Уровень ${level} (+${modifier}@${advantage})',
			'wilderness.results.areaWithModifier' => ({required Object area, required Object modifier}) => '${area} (+${modifier})',
			'wilderness.followUp.challenge' => ({required Object physical, required Object physicalDc, required Object mental, required Object mentalDc}) => '${physical} DC${physicalDc} / ${mental} DC${mentalDc}',
			'wilderness.display.positionSet' => 'ПОЗИЦИЯ',
			'wilderness.display.transition' => 'ПЕРЕХОД',
			'wilderness.display.initialize' => 'СТАРТ',
			'wilderness.display.encounter' => 'ВСТРЕЧА',
			'wilderness.display.lost' => 'ЗАБЛУДИЛИСЬ',
			'wilderness.display.nowLost' => 'Вы заблудились!',
			'wilderness.display.found' => 'Нашли дорогу!',
			'wilderness.display.boss' => ({required Object name}) => 'Босс: ${name}',
			'wilderness.display.followUpHint.monster' => 'Бросьте встречу с монстром',
			'wilderness.display.followUpHint.naturalHazard' => 'Бросьте природную опасность',
			'wilderness.display.followUpHint.weather' => 'Бросьте погоду',
			'wilderness.display.followUpHint.challenge' => 'Бросьте испытание',
			'wilderness.display.followUpHint.dungeon' => 'Бросьте подземелье',
			'wilderness.display.followUpHint.feature' => 'Бросьте ориентир',
			'wilderness.display.followUpHint.other' => 'Бросьте, чтобы узнать подробности',
			'wilderness.dialog.title' => 'Дикие земли',
			'wilderness.dialog.resetTitle' => 'Сбросить дикие земли?',
			'wilderness.dialog.resetMessage' => 'Текущее состояние диких земель сотрётся. Нужно будет задать новую стартовую зону.',
			'wilderness.dialog.reset' => 'Сбросить',
			'wilderness.dialog.resetDone' => 'Дикие земли сброшены',
			'wilderness.dialog.environment' => 'Местность',
			'wilderness.dialog.type' => 'Тип',
			'wilderness.dialog.initializeRandom' => 'Случайная стартовая зона',
			'wilderness.dialog.initializeRandomHint' => 'Начать в случайной местности (1d10 + 1dF)',
			'wilderness.dialog.hidePicker' => 'Скрыть выбор',
			'wilderness.dialog.setKnownPosition' => 'Задать известную позицию…',
			'wilderness.dialog.setKnownPositionHint' => 'Начать с уже известного места',
			'wilderness.dialog.transition' => 'Перейти в соседнюю зону',
			'wilderness.dialog.transitionHint' => 'Сдвиг в соседнюю зону (2dF местность + 1dF тип)',
			'wilderness.dialog.changePosition' => 'Изменить позицию…',
			'wilderness.dialog.changePositionHint' => 'Перейти в другое место',
			'wilderness.dialog.setPosition' => 'Задать позицию',
			'wilderness.dialog.encounters' => 'Встречи',
			'wilderness.dialog.dangerous' => 'Опасно',
			'wilderness.dialog.disadvantage' => 'Помеха',
			'wilderness.dialog.mapGuide' => 'Карта/проводник',
			'wilderness.dialog.advantage' => 'Преимущество',
			_ => null,
		} ?? switch (path) {
			'wilderness.dialog.rollEncounter' => 'Бросить встречу',
			'wilderness.dialog.rollEncounterHint' => ({required Object dice}) => 'Что происходит? (${dice})',
			'wilderness.dialog.lostBanner' => 'ЗАБЛУДИЛИСЬ — встречи бросаются на d6',
			'wilderness.dialog.foundDone' => 'Нашли дорогу — снова d10',
			'wilderness.dialog.markFound' => 'Нашли дорогу',
			'wilderness.dialog.lost' => 'ЗАБЛУДИЛИСЬ',
			'wilderness.dialog.weather' => 'Погода',
			'wilderness.dialog.hazard' => 'Опасность',
			'wilderness.dialog.feature' => 'Ориентир',
			'wilderness.dialog.monsterLevel' => 'Уровень монстра',
			'wilderness.dialog.rollMonsterLevel' => 'Бросить уровень монстра',
			'wilderness.dialog.rollMonsterLevelHint' => ({required Object environment, required Object formula}) => 'Для местности «${environment}» (${formula})',
			'wilderness.dialog.rollMonsterLevelDefaultHint' => '1d6 + модификатор с преимуществом или помехой',
			_ => null,
		};
	}
}
