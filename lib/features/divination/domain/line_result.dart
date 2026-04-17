import 'package:gua_jing_app/l10n/app_localizations.dart';

class LineResult {
  const LineResult({
    required this.index,
    required this.value,
    required this.isYang,
    required this.isChanging,
  });

  final int index;
  final int value;
  final bool isYang;
  final bool isChanging;

  String label(AppLocalizations l10n) {
    if (isYang && isChanging) {
      return l10n.lineOldYang;
    }
    if (isYang) {
      return l10n.lineYoungYang;
    }
    if (isChanging) {
      return l10n.lineOldYin;
    }
    return l10n.lineYoungYin;
  }

  bool get changedPolarity => isChanging ? !isYang : isYang;

  Map<String, dynamic> toJson() {
    return {
      'index': index,
      'value': value,
      'isYang': isYang,
      'isChanging': isChanging,
    };
  }

  factory LineResult.fromJson(Map<String, dynamic> json) {
    return LineResult(
      index: json['index'] as int,
      value: json['value'] as int,
      isYang: json['isYang'] as bool,
      isChanging: json['isChanging'] as bool,
    );
  }
}
