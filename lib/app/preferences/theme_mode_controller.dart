import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_preferences_repository.dart';
import 'app_theme_mode.dart';

final themeModeControllerProvider =
    NotifierProvider<ThemeModeController, AppThemeMode>(
      ThemeModeController.new,
    );

class ThemeModeController extends Notifier<AppThemeMode> {
  AppPreferencesRepository get _repository =>
      ref.read(appPreferencesRepositoryProvider);

  @override
  AppThemeMode build() {
    return _repository.getThemeMode();
  }

  Future<void> update(AppThemeMode mode) async {
    state = mode;
    await _repository.setThemeMode(mode);
  }
}
