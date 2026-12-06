import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../i18n/strings.g.dart';

class LocaleStorageException implements Exception {
  final Object cause;
  const LocaleStorageException(this.cause);

  @override
  String toString() => 'Could not save language preference: $cause';
}

/// App-wide language choice.
///
/// `null` means "follow the device language". The choice is app-wide, not
/// per session, and survives restarts.
class LocaleService {
  static const String _prefsKey = 'app_locale';
  static AppLocale? _savedLocale;

  /// Last confirmed choice. SharedPreferences updates its own cache even
  /// when the platform rejects the write.
  static AppLocale? get savedLocale => _savedLocale;

  /// Applies the saved language. Call before `runApp`.
  static Future<void> init({
    Future<SharedPreferences> Function() loadPrefs =
        SharedPreferences.getInstance,
  }) async {
    AppLocale? saved;
    try {
      saved = _parse((await loadPrefs()).getString(_prefsKey));
    } catch (error) {
      // Runs before runApp: a throw here leaves a blank screen instead of the
      // home screen's own storage error UI.
      debugPrint('Could not load language preference: $error');
    }
    _apply(saved);
  }

  static Future<void> setLocale(AppLocale? locale) async {
    final bool stored;
    try {
      final prefs = await SharedPreferences.getInstance();
      stored = locale == null
          ? await prefs.remove(_prefsKey)
          : await prefs.setString(_prefsKey, locale.languageTag);
    } catch (error) {
      throw LocaleStorageException(error);
    }
    if (!stored) {
      throw const LocaleStorageException('Local storage rejected the change');
    }
    _apply(locale);
  }

  static void _apply(AppLocale? locale) {
    _savedLocale = locale;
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
