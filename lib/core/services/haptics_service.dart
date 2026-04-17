import 'package:vibration/vibration.dart';

class HapticsService {
  const HapticsService();

  Future<void> pulse() async {
    final hasVibrator = await Vibration.hasVibrator();
    if (!hasVibrator) {
      return;
    }
    await Vibration.vibrate(duration: 120, amplitude: 96);
  }
}
