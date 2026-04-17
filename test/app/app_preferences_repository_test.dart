import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gua_jing_app/app/preferences/app_preferences_repository.dart';
import 'package:gua_jing_app/app/preferences/app_theme_mode.dart';

void main() {
  test('persists and restores theme mode', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final repository = AppPreferencesRepository(preferences);

    expect(repository.getThemeMode(), AppThemeMode.system);

    await repository.setThemeMode(AppThemeMode.dark);

    expect(repository.getThemeMode(), AppThemeMode.dark);
  });
}
