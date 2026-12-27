import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/resident.dart';
import '../models/shelter_settings.dart';
import '../models/activity_log_entry.dart';

class StorageService {
  static const String _residentsKey = 'shelter_log_residents_v1';
  static const String _settingsKey = 'shelter_log_settings_v1';
  static const String _activityKey = 'shelter_log_activity_v1';

  Future<List<Resident>> loadResidents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_residentsKey);
    if (raw == null || raw.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => Resident.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveResidents(List<Resident> residents) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(residents.map((e) => e.toJson()).toList());
    await prefs.setString(_residentsKey, encoded);
  }

  Future<ShelterSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_settingsKey);
    if (raw == null || raw.isEmpty) return const ShelterSettings();
    return ShelterSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveSettings(ShelterSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  Future<List<ActivityLogEntry>> loadActivity() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_activityKey);
    if (raw == null || raw.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => ActivityLogEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveActivity(List<ActivityLogEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(entries.map((e) => e.toJson()).toList());
    await prefs.setString(_activityKey, encoded);
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_residentsKey);
    await prefs.remove(_activityKey);
  }
}
