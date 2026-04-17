import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

final packageInfoProvider = FutureProvider<PackageInfo>((ref) async {
  try {
    return PackageInfo.fromPlatform();
  } catch (_) {
    return PackageInfo(
      appName: '卦境',
      packageName: 'gua_jing_app',
      version: '1.0.0',
      buildNumber: '1',
    );
  }
});
