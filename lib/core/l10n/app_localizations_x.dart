import 'package:flutter/widgets.dart';
import 'package:gua_jing_app/l10n/app_localizations.dart';

extension AppLocalizationsBuildContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
