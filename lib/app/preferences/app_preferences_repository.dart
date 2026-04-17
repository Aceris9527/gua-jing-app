import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/storage/shared_preferences_provider.dart';
import 'app_theme_mode.dart';

final appPreferencesRepositoryProvider = Provider<AppPreferencesRepository>((
  ref,
) {
  return AppPreferencesRepository(ref.watch(sharedPreferencesProvider));
});

class AppPreferencesRepository {
  AppPreferencesRepository(this._preferences);

  static const _themeModeKey = 'app-theme-mode';

  final SharedPreferences _preferences;

  AppThemeMode getThemeMode() {
    return AppThemeModeX.fromStorageValue(
      _preferences.getString(_themeModeKey),
    );
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    await _preferences.setString(_themeModeKey, mode.storageValue);
  }
}
