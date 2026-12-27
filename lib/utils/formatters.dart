import 'package:intl/intl.dart';

class Formatters {
  static final DateFormat _timeFormat = DateFormat('h:mm a');
  static final DateFormat _dateTimeFormat = DateFormat('MMM d, h:mm a');

  static String formatTime(DateTime dt) => _timeFormat.format(dt);

  static String formatDateTime(DateTime dt) => _dateTimeFormat.format(dt);

  static String formatDuration(DateTime start, DateTime end) {
    final diff = end.difference(start);
    if (diff.inMinutes < 1) return '< 1 min';
    if (diff.inHours < 1) return '${diff.inMinutes}m';
    final hours = diff.inHours;
    final mins = diff.inMinutes.remainder(60);
    if (mins == 0) return '${hours}h';
    return '${hours}h ${mins}m';
  }
}
