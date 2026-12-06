import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../services/locale_service.dart';
import '../theme/juice_theme.dart';

/// App-wide language picker. `null` follows the device language.
///
/// Renders nothing while the app ships a single language.
class LanguagePicker extends StatefulWidget {
  const LanguagePicker({super.key});

  @override
  State<LanguagePicker> createState() => _LanguagePickerState();
}

class _LanguagePickerState extends State<LanguagePicker> {
  bool _saving = false;
  bool _saveFailed = false;

  Future<void> _select(AppLocale? locale) async {
    setState(() {
      _saving = true;
      _saveFailed = false;
    });
    try {
      await LocaleService.setLocale(locale);
    } on LocaleStorageException {
      if (mounted) setState(() => _saveFailed = true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (AppLocale.values.length < 2) return const SizedBox.shrink();

    final t = context.t;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.translate, size: 18, color: JuiceTheme.gold),
            const SizedBox(width: 8),
            Expanded(
                child: Text(t.common.language,
                    style: TextStyle(color: JuiceTheme.parchment))),
            DropdownButton<AppLocale?>(
              value: LocaleService.savedLocale,
              onChanged: _saving ? null : _select,
              items: [
                DropdownMenuItem<AppLocale?>(
                  value: null,
                  child: Text(t.common.systemLanguage),
                ),
                for (final locale in AppLocale.values)
                  DropdownMenuItem<AppLocale?>(
                    value: locale,
                    child: Text(locale.translations.common.languageName),
                  ),
              ],
            ),
          ],
        ),
        if (_saveFailed)
          Semantics(
            liveRegion: true,
            child: Text(t.common.languageSaveFailed,
                style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
      ],
    );
  }
}
