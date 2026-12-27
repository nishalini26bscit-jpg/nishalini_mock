import 'dart:convert';
import 'dart:io';
import '../screens/dashboard_screen.dart';

class StorageService {
  final String filePath;

  StorageService({String? filePath})
      : filePath = filePath ??
            '${Directory.systemTemp.path}/shelterlog_records.json';

  Future<void> saveRecords(List<CheckInRecord> records) async {
    final file = File(filePath);
    final encoded = jsonEncode(records.map((r) => r.toJson()).toList());
    await file.writeAsString(encoded);
  }

  Future<List<CheckInRecord>> loadRecords() async {
    final file = File(filePath);
    if (!await file.exists()) {
      return [];
    }
    final raw = await file.readAsString();
    if (raw.trim().isEmpty) {
      return [];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => CheckInRecord.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
