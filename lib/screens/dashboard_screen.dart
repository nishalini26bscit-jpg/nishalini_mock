import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'check_in_screen.dart';
import 'check_out_screen.dart';
import 'current_status_screen.dart';
import 'history_screen.dart';
import 'notifications_screen.dart';
import 'preparedness_screen.dart';
import 'profile_screen.dart';
import 'safety_checklist_screen.dart';
import 'summary_report_screen.dart';

class CheckInRecord {
  final String name;
  final String zone;
  final String bed;
  final int partySize;
  final String timeAgo;
  final String status;
  final String shelterId;
  final String shelterName;
  final String location;

  const CheckInRecord({
    required this.name,
    required this.zone,
    required this.bed,
    required this.partySize,
    required this.timeAgo,
    required this.status,
    this.shelterId = 'SHL-104',
    this.shelterName = 'Central Relief Shelter',
    this.location = 'Central District',
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'zone': zone,
        'bed': bed,
        'partySize': partySize,
        'timeAgo': timeAgo,
        'status': status,
        'shelterId': shelterId,
        'shelterName': shelterName,
        'location': location,
      };

  factory CheckInRecord.fromJson(Map<String, dynamic> json) => CheckInRecord(
        name: json['name'] as String? ?? '',
        zone: json['zone'] as String? ?? '',
        bed: json['bed'] as String? ?? '',
        partySize: json['partySize'] as int? ?? 1,
        timeAgo: json['timeAgo'] as String? ?? '',
        status: json['status'] as String? ?? 'Checked In',
        shelterId: json['shelterId'] as String? ?? 'SHL-104',
        shelterName:
            json['shelterName'] as String? ?? 'Central Relief Shelter',
        location: json['location'] as String? ?? 'Central District',
      );
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const List<CheckInRecord> _recentCheckIns = [
    CheckInRecord(
      name: 'Maria Gonzalez',
      zone: 'Family Zone A',
      bed: 'A-12',
      partySize: 3,
      timeAgo: '8m ago',
      status: 'Checked In',
    ),
    CheckInRecord(
      name: 'David Kim',
      zone: 'Medical Bay',
      bed: 'M-04',
      partySize: 1,
      timeAgo: '22m ago',
      status: 'Medical',
    ),
    CheckInRecord(
      name: 'Sarah Jenkins',
      zone: 'General Hall B',
      bed: 'B-19',
      partySize: 2,
      timeAgo: '45m ago',
      status: 'Checked In',
    ),
    CheckInRecord(
      name: 'Omar Hassan',
      zone: 'General Hall A',
      bed: 'A-07',
      partySize: 1,
      timeAgo: '1h ago',
      status: 'Checked Out',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const totalCapacity = 100;
    final checkedInPeople = _recentCheckIns
        .where((r) => r.status != 'Checked Out')
        .fold<int>(0, (sum, r) => sum + r.partySize);
    final checkedOutPeople = _recentCheckIns
        .where((r) => r.status == 'Checked Out')
        .fold<int>(0, (sum, r) => sum + r.partySize);
    final availableCapacity = (totalCapacity - checkedInPeople).clamp(0, totalCapacity);
    final occupancyRatio = checkedInPeople / totalCapacity;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ShelterLog Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.summarize_outlined),
            tooltip: 'Summary Report',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SummaryReportScreen(
                    records: _recentCheckIns,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline_rounded),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Alerts',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Shelter Status Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppTheme.primaryNavy, Color(0xFF1E3A5F)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryNavy.withValues(alpha: 0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Shelter Status',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.safeTeal.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppTheme.safeTeal),
                        ),
                        child: const Text(
                          'OPERATIONAL',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _StatusMetric(
                        value: '$checkedInPeople',
                        label: 'Checked-In',
                      ),
                      const SizedBox(width: 24),
                      _StatusMetric(
                        value: '$checkedOutPeople',
                        label: 'Checked-Out',
                      ),
                      const SizedBox(width: 24),
                      _StatusMetric(
                        value: '$availableCapacity / $totalCapacity',
                        label: 'Available Capacity',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: occupancyRatio,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.emergencyAmber,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Quick Access Features
            const Text(
              'Quick Access',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _QuickAccessCard(
                    icon: Icons.person_add_rounded,
                    label: 'Check-In',
                    color: AppTheme.emergencyAmber,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const CheckInScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAccessCard(
                    icon: Icons.groups_rounded,
                    label: 'Status',
                    color: AppTheme.safeTeal,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const CurrentStatusScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAccessCard(
                    icon: Icons.checklist_rounded,
                    label: 'Checklist',
                    color: AppTheme.primaryNavy,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const SafetyChecklistScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAccessCard(
                    icon: Icons.campaign_rounded,
                    label: 'Safety',
                    color: AppTheme.emergencyCoral,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const PreparednessScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Check-In Records
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Check-In Records',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const HistoryScreen(),
                      ),
                    );
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._recentCheckIns.map((record) => _CheckInRecordTile(record: record)),
          ],
        ),
      ),
    );
  }
}

class _StatusMetric extends StatelessWidget {
  final String value;
  final String label;

  const _StatusMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.75),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: AppTheme.cardWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckInRecordTile extends StatelessWidget {
  final CheckInRecord record;

  const _CheckInRecordTile({required this.record});

  Color _statusColor(String status) {
    switch (status) {
      case 'Medical':
        return AppTheme.emergencyCoral;
      case 'Checked Out':
        return AppTheme.textSecondary;
      default:
        return AppTheme.safeTeal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = _statusColor(record.status);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: record.status == 'Checked Out'
            ? null
            : () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CheckOutScreen(
                      initialName: record.name,
                      initialBed: record.bed,
                      initialZone: record.zone,
                    ),
                  ),
                );
              },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: AppTheme.primaryNavy.withValues(alpha: 0.1),
          child: Text(
            record.name[0],
            style: const TextStyle(
              color: AppTheme.primaryNavy,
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
          style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.12),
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
  }
}
