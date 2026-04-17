class DivinationContextDetails {
  const DivinationContextDetails({
    required this.capturedAt,
    required this.timezoneLabel,
    required this.solarLabel,
    required this.lunarLabel,
    this.locationLabel,
    this.country,
    this.administrativeArea,
    this.locality,
  });

  final DateTime capturedAt;
  final String timezoneLabel;
  final String solarLabel;
  final String lunarLabel;
  final String? locationLabel;
  final String? country;
  final String? administrativeArea;
  final String? locality;

  DivinationContextDetails copyWith({
    DateTime? capturedAt,
    String? timezoneLabel,
    String? solarLabel,
    String? lunarLabel,
    String? locationLabel,
    String? country,
    String? administrativeArea,
    String? locality,
  }) {
    return DivinationContextDetails(
      capturedAt: capturedAt ?? this.capturedAt,
      timezoneLabel: timezoneLabel ?? this.timezoneLabel,
      solarLabel: solarLabel ?? this.solarLabel,
      lunarLabel: lunarLabel ?? this.lunarLabel,
      locationLabel: locationLabel ?? this.locationLabel,
      country: country ?? this.country,
      administrativeArea: administrativeArea ?? this.administrativeArea,
      locality: locality ?? this.locality,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'capturedAt': capturedAt.toIso8601String(),
      'timezoneLabel': timezoneLabel,
      'solarLabel': solarLabel,
      'lunarLabel': lunarLabel,
      'locationLabel': locationLabel,
      'country': country,
      'administrativeArea': administrativeArea,
      'locality': locality,
    };
  }

  factory DivinationContextDetails.fromJson(Map<String, dynamic> json) {
    return DivinationContextDetails(
      capturedAt: DateTime.parse(json['capturedAt'] as String),
      timezoneLabel: json['timezoneLabel'] as String,
      solarLabel: json['solarLabel'] as String,
      lunarLabel: json['lunarLabel'] as String,
      locationLabel: json['locationLabel'] as String?,
      country: json['country'] as String?,
      administrativeArea: json['administrativeArea'] as String?,
      locality: json['locality'] as String?,
    );
  }
}
