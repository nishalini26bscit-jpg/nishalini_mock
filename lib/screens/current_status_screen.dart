import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';

class CurrentStatusScreen extends StatelessWidget {
  const CurrentStatusScreen({super.key});

  static const List<CheckInRecord> _activeRecords = [
    CheckInRecord(
      name: 'Maria Gonzalez',
      zone: 'Family Zone A',
      bed: 'A-12',
      partySize: 3,
      timeAgo: '8m ago',
      status: 'Active',
    ),
    CheckInRecord(
      name: 'David Kim',
      zone: 'Medical Bay',
      bed: 'M-04',
      partySize: 1,
      timeAgo: '22m ago',
      status: 'Active',
    ),
  ];

  static const List<CheckInRecord> _completedRecords = [
    CheckInRecord(
      name: 'Omar Hassan',
      zone: 'General Hall A',
      bed: 'A-07',
      partySize: 1,
      timeAgo: '1h ago',
      status: 'Completed',
    ),
    CheckInRecord(
      name: 'Marcus Vance',
      zone: 'General Hall B',
      bed: 'B-11',
      partySize: 1,
      timeAgo: 'Yesterday',
      status: 'Completed',
    ),
  ];

  static const List<CheckInRecord> _pendingRecords = [
    CheckInRecord(
      name: 'Liam O\'Connor',
      zone: 'Intake Desk',
      bed: 'Pending',
      partySize: 2,
      timeAgo: '3m ago',
      status: 'Pending',
    ),
    CheckInRecord(
      name: 'Priya Patel',
      zone: 'Intake Desk',
      bed: 'Pending',
      partySize: 4,
      timeAgo: '11m ago',
      status: 'Pending',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Current Status'),
          bottom: TabBar(
            indicatorColor: AppTheme.emergencyAmber,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'Active (${_activeRecords.length})'),
              Tab(text: 'Completed (${_completedRecords.length})'),
              Tab(text: 'Pending (${_pendingRecords.length})'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _StatusRecordList(
              records: _activeRecords,
              badgeColor: AppTheme.safeTeal,
            ),
            _StatusRecordList(
              records: _completedRecords,
              badgeColor: AppTheme.textSecondary,
            ),
            _StatusRecordList(
              records: _pendingRecords,
              badgeColor: AppTheme.emergencyAmber,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRecordList extends StatelessWidget {
  final List<CheckInRecord> records;
  final Color badgeColor;

  const _StatusRecordList({
    required this.records,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return const Center(
        child: Text(
          'No records in this category.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: records.length,
      itemBuilder: (context, index) {
        final record = records[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: CircleAvatar(
              backgroundColor: badgeColor.withValues(alpha: 0.14),
              child: Text(
                record.name[0],
                style: TextStyle(
                  color: badgeColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            title: Text(
              record.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              '${record.zone} • Bed ${record.bed} • Party of ${record.partySize}',
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    record.status,
                    style: TextStyle(
                      color: badgeColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  record.timeAgo,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
