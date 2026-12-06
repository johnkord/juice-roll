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
  AppLocale? _selected;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    LocaleService.savedLocale().then((locale) {
      if (!mounted) return;
      setState(() {
        _selected = locale;
        _loaded = true;
      });
    });
  }

  Future<void> _select(AppLocale? locale) async {
    setState(() => _selected = locale);
    await LocaleService.setLocale(locale);
  }

  @override
  Widget build(BuildContext context) {
    if (AppLocale.values.length < 2 || !_loaded) return const SizedBox.shrink();

    final t = context.t;
    return Row(
      children: [
        const Icon(Icons.translate, size: 18, color: JuiceTheme.gold),
        const SizedBox(width: 8),
        Text(t.common.language, style: TextStyle(color: JuiceTheme.parchment)),
        const Spacer(),
        DropdownButton<AppLocale?>(
          value: _selected,
          onChanged: _select,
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
    );
  }
}
