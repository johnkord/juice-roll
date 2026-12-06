# Localization Plan

**Status:** Draft
**Created:** 2026-12-06
**Issue:** #10

---

## Goal

Translate the whole app: screens and oracle content. Community translators add a language by editing text files, without touching Dart code.

**Constraints:**

- English output must stay exactly as it is today. Expected English values in existing tests don't change. Only the call style changes where an API takes `Translations`.
- Saved sessions and exported JSON from older versions must still load.
- Every PR stays small and reviewable. No big-bang rewrite.

---

## Current State

The app has no localization setup: no `flutter_localizations`, no `intl`, no translation files.

| Layer | String literals | Content |
|---|---|---|
| `lib/ui` | ~1,700 (766 `Text(` widgets) | Buttons, labels, dialogs, tooltips |
| `lib/data` | ~1,850 | Oracle tables |
| `lib/models` | ~2,400, ~360 interpolated | Result text assembled in code |
| `lib/presets` | ~300 | Generator logic |

Three problems block a plain "swap strings" approach:

1. **Logic compares English text.** 116 checks like `encounter == 'Monster'`, `case 'Plot Armor':`, `contains('Agree')`. Plus text parsing: `split(' ')` on colors, `RegExp` on environment names, `split('/')` on encounters.
2. **Data maps use English text as keys.** For example, `eventFocusDescriptions['Advance Time']`. About a dozen such maps in `lib/data`, plus inline ones in result displays.
3. **Results save rendered English.** `RollResult.toJson` stores `description`, `interpretation`, and resolved table text in `metadata`. History can't switch language after the roll.

Some results store the dice rolls next to the text and can be rebuilt from them. Many can't: `NameResult` stores only strings, and settlement, immersion, and dungeon results store far more text than rolls. Migration must not rely on rolls alone (see [Saved History and Migration](#saved-history-and-migration)).

---

## Target Architecture

### 1. One tool for all text: slang

