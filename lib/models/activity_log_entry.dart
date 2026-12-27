enum ActivityType {
  checkIn,
  checkOut,
  update,
  settingsChanged,
}

class ActivityLogEntry {
  final String id;
  final ActivityType type;
  final String message;
  final DateTime timestamp;

  const ActivityLogEntry({
    required this.id,
    required this.type,
    required this.message,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ActivityLogEntry.fromJson(Map<String, dynamic> json) {
    return ActivityLogEntry(
      id: json['id'] as String,
      type: ActivityType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => ActivityType.update,
      ),
      message: json['message'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
