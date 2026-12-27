import 'shelter_enums.dart';

class Resident {
  final String id;
  final String fullName;
  final AgeGroup ageGroup;
  final Gender gender;
  final String phone;
  final String emergencyContact;
  final int partySize;
  final String zone;
  final String bedNumber;
  final List<SpecialNeed> specialNeeds;
  final String notes;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final String? checkOutNotes;

  const Resident({
    required this.id,
    required this.fullName,
    required this.ageGroup,
    required this.gender,
    this.phone = '',
    this.emergencyContact = '',
    this.partySize = 1,
    required this.zone,
    required this.bedNumber,
    this.specialNeeds = const [],
    this.notes = '',
    required this.checkInTime,
    this.checkOutTime,
    this.checkOutNotes,
  });

  bool get isCheckedIn => checkOutTime == null;

  bool get hasSpecialNeeds => specialNeeds.isNotEmpty;

  Resident copyWith({
    String? id,
    String? fullName,
    AgeGroup? ageGroup,
    Gender? gender,
    String? phone,
    String? emergencyContact,
    int? partySize,
    String? zone,
    String? bedNumber,
    List<SpecialNeed>? specialNeeds,
    String? notes,
    DateTime? checkInTime,
    DateTime? checkOutTime,
    String? checkOutNotes,
  }) {
    return Resident(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      ageGroup: ageGroup ?? this.ageGroup,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      partySize: partySize ?? this.partySize,
      zone: zone ?? this.zone,
      bedNumber: bedNumber ?? this.bedNumber,
      specialNeeds: specialNeeds ?? this.specialNeeds,
      notes: notes ?? this.notes,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      checkOutNotes: checkOutNotes ?? this.checkOutNotes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'ageGroup': ageGroup.name,
      'gender': gender.name,
      'phone': phone,
      'emergencyContact': emergencyContact,
      'partySize': partySize,
      'zone': zone,
      'bedNumber': bedNumber,
      'specialNeeds': specialNeeds.map((e) => e.name).toList(),
      'notes': notes,
      'checkInTime': checkInTime.toIso8601String(),
      'checkOutTime': checkOutTime?.toIso8601String(),
      'checkOutNotes': checkOutNotes,
    };
  }

  factory Resident.fromJson(Map<String, dynamic> json) {
    return Resident(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      ageGroup: AgeGroup.values.firstWhere(
        (e) => e.name == json['ageGroup'],
        orElse: () => AgeGroup.adult,
      ),
      gender: Gender.values.firstWhere(
        (e) => e.name == json['gender'],
        orElse: () => Gender.preferNotToSay,
      ),
      phone: (json['phone'] as String?) ?? '',
      emergencyContact: (json['emergencyContact'] as String?) ?? '',
      partySize: (json['partySize'] as int?) ?? 1,
      zone: (json['zone'] as String?) ?? 'Zone A',
      bedNumber: (json['bedNumber'] as String?) ?? '',
      specialNeeds: ((json['specialNeeds'] as List<dynamic>?) ?? [])
          .map(
            (name) => SpecialNeed.values.firstWhere(
              (e) => e.name == name,
              orElse: () => SpecialNeed.medical,
            ),
          )
          .toList(),
      notes: (json['notes'] as String?) ?? '',
      checkInTime: DateTime.parse(json['checkInTime'] as String),
      checkOutTime: json['checkOutTime'] != null
          ? DateTime.parse(json['checkOutTime'] as String)
          : null,
      checkOutNotes: json['checkOutNotes'] as String?,
    );
  }
}
