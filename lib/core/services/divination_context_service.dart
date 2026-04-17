import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tyme/tyme.dart';

import '../../features/divination/domain/divination_context_details.dart';

final divinationContextServiceProvider = Provider<DivinationContextService>((
  ref,
) {
  return const DivinationContextService();
});

class DivinationContextService {
  const DivinationContextService();

  DivinationContextDetails buildSnapshot({
    DateTime? now,
    String? locationLabel,
    String? country,
    String? administrativeArea,
    String? locality,
  }) {
    final current = now ?? DateTime.now();
    final solarTime = SolarTime.fromYmdHms(
      current.year,
      current.month,
      current.day,
      current.hour,
      current.minute,
      current.second,
    );
    final sixtyCycleHour = solarTime.getSixtyCycleHour();
    final lunarHour = solarTime.getLunarHour();

    return DivinationContextDetails(
      capturedAt: current,
      timezoneLabel: _buildTimezoneLabel(current),
      solarLabel: _buildSolarLabel(current),
      lunarLabel:
          '${sixtyCycleHour.getYear()}年 ${sixtyCycleHour.getMonth()}月 '
          '${sixtyCycleHour.getDay()}日 ${lunarHour.getName()}',
      locationLabel: locationLabel,
      country: country,
      administrativeArea: administrativeArea,
      locality: locality,
    );
  }

  Future<DivinationContextDetails> enrichWithLocation(
    DivinationContextDetails base,
  ) async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return base;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever ||
          permission == LocationPermission.unableToDetermine) {
        return base;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 6),
        ),
      );
      await setLocaleIdentifier('zh_CN');
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isEmpty) {
        return base;
      }
      final placemark = placemarks.first;
      final parts = <String>[
        if ((placemark.country ?? '').trim().isNotEmpty) placemark.country!,
        if ((placemark.administrativeArea ?? '').trim().isNotEmpty)
          placemark.administrativeArea!,
        if ((placemark.locality ?? '').trim().isNotEmpty)
          placemark.locality!
        else if ((placemark.subAdministrativeArea ?? '').trim().isNotEmpty)
          placemark.subAdministrativeArea!,
      ];

      final deduplicated = <String>[];
      for (final part in parts) {
        if (!deduplicated.contains(part)) {
          deduplicated.add(part);
        }
      }

      return base.copyWith(
        locationLabel: deduplicated.isEmpty ? null : deduplicated.join(' / '),
        country: placemark.country,
        administrativeArea: placemark.administrativeArea,
        locality: placemark.locality ?? placemark.subAdministrativeArea,
      );
    } catch (_) {
      return base;
    }
  }

  String _buildTimezoneLabel(DateTime dateTime) {
    final offset = dateTime.timeZoneOffset;
    final sign = offset.isNegative ? '-' : '+';
    final hours = offset.inHours.abs().toString().padLeft(2, '0');
    final minutes = (offset.inMinutes.abs() % 60).toString().padLeft(2, '0');
    return '${dateTime.timeZoneName} (UTC$sign$hours:$minutes)';
  }

  String _buildSolarLabel(DateTime dateTime) {
    final month = dateTime.month.toString().padLeft(2, '0');
    final day = dateTime.day.toString().padLeft(2, '0');
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final second = dateTime.second.toString().padLeft(2, '0');
    return '${dateTime.year}-$month-$day $hour:$minute:$second';
  }
}
