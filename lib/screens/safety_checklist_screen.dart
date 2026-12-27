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
          ],
        ),
      ),
    );
  }
}
