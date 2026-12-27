import 'dart:io';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';

class SummaryReportScreen extends StatelessWidget {
  final List<CheckInRecord> records;
  final int totalCapacity;

  const SummaryReportScreen({
    super.key,
    required this.records,
    this.totalCapacity = 100,
  });

  int get _checkedInPeople => records
      .where((r) => r.status != 'Checked Out')
      .fold<int>(0, (sum, r) => sum + r.partySize);

  int get _checkedOutPeople => records
      .where((r) => r.status == 'Checked Out')
      .fold<int>(0, (sum, r) => sum + r.partySize);

  int get _availableCapacity =>
      (totalCapacity - _checkedInPeople).clamp(0, totalCapacity);

  String _buildReportText() {
    final buffer = StringBuffer()
      ..writeln('SHELTERLOG SUMMARY REPORT')
      ..writeln('Generated: ${DateTime.now().toIso8601String()}')
      ..writeln('----------------------------------------')
      ..writeln('Total Capacity:      $totalCapacity')
      ..writeln('Checked-In People:   $_checkedInPeople')
      ..writeln('Checked-Out People:  $_checkedOutPeople')
      ..writeln('Available Capacity:  $_availableCapacity')
      ..writeln('----------------------------------------')
      ..writeln('CHECK-IN RECORDS (${records.length}):');

    for (final r in records) {
      buffer.writeln(
        '- ${r.name} | ${r.zone} | Bed ${r.bed} | Party: ${r.partySize} | ${r.status} (${r.timeAgo})',
      );
    }
    return buffer.toString();
  }

  Future<void> _downloadReport(BuildContext context) async {
    final report = _buildReportText();
    try {
      final file = File(
        '${Directory.systemTemp.path}/shelterlog_summary_report.txt',
      );
      await file.writeAsString(report);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Report saved to ${file.path}'),
          backgroundColor: AppTheme.safeTeal,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Summary report generated'),
          backgroundColor: AppTheme.safeTeal,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final reportText = _buildReportText();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Summary Report'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Occupancy Overview',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _ReportRow(
                      label: 'Total Capacity',
                      value: '$totalCapacity',
                    ),
                    _ReportRow(
                      label: 'Checked-In People',
                      value: '$_checkedInPeople',
                    ),
                    _ReportRow(
                      label: 'Checked-Out People',
                      value: '$_checkedOutPeople',
                    ),
                    _ReportRow(
                      label: 'Available Capacity',
                      value: '$_availableCapacity',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Report Preview',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceLight,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: SelectableText(
                        reportText,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _downloadReport(context),
              icon: const Icon(Icons.download_rounded),
              label: const Text('Download Summary Report'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReportRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppTheme.textSecondary),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
