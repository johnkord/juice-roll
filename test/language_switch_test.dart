import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juice_roll/i18n/strings.g.dart';
import 'package:juice_roll/presets/wilderness.dart';
import 'package:juice_roll/ui/widgets/roll_history.dart';

import 'test_utils.dart';

void main() {
  tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

  testWidgets('history re-renders saved results in the new language',
      (tester) async {
    final result = Wilderness().initializeAt(6, typeRow: 6);
    final english = result.summary(AppLocale.en.translations);
    final russian = result.summary(AppLocale.ru.translations);
    expect(russian, isNot(english));

    LocaleSettings.setLocaleSync(AppLocale.en);
    await tester.pumpWidget(withTranslations(MaterialApp(
      home: Scaffold(body: RollHistory(history: [result])),
    )));
    expect(find.text(english), findsWidgets);

    LocaleSettings.setLocaleSync(AppLocale.ru);
    await tester.pump();
    expect(find.text(russian), findsWidgets);
    expect(find.text(english), findsNothing);
  });
}
