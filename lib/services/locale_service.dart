import 'package:shared_preferences/shared_preferences.dart';

import '../i18n/strings.g.dart';

/// App-wide language choice.
///
/// `null` means "follow the device language". The choice is app-wide, not
/// per session, and survives restarts.
class LocaleService {
  static const String _prefsKey = 'app_locale';

  /// Applies the saved language. Call before `runApp`.
  static Future<void> init({
    Future<SharedPreferences> Function() loadPrefs =
        SharedPreferences.getInstance,
  }) async {
    AppLocale? saved;
    try {
      saved = _parse((await loadPrefs()).getString(_prefsKey));
    } catch (_) {
      // Runs before runApp: a throw here leaves a blank screen instead of the
      // home screen's own storage error UI.
    }
    _apply(saved);
  }

  /// The saved language, or `null` when the app follows the device.
  static Future<AppLocale?> savedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    return _parse(prefs.getString(_prefsKey));
  }

  static Future<void> setLocale(AppLocale? locale) async {
    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove(_prefsKey);
    } else {
      await prefs.setString(_prefsKey, locale.languageTag);
    }
    _apply(locale);
  }

  static void _apply(AppLocale? locale) {
    if (locale == null) {
      LocaleSettings.useDeviceLocaleSync();
    } else {
      LocaleSettings.setLocaleSync(locale);
    }
  }

  static AppLocale? _parse(String? tag) {
    if (tag == null) return null;
    for (final locale in AppLocale.values) {
      if (locale.languageTag == tag) return locale;
    }
    return null;
  }
}
