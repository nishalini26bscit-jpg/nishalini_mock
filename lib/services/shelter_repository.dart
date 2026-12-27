import 'package:flutter/foundation.dart';
import '../models/resident.dart';
import '../models/shelter_settings.dart';
import '../models/activity_log_entry.dart';
import 'storage_service.dart';

class ShelterRepository extends ChangeNotifier {
  final StorageService _storage;

  List<Resident> _residents = [];
  ShelterSettings _settings = const ShelterSettings();
  List<ActivityLogEntry> _activity = [];
  bool _isLoaded = false;

  ShelterRepository({StorageService? storage})
      : _storage = storage ?? StorageService();

  bool get isLoaded => _isLoaded;
  ShelterSettings get settings => _settings;
  List<Resident> get allResidents => List.unmodifiable(_residents);
  List<Resident> get activeResidents =>
      _residents.where((r) => r.isCheckedIn).toList()
        ..sort((a, b) => b.checkInTime.compareTo(a.checkInTime));

  List<Resident> get checkedOutResidents =>
      _residents.where((r) => !r.isCheckedIn).toList()
        ..sort((a, b) => b.checkOutTime!.compareTo(a.checkOutTime!));

  List<ActivityLogEntry> get recentActivity =>
      List.unmodifiable(_activity.take(25));

  int get occupiedBeds =>
      activeResidents.fold(0, (sum, r) => sum + r.partySize);

  int get availableBeds =>
      (_settings.totalCapacity - occupiedBeds).clamp(0, _settings.totalCapacity);

  int get specialNeedsCount =>
      activeResidents.where((r) => r.hasSpecialNeeds).length;

  Future<void> init() async {
    _residents = await _storage.loadResidents();
    _settings = await _storage.loadSettings();
    _activity = await _storage.loadActivity();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> checkInResident(Resident resident) async {
    _residents.insert(0, resident);
    _addActivity(
      ActivityType.checkIn,
      '${resident.fullName} (Party of ${resident.partySize}) checked into ${resident.zone} • Bed ${resident.bedNumber}',
    );
    await _persistAll();
  }

  Future<void> checkOutResident(String residentId, {String? notes}) async {
    final index = _residents.indexWhere((r) => r.id == residentId);
    if (index == -1) return;
    final current = _residents[index];
    _residents[index] = current.copyWith(
      checkOutTime: DateTime.now(),
      checkOutNotes: notes,
    );
    _addActivity(
      ActivityType.checkOut,
      '${current.fullName} checked out from ${current.zone}',
    );
    await _persistAll();
  }

  Future<void> updateResident(Resident updated) async {
    final index = _residents.indexWhere((r) => r.id == updated.id);
    if (index == -1) return;
    _residents[index] = updated;
    _addActivity(
      ActivityType.update,
      'Updated details for ${updated.fullName}',
    );
    await _persistAll();
  }

  Future<void> updateSettings(ShelterSettings newSettings) async {
    _settings = newSettings;
    _addActivity(
      ActivityType.settingsChanged,
      'Updated shelter settings (${newSettings.shelterName}, Cap: ${newSettings.totalCapacity})',
    );
    await _storage.saveSettings(_settings);
    await _storage.saveActivity(_activity);
    notifyListeners();
  }

  Future<void> loadSeedData(List<Resident> seedResidents) async {
    _residents = List.from(seedResidents);
    _activity = [
      ActivityLogEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: ActivityType.update,
        message: 'Loaded ${seedResidents.length} sample shelter records',
        timestamp: DateTime.now(),
      ),
    ];
    await _persistAll();
  }

  Future<void> clearAllRecords() async {
    _residents = [];
    _activity = [];
    await _storage.clearAll();
    notifyListeners();
  }

  void _addActivity(ActivityType type, String message) {
    _activity.insert(
      0,
      ActivityLogEntry(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        type: type,
        message: message,
        timestamp: DateTime.now(),
      ),
    );
    if (_activity.length > 100) {
      _activity = _activity.take(100).toList();
    }
  }

  Future<void> _persistAll() async {
    await _storage.saveResidents(_residents);
    await _storage.saveActivity(_activity);
    notifyListeners();
  }
}
