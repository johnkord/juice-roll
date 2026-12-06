# Contributing

## Add a language

All app text lives in JSON files, one folder per language:

```
lib/i18n/
  en/            ← English, the source of truth
    common.i18n.json
    wilderness.i18n.json
    …
  ru/
    common.i18n.json
    …
```

Each file is a namespace: shared words, one app screen, or one oracle generator. A missing key falls back to English, so a partial translation still works.

### Steps

1. Copy `lib/i18n/en/` to `lib/i18n/<code>/`, where `<code>` is a language code like `de` or `pt-BR`.
2. Delete every `@key` entry from the copy. These are notes for translators; they live only in English.
3. Translate the values. Keep the keys.
4. Generate the code and check for gaps:
   ```bash
   dart run slang
   dart run slang analyze
   ```
5. Add the code to `CFBundleLocalizations` in `ios/Runner/Info.plist`. Without it, iOS may not report the device language to the app.
6. Run the checks:
   ```bash
   flutter analyze
   flutter test
   ```
7. Commit the JSON files and all regenerated `lib/i18n/strings*.g.dart`, including the new locale's file. CI checks for missing and untracked generated sources as well as stale ones.

The language appears in About → Language automatically.

### Translation rules

- **Read the `@` comments in English.** They say where a string is shown, which die picks it, and what it is joined with.
- **Placeholders.** `{name}` stays as-is. You may move it within the sentence.
- **Plurals.** A key with `one` / `other` takes the plural forms your language needs: `zero`, `one`, `two`, `few`, `many`, `other`.
- **Tables.** A list is an oracle table in roll order. Keep the same number of rows. Rows with identical English text must stay identical: old sessions find rows by their English text. A test checks both.
- **Joined fragments.** Some tables are glued together through a template like `"{type} {topic}"`. If the parts can't agree grammatically, change the template, for example to `"{type}: {topic}"`. Don't break the table words to fit.
- **Rich text.** Keys marked `(rich)` style part of the text, like `"{italic(Settlement)}/Camp"`. Put your word inside the parentheses.
- **Don't translate** dice notation (`d10`, `2dF`, `1d6@+`), numbers, emoji, or the names Juice Oracle and Juice Roll.
- **Oracle words are prompts.** Prefer short, natural words over literal translations.

### License

Juice Oracle tables are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). A translation of them is a derivative work: keep the attribution to the author and the same license. Ironsworn content is [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Add text to the app

- Put user-visible text in `lib/i18n/en/<namespace>.i18n.json`, never in Dart.
- Logic compares enums or IDs, never displayed text.
- Results store rows and enum names. Text is built when shown, from `Translations` passed as a parameter.
- Run `dart run slang` after changing JSON.
