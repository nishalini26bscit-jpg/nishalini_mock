import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'check_in_screen.dart';
import 'dashboard_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _searchController = TextEditingController();
  String _selectedStatus = 'All';
  String _selectedDateFilter = 'All Dates';
  String _selectedShelterFilter = 'All Shelters';

  static const List<String> _filters = [
    'All',
    'Checked In',
    'Medical',
    'Checked Out',
  ];

  static const List<String> _dateFilters = [
    'All Dates',
    'Today',
    'Yesterday',
  ];

  static const List<String> _shelterFilters = [
    'All Shelters',
    'Central Relief Shelter',
    'Riverdale Aid Center',
  ];

  static const List<CheckInRecord> _savedRecords = [
    CheckInRecord(
      name: 'Maria Gonzalez',
      zone: 'Family Zone A',
      bed: 'A-12',
      partySize: 3,
      timeAgo: 'Today, 4:15 PM',
      status: 'Checked In',
      shelterId: 'SHL-104',
      location: 'Oakridge',
    ),
    CheckInRecord(
      name: 'David Kim',
      zone: 'Medical Bay',
      bed: 'M-04',
      partySize: 1,
      timeAgo: 'Today, 3:50 PM',
      status: 'Medical',
      shelterId: 'SHL-108',
      shelterName: 'Riverdale Aid Center',
      location: 'Riverdale',
    ),
    CheckInRecord(
      name: 'Sarah Jenkins',
      zone: 'General Hall B',
      bed: 'B-19',
      partySize: 2,
      timeAgo: 'Today, 3:10 PM',
      status: 'Checked In',
    ),
    CheckInRecord(
      name: 'Omar Hassan',
      zone: 'General Hall A',
      bed: 'A-07',
      partySize: 1,
      timeAgo: 'Today, 2:05 PM',
      status: 'Checked Out',
    ),
    CheckInRecord(
      name: 'Elena Rostova',
      zone: 'Family Zone A',
      bed: 'A-03',
      partySize: 4,
      timeAgo: 'Yesterday, 9:40 PM',
      status: 'Checked In',
    ),
    CheckInRecord(
      name: 'Marcus Vance',
      zone: 'General Hall B',
      bed: 'B-11',
      partySize: 1,
      timeAgo: 'Yesterday, 6:20 PM',
      status: 'Checked Out',
    ),
  ];

  late List<CheckInRecord> _records;

  @override
  void initState() {
    super.initState();
    _records = List<CheckInRecord>.from(_savedRecords);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _editRecord(CheckInRecord record) async {
    final updated = await Navigator.of(context).push<CheckInRecord>(
      MaterialPageRoute<CheckInRecord>(
        builder: (_) => CheckInScreen(existingRecord: record),
      ),
    );
    if (updated != null && mounted) {
      final index = _records.indexOf(record);
      if (index != -1) {
        setState(() {
          _records[index] = updated;
        });
      }
    }
  }

  Future<void> _confirmDeleteRecord(CheckInRecord record) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Record?'),
        content: Text(
          'Remove ${record.name} (Bed ${record.bed}) from shelter history?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.emergencyCoral,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() {
        _records.remove(record);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Removed ${record.name}'),
        ),
      );
    }
  }

  List<CheckInRecord> get _filteredRecords {
    final query = _searchController.text.trim().toLowerCase();
    return _records.where((record) {
      final matchesStatus =
          _selectedStatus == 'All' || record.status == _selectedStatus;
      final matchesDate = _selectedDateFilter == 'All Dates' ||
          record.timeAgo.startsWith(_selectedDateFilter);
      final matchesShelter = _selectedShelterFilter == 'All Shelters' ||
          record.shelterName == _selectedShelterFilter;
      final matchesQuery = query.isEmpty ||
          record.name.toLowerCase().contains(query) ||
          record.shelterId.toLowerCase().contains(query) ||
          record.location.toLowerCase().contains(query) ||
          record.zone.toLowerCase().contains(query) ||
          record.bed.toLowerCase().contains(query);
      return matchesStatus && matchesDate && matchesShelter && matchesQuery;
    }).toList();
  }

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
    final records = _filteredRecords;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Check-In History'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search by name, shelter ID, or location...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final selected = _selectedStatus == filter;
                  return ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    selectedColor: AppTheme.emergencyAmber.withValues(
                      alpha: 0.28,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedStatus = filter);
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedDateFilter,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Date',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      items: _dateFilters
                          .map(
                            (d) => DropdownMenuItem(value: d, child: Text(d)),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedDateFilter = value);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedShelterFilter,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Shelter Name',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      items: _shelterFilters
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: Text(s, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedShelterFilter = value);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: records.isEmpty
                  ? const Center(
                      child: Text(
                        'No matching shelter records found.',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: records.length,
                      itemBuilder: (context, index) {
                        final record = records[index];
                        final badgeColor = _statusColor(record.status);
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            onTap: () => _editRecord(record),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            leading: CircleAvatar(
                              backgroundColor: AppTheme.primaryNavy.withValues(
                                alpha: 0.1,
                              ),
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
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              '${record.shelterId} • ${record.location} • Bed ${record.bed}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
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
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: AppTheme.emergencyCoral,
                                  ),
                                  tooltip: 'Delete record',
                                  onPressed: () => _confirmDeleteRecord(record),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
