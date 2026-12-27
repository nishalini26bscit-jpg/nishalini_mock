import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class _ChecklistItem {
  final String title;
  final String category;
  bool isCompleted;

  _ChecklistItem({
    required this.title,
    required this.category,
    this.isCompleted = false,
  });
}

class _EssentialCategory {
  final String title;
  final String details;
  final IconData icon;
  final Color color;

  const _EssentialCategory({
    required this.title,
    required this.details,
    required this.icon,
    required this.color,
  });
}

class SafetyChecklistScreen extends StatefulWidget {
  const SafetyChecklistScreen({super.key});

  @override
  State<SafetyChecklistScreen> createState() => _SafetyChecklistScreenState();
}

class _SafetyChecklistScreenState extends State<SafetyChecklistScreen> {
  final List<_ChecklistItem> _items = [
    _ChecklistItem(
      title: 'Verify all emergency exits are unlocked and clear',
      category: 'Evacuation',
      isCompleted: true,
    ),
    _ChecklistItem(
      title: 'Check first-aid kits and medical supplies',
      category: 'Medical',
      isCompleted: true,
    ),
    _ChecklistItem(
      title: 'Test backup generator and emergency flashlights',
      category: 'Power',
    ),
    _ChecklistItem(
      title: 'Confirm potable water and food ration levels',
      category: 'Supplies',
    ),
    _ChecklistItem(
      title: 'Update resident headcount and bed occupancy log',
      category: 'Operations',
    ),
    _ChecklistItem(
      title: 'Inspect fire extinguishers and smoke alarms',
      category: 'Fire Safety',
    ),
  ];

  static const List<_EssentialCategory> _essentials = [
    _EssentialCategory(
      title: 'Food',
      details: 'Non-perishable rations, canned goods, infant formula',
      icon: Icons.restaurant_rounded,
      color: AppTheme.emergencyAmber,
    ),
    _EssentialCategory(
      title: 'Water',
      details: '1 gallon per person per day (minimum 3-day supply)',
      icon: Icons.water_drop_rounded,
      color: Color(0xFF0284C7),
    ),
    _EssentialCategory(
      title: 'Medicines',
      details: 'Prescription medications, first-aid kit, inhalers',
      icon: Icons.medication_rounded,
      color: AppTheme.safeTeal,
    ),
    _EssentialCategory(
      title: 'Important Documents',
      details: 'IDs, medical records, insurance, emergency contacts',
      icon: Icons.folder_shared_rounded,
      color: AppTheme.primaryNavy,
    ),
  ];

  int get _completedCount => _items.where((item) => item.isCompleted).length;

  void _resetChecklist() {
    setState(() {
      for (final item in _items) {
        item.isCompleted = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = _items.length;
    final completed = _completedCount;
    final progress = total == 0 ? 0.0 : completed / total;
    final percent = (progress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Checklist'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Reset checklist',
            onPressed: _resetChecklist,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.primaryNavy,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Task Completion',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: const TextStyle(
                          color: AppTheme.emergencyAmber,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$completed of $total tasks completed',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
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
            const SizedBox(height: 16),
            ..._items.map(
              (item) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: CheckboxListTile(
                  value: item.isCompleted,
                  activeColor: AppTheme.safeTeal,
                  title: Text(
                    item.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      decoration: item.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                      color: item.isCompleted
                          ? AppTheme.textSecondary
                          : AppTheme.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    item.category,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  onChanged: (checked) {
                    setState(() {
                      item.isCompleted = checked ?? false;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Emergency Essentials',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            ..._essentials.map(
              (essential) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: essential.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(essential.icon, color: essential.color),
                  ),
                  title: Text(
                    essential.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    essential.details,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
