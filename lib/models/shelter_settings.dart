class ShelterSettings {
  final String shelterName;
  final int totalCapacity;
  final List<String> zones;
  final String alertBannerText;
  final bool showAlertBanner;

  const ShelterSettings({
    this.shelterName = 'Central Emergency Shelter',
    this.totalCapacity = 120,
    this.zones = const ['Zone A (General)', 'Zone B (Families)', 'Zone C (Medical)'],
    this.alertBannerText = 'Storm Warning Active: Prioritize medical & senior intake.',
    this.showAlertBanner = true,
  });

  ShelterSettings copyWith({
    String? shelterName,
    int? totalCapacity,
    List<String>? zones,
    String? alertBannerText,
    bool? showAlertBanner,
  }) {
    return ShelterSettings(
      shelterName: shelterName ?? this.shelterName,
      totalCapacity: totalCapacity ?? this.totalCapacity,
      zones: zones ?? this.zones,
      alertBannerText: alertBannerText ?? this.alertBannerText,
      showAlertBanner: showAlertBanner ?? this.showAlertBanner,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shelterName': shelterName,
      'totalCapacity': totalCapacity,
      'zones': zones,
      'alertBannerText': alertBannerText,
      'showAlertBanner': showAlertBanner,
    };
  }

  factory ShelterSettings.fromJson(Map<String, dynamic> json) {
    return ShelterSettings(
      shelterName: (json['shelterName'] as String?) ?? 'Central Emergency Shelter',
      totalCapacity: (json['totalCapacity'] as int?) ?? 120,
      zones: ((json['zones'] as List<dynamic>?) ??
              ['Zone A (General)', 'Zone B (Families)', 'Zone C (Medical)'])
          .map((e) => e.toString())
          .toList(),
      alertBannerText: (json['alertBannerText'] as String?) ??
          'Storm Warning Active: Prioritize medical & senior intake.',
      showAlertBanner: (json['showAlertBanner'] as bool?) ?? true,
    );
  }
}