[slang](https://pub.dev/packages/slang) generates typed Dart code from nested JSON. It handles both UI strings and oracle tables.

Why slang and not Flutter's `gen-l10n` with ARB:

| Need | `gen-l10n` + ARB | slang + JSON |
|---|---|---|
| Dice tables | Flat keys: `meaning_adjective_01` … `_20` | Lists: `t.meaning.adjectives[row]` |
| Lookup by computed key | Not supported, needs a custom loader | Built in: `t['meaning.adjectives.3']` |
| Missing or misspelled key | Found at runtime | Compile error |
| Loading | Oracle text would be an async asset | Compiled into Dart, synchronous |
| Translator context | `@key` blocks | Same `@key` comments, rendered as doc comments |

The cost: a third-party dependency instead of the official tool. Weblate still works, since it supports nested JSON.

**Files.** One namespace per area, one file per locale:

```
lib/i18n/
  en/
    ui.i18n.json          # buttons, dialogs, history
    wilderness.i18n.json  # one file per generator
    meaning.i18n.json
    ...
  ru/
    ...
```

Small files keep PRs and translation reviews focused.

**Config (`slang.yaml`):**

```yaml
base_locale: en
fallback_strategy: base_locale   # partial translations fall back to English
input_directory: lib/i18n
input_file_pattern: .i18n.json
namespaces: true
string_interpolation: braces     # {name}, familiar to translators
lazy: false                      # all locales in the main bundle, sync switching
```

Use JSON, not YAML: slang renders comments only from JSON.

`lazy: false` keeps every locale in the main bundle. A few thousand strings per language cost little, and sync loading lets the saved language apply before the first frame. No English flash on startup, no deferred web chunks to precache.

### 2. Logic works on IDs, never on text

Every table entry that logic cares about becomes a Dart enum value:

```dart
enum WildernessEncounter { naturalHazard, monster, weather, challenge, dungeon, feature, ... }

switch (result.encounter) {
  case WildernessEncounter.monster: ...
}
```

Exhaustive `switch` gives a compile error when a new value is missing a branch. Strings never did.

Saved history stores enum values by `.name`. Renaming an enum value would break old sessions, so a test freezes the list of names for every persisted enum. A rename then needs an explicit alias in `fromJson`.

Enum labels come from a typed switch, not a computed key. Both sides are checked at compile time:

```dart
enum WildernessEncounter {
  monster(requiresFollowUp: true),
  ...;

  String label(Translations t) => switch (this) {
    monster => t.wilderness.encounters.monster,
    ...
  };
}
```

Pure-flavor tables (meaning words, names, colors) need no enum. They become JSON lists in roll order:

```json
{
  "@adjectives": "Discover Meaning, column 1, d20. Single words used as prompts.",
  "adjectives": ["Ancient", "Betray", "Conceal", ...]
}
```

The index is the table row, not the die face. Some tables map a range of rolls to one row.

Table structure stays in Dart: ranges, modifiers, skews, emoji, formulas. Only display text moves to JSON.

### 3. Results store IDs and dice, text is built when shown

- A result stores enum values, row indexes, and dice. Text comes from methods: `String title(Translations t)` and `String? summary(Translations t)`.
- The base result class defines both methods and returns the old `description` and `interpretation`. A result class that is not migrated yet keeps working unchanged.
- The `description` and `interpretation` fields stay, filled with English from `AppLocale.en.translations`. Older app versions read them from saved sessions.
- A result that rolls another table embeds the child result, not its text. The parent shows the child through the child's own methods, so the child follows the language too.
- Display builders and the history read `context.t` and pass it down. `context.t` subscribes the widget to language changes, so it rebuilds.
- The display registry has two kinds of builders: old ones get `(result, theme)`, localized ones get `(result, theme, t)`. Slices move their builders one at a time.
- No global `t` in models or presets. The dependency is visible in the signature, and a widget can't show stale text in the old language. Model and preset code gets `Translations` only as a parameter.
- Tests use `final t = AppLocale.en.translations;`. A call like `result.description` becomes `result.title(t)`, and the expected English value stays the same.
- Switching language re-renders the whole history.

### 4. Phrases use templates with placeholders

Code like `'$typeName $environment'` or `'The $shortColor $object'` becomes a message with parameters:

```json
"area": "{type} {environment}",
"establishmentName": "The {color} {object}"
```

```dart
t.wilderness.area(type: ..., environment: ...)
```

Translators can reorder words. slang's plural forms (`one`, `few`, `many`, `other`) handle counts.

Text parsing goes away. Each part gets its own field and its own key:

- Color "Crimson Red" → `colors[i].short` and `colors[i].full`.
- Environment "Forest (+1)" → name in JSON, numeric formula in Dart.
- Encounter "Settlement/Camp" → enum plus variant.

**Styling inside text.** Today `partialItalic` holds a substring of the English text, and the display splits the string around it. Instead, use slang's rich text with a default-text parameter:

```json
"settlementOrCamp(rich)": "{italic(Settlement)}/Camp"
```

```dart
Text.rich(t.wilderness.settlementOrCamp(
  italic: (text) => TextSpan(text: text, style: italicStyle),
))
```

The translator decides which word is italic. The display no longer parses text.

**Sentence fragments.** Some tables are built to be glued together. `extended_npc_conversation_data.dart` alone has ~100 fragments like "A connection between a PC and" + "a beloved NPC". Another ~28 places in code join two table values with a space. In Russian or German, the second part's case depends on the first, so a literal translation reads badly. Rules:

- Every join goes through a template, like `"informationLine": "{type} {topic}"`. A locale can change it, for example to `"{type}: {topic}"`, when fragments can't be made to agree.
- `@key` comments on fragment tables say what they're joined with, so translators can pick forms that fit.
- For joins with a fixed pair, like "The {color} {object}", a locale may add grammatical gender to rows and use slang contexts to pick the matching form. This is optional and decided per language in phase 5.

### 5. Language choice

- Default: `LocaleSettings.useDeviceLocale()`. It follows system language changes.
- Override: an app-wide setting in `SharedPreferences`, not per session, applied with `LocaleSettings.setLocale`.
- `MaterialApp` gets `locale: TranslationProvider.of(context).flutterLocale`, `supportedLocales: AppLocaleUtils.supportedLocales`, and `GlobalMaterialLocalizations.delegates` for built-in Material texts.
- iOS: `Info.plist` lists every supported language in `CFBundleLocalizations`. Without it, iOS may not report the device language to the app.

### 6. What stays untranslated

- **Dice notation and numbers:** `d10`, `+2`, `2d6`, ranges like `26+`.
- **Brand:** "Juice Roll", "Juice Oracle".
- **User content:** session names and notes.
- **Debug output:** `toString()`.
- **Generated names.** The name generator builds names from syllable tables (`ka`, `li`, `ro`). Syllables live in JSON like other tables, with a comment: *transliterate, don't translate; keeping the Latin syllables is fine*. A locale that skips them falls back to Latin syllables.

### 7. One generator slice, step by step

Phase 3 settled the pattern. Each slice in phase 4 repeats it:

1. **Data.** Display text moves from `lib/data/<generator>_data.dart` to `lib/i18n/en/<generator>.i18n.json`. Numbers, ranges and flags stay in Dart.
2. **Enums.** Every value that logic compares becomes an enum with `label(t)` and `parse({name, legacyLabel})`. `legacyLabel` finds the value by its English text in old sessions.
3. **Results.** Fields hold enums and rows. `title(t)` and `summary(t)` build the text. `toJson` writes new keys plus English in the old keys. `fromJson` falls back to reverse lookup.
4. **Display.** Builders move to the localized registry. String comparisons become `switch` over enums. Italics come from rich-text keys.
5. **Dialog.** Every literal goes under a `dialog` key of the generator's namespace. Shared words (Close, Cancel) come from `common`.
6. **Other generators.** A generator that borrows this one's tables reads them from `AppLocale.en.translations` until its own slice lands. Its output stays English and stays correct.
7. **Tests.** Existing tests switch call sites to `title(t)`, expected values don't change. A new test file per slice covers old-format fixtures, frozen enum names, table lengths per locale and equal rows.

---

## Replacing String Checks

Enums to introduce, grouped by domain:

| Enum | Values | Used in |
|---|---|---|
| `WildernessEncounter` | naturalHazard, monster, weather, challenge, dungeon, feature, settlement/camp variants | `presets/wilderness.dart`, `wilderness_dialog.dart`, `wilderness_displays.dart` |
| `DungeonAreaType` | passage, … | `presets/dungeon_generator.dart` |
| `DungeonEncounterType` | monster, trap, feature, naturalHazard | `presets/dungeon_generator.dart` |
| `ObjectCategory` | trinket, treasure, document, accessory, weapon, armor | `object_treasure_result.dart`, `value_objects.dart`, `misc_displays.dart` |
| `TreasureMaterial` | none, … | same |
| `EventFocus` | advanceTime, closeThread, convergeThread, divergeThread, immersion, keyedEvent, newCharacter, npcAction, plotArmor, remoteEvent | `oracle_displays.dart`, `random_event_data.dart` maps |
| `IdeaCategory` | idea, event, person, object | `oracle_displays.dart`, `random_event_data.dart` maps |
| `QuestElement` | monster, event, environment, person, location, object, colorful | `presets/quest.dart`, `presets/npc_action.dart` |
| `QuestLocation` | dungeonFeature, dungeon, environment, event, naturalHazard, settlement, wildernessFeature | `presets/quest.dart` |
| `NpcMotive` | history, focus, … | `presets/npc_action.dart` |
| `DetailType` | history, property, … | `presets/details.dart` |
| `Sense` | see, hear, smell, feel | `presets/immersion.dart` |
| `InterruptCategory` | action, tension, mystery, social, personal | `presets/interrupt_plot_point.dart` |
| `Establishment` | artisan, … | `presets/settlement.dart`, `settlement_data.dart` maps |
| `Likelihood` | unlikely, evenOdds, likely | `presets/fate_check.dart` |
| `Skew` | straight, advantage, disadvantage | `core/roll_engine.dart`, wilderness state |
| `ResponseTone` | positive, neutral, negative | `misc_displays.dart` (`contains('Agree')`) |
| UI-only | `DungeonMode` (onePass/twoPass), `ChallengeKind` (physical/mental) | `dungeon_dialog.dart`, `challenge_dialog.dart` |

Data maps keyed by English (`eventFocusDescriptions`, `settlementArtisanDescriptions`, `monsterFullNames`, `detailModifierGuidance`, …) switch to enum keys. Their text values move to the generator's JSON file.

---

## Saved History and Migration

- No schema version. Each result's `fromJson` reads the new keys first and falls back to the old ones.
- New keys sit next to the old ones in `metadata`: an enum by `.name` under a new key (e.g. `encounterId`), a row number, a nested child result. Old keys keep English text, so an older app version still loads a session saved by a newer one.
- Loading a result saved before localization:
  1. Use stored dice and rows when the result has them.
  2. Otherwise, map stored English text to an ID with a reverse lookup in the English translations (`AppLocale.en.translations`). For many result classes this is the main path, not a fallback.
  3. If both fail, keep the old text in a `legacy…` field and show it as-is, untranslated. Example: a composite result saved with the child's text instead of the child itself.
- Reverse lookup searches only the table the field came from, never all tables. "Monster" means different rows in different tables.
- Some tables repeat the same English text in several rows (e.g. "Passage" in dungeon area types, many rows in extended NPC conversation tables). Reverse lookup takes the first matching row. That's safe only if repeated rows have identical translations. A test checks this for every locale.
- Fixture tests: JSON in the old format for every result class loads and renders the same English as before.

---

## Translator Workflow

- Adding a language means copying `lib/i18n/en/` to `lib/i18n/<locale>/`, translating the values, and running `dart run slang`.
- Every key has an `@key` comment with context: which table, which die, where it's shown, and what it gets joined with.
- `dart run slang analyze` lists missing and unused keys per locale.
- Missing keys fall back to English, so a partial translation still ships.
- Optional: connect hosted Weblate (free for open source) so translators don't need git.
- `CONTRIBUTING.md` gets an "Add a language" section.

---

## Phases

Each phase is one or more PRs. Phases 1 → 2 and 3 → 4 run in order. Phase 2 can run alongside phases 3–4 because they touch different files: phase 2 owns the app shell, and each generator slice owns its own dialogs and result displays.

| # | PR | Size | Visible change |
|---|---|---|---|
| 0 | Agree on the approach and content licensing with the owner (issue #10) | — | — |
| 1 | **Setup:** `slang`, `slang_flutter`, `flutter_localizations`, `slang.yaml`, `TranslationProvider`, language setting, `CFBundleLocalizations`, home screen strings | S | None |
| 2 | **App shell strings:** home, history, sessions, settings, About, shared dialog components. Includes `Semantics`, `semanticsLabel`, and `tooltip` texts. Plus a CI check that fails on literal `Text('…')` in `lib/ui` | M, 2–3 PRs | None |
| 3 | **Pilot, Wilderness end to end:** enums, `wilderness.i18n.json`, result stores IDs, rich text for italics, its dialog and result display strings, migration of old sessions, fixture tests. Update this doc with the final pattern | M | None |
| 4 | **Remaining generators, one slice each**, same scope as the pilot. Order by string-check count: dungeon → quest → NPC action → random event, plot point, next scene → object/treasure → details, immersion → settlement → fate check, challenge → extended NPC conversation (fragments) → flavor-only tables (meaning, names, dialog, icons, location, scale…) | L, ~10–12 PRs | None |
| 5 | **First translation** (e.g. Russian): all of `lib/i18n/ru/`, reviewed by a native speaker | M | New language |
| 6 | **Community:** `CONTRIBUTING.md`, optional Weblate | S | — |

After phase 4, `lib` has no English text outside `lib/i18n`, except debug `toString()`.

---

## Testing

- Existing tests run on English. Their expected values must not change in any PR. Call sites may change from `description` to `title(t)`.
- Key and placeholder mismatches fail at code generation, so no hand-written parity test for keys.
- One small test: every table list has the same length in each locale as in English. A short list would silently fall back or shift rows.
- CI runs `dart run slang` and fails if the generated file differs from the committed one.
- Migration tests: old-format fixtures for every result class.
- Persisted enum names are frozen by a test.
- Rows with identical English text have identical translations in every locale.
- A widget test switches the language and checks that the history re-renders in the new language. It comes with the first translation: with English alone there is nothing to switch to.
- Widget tests with a pseudo-locale (long, accented strings) to catch overflow. German and Russian run ~30% longer than English.

---

## Known Limitations

- **Grammar in random pairs.** Meaning words combine an adjective and a noun at random. In Russian or German they won't agree in gender or case. slang contexts (gender-like `select`) can't fix random pairs. That's acceptable: oracle words are prompts, not sentences. Translators pick forms that read well alone.
- **Glued fragments.** Templates and comments reduce the damage, but some joins will still read stiffly in languages with cases. See [Sentence fragments](#4-phrases-use-templates-with-placeholders).
- **Scripts.** Bundled Roboto covers Latin, Latin Extended, Greek, Cyrillic, and Vietnamese. CJK, Arabic, Hebrew, and Thai need extra Noto fonts. Arabic and Hebrew also need an RTL layout pass. Out of scope for the first round.
- **Web metadata.** `<html lang>`, the page title, and the PWA manifest description stay English. A manifest has one language.

---

## Open Questions for the Owner

1. ~~Is translating the Juice Oracle table text allowed?~~ Yes. Juice Oracle is published under CC BY-NC-SA 4.0. Translations keep the attribution and the same license.
2. Translations via PRs only, or a hosted Weblate project?
3. Where does the language picker go: the About dialog, or a new app settings screen?
4. Which languages first?
5. Ship a translated UI right after phase 2, with oracle content still in English? It delivers value months earlier, but the screen mixes two languages until phase 4 ends.
