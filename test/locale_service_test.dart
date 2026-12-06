import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/services/locale_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    expect(await LocaleService.savedLocale(), isNull);
    expect(LocaleSettings.currentLocale, AppLocale.en);
  });

  test('setLocale saves the choice and null clears it', () async {
    await LocaleService.setLocale(AppLocale.en);
    expect(await LocaleService.savedLocale(), AppLocale.en);

    await LocaleService.setLocale(null);
    expect(await LocaleService.savedLocale(), isNull);
  });
}
