import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gua_jing_app/app/app.dart';
import 'package:gua_jing_app/core/storage/shared_preferences_provider.dart';

void main() {
  testWidgets('renders shell tabs and home entry points', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: const GuaRealmApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('卦境'), findsOneWidget);
    expect(find.text('首页'), findsOneWidget);
    expect(find.text('我的'), findsOneWidget);
    expect(find.text('开始占卜'), findsOneWidget);
    expect(find.text('今日一卦（即将开放）'), findsOneWidget);
  });

  testWidgets('uses traditional chinese copy when system locale is zh_TW', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    tester.binding.platformDispatcher.localeTestValue = const Locale(
      'zh',
      'TW',
    );
    tester.binding.platformDispatcher.localesTestValue = const [
      Locale('zh', 'TW'),
    ];
    addTearDown(tester.binding.platformDispatcher.clearLocaleTestValue);
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: const GuaRealmApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('開始占卜'), findsOneWidget);
    expect(find.text('今日一卦（即將開放）'), findsOneWidget);
  });
}
