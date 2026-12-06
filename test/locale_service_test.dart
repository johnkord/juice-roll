import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/services/locale_service.dart';
import 'package:juice_roll/ui/widgets/language_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import 'test_utils.dart';

class _RejectableStore extends InMemorySharedPreferencesStore {
  _RejectableStore() : super.empty();
  bool reject = true;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (reject) return false;
    return super.setValue(valueType, key, value);
  }

  @override
  Future<bool> remove(String key) async {
    if (reject) throw StateError('Storage unavailable');
    return super.remove(key);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('init falls back to the device language when storage fails', () async {
    await LocaleService.init(
      loadPrefs: () => Future.error(StateError('storage blocked')),
    );
    expect(LocaleSettings.currentLocale, AppLocale.en);
  });

  test('an unknown saved language follows the device', () async {
    SharedPreferences.setMockInitialValues({'app_locale': 'xx'});
    await LocaleService.init();
    expect(LocaleService.savedLocale, isNull);
    expect(LocaleSettings.currentLocale, AppLocale.en);
  });

  test('setLocale saves the choice and null clears it', () async {
    await LocaleService.setLocale(AppLocale.en);
    expect(LocaleService.savedLocale, AppLocale.en);

    await LocaleService.setLocale(null);
    expect(LocaleService.savedLocale, isNull);
  });

  testWidgets(
      'a rejected write or removal keeps the confirmed choice and can be retried',
      (tester) async {
    final store = _RejectableStore();
    SharedPreferencesStorePlatform.instance = store;
    await LocaleService.init();
    await tester.pumpWidget(withTranslations(const MaterialApp(
      home: Scaffold(
          body: Center(child: SizedBox(width: 320, child: LanguagePicker()))),
    )));
    final picker = find.byType(DropdownButton<AppLocale?>);
    Future<void> choose(String label) async {
      await tester.tap(picker);
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).hitTestable());
      await tester.pumpAndSettle();
    }

    final en = AppLocale.en.translations.common;
    final ru = AppLocale.ru.translations.common;
    await choose(ru.languageName);
    expect(find.text(en.languageSaveFailed), findsOneWidget);
    expect(tester.widget<DropdownButton<AppLocale?>>(picker).value, isNull);
    expect(LocaleSettings.currentLocale, AppLocale.en);
    store.reject = false;
    await choose(ru.languageName);
    expect(LocaleSettings.currentLocale, AppLocale.ru);
    expect(find.text(ru.languageSaveFailed), findsNothing);

    store.reject = true;
    await choose(ru.systemLanguage);
    expect(find.text(ru.languageSaveFailed), findsOneWidget);
    expect(
        tester.widget<DropdownButton<AppLocale?>>(picker).value, AppLocale.ru);
    SharedPreferences.resetStatic();
    await LocaleService.init();
    expect(LocaleService.savedLocale, AppLocale.ru);
    store.reject = false;
    await choose(ru.systemLanguage);
    expect(LocaleService.savedLocale, isNull);
    expect(LocaleSettings.currentLocale, AppLocale.en);
    expect(find.text(en.languageSaveFailed), findsNothing);
  });
}
