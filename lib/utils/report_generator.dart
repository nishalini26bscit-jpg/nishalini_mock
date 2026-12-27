import '../models/resident.dart';
import '../models/shelter_settings.dart';
import 'formatters.dart';

class ReportGenerator {
  static String buildShiftSummary({
    required ShelterSettings settings,
    required List<Resident> activeResidents,
    required List<Resident> checkedOutResidents,
  }) {
    final occupied = activeResidents.fold(0, (sum, r) => sum + r.partySize);
    final available = (settings.totalCapacity - occupied).clamp(
      0,
      settings.totalCapacity,
    );
    final specialNeeds = activeResidents.where((r) => r.hasSpecialNeeds).length;

    final buffer = StringBuffer()
      ..writeln('=== SHELTER LOG SHIFT SUMMARY ===')
      ..writeln('Shelter: ${settings.shelterName}')
      ..writeln('Generated: ${Formatters.formatDateTime(DateTime.now())}')
      ..writeln('Occupancy: $occupied / ${settings.totalCapacity} beds ($available available)')
      ..writeln('Active Parties: ${activeResidents.length}')
      ..writeln('Special Needs Cases: $specialNeeds')
      ..writeln('Total Checked Out: ${checkedOutResidents.length}')
      ..writeln('');

    if (activeResidents.isNotEmpty) {
      buffer.writeln('--- Active Residents ---');
      for (final r in activeResidents) {
        buffer.writeln(
          '• ${r.fullName} (Party: ${r.partySize}) | ${r.zone} Bed ${r.bedNumber} | In: ${Formatters.formatTime(r.checkInTime)}',
        );
      }
    }

    return buffer.toString().trim();
  }
}
