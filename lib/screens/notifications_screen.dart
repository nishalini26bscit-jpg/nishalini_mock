import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class _AppNotification {
  final String title;
  final String message;
  final String category;
  final String timeAgo;
  bool isRead;

  _AppNotification({
    required this.title,
    required this.message,
    required this.category,
    required this.timeAgo,
    this.isRead = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Check-In',
    'Check-Out',
    'Safety Alert',
  ];

  final List<_AppNotification> _notifications = [
    _AppNotification(
      title: 'Emergency Safety Alert',
      message: 'Severe wind advisory issued. Keep interior shelter doors closed.',
      category: 'Safety Alert',
      timeAgo: '5m ago',
    ),
    _AppNotification(
      title: 'New Check-In Recorded',
      message: 'Maria Gonzalez (Party of 3) assigned to Family Zone A, Bed A-12.',
      category: 'Check-In',
      timeAgo: '8m ago',
    ),
    _AppNotification(
      title: 'Occupant Checked Out',
      message: 'Omar Hassan departed from General Hall A, Bed A-07.',
      category: 'Check-Out',
      timeAgo: '1h ago',
      isRead: true,
    ),
    _AppNotification(
      title: 'Medical Bay Check-In',
      message: 'David Kim assigned to Medical Bay, Bed M-04.',
      category: 'Check-In',
      timeAgo: '2h ago',
      isRead: true,
    ),
  ];

  List<_AppNotification> get _filteredNotifications {
    if (_selectedCategory == 'All') return _notifications;
    return _notifications
        .where((n) => n.category == _selectedCategory)
        .toList();
  }

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n.isRead = true;
      }
    });
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Safety Alert':
        return Icons.warning_amber_rounded;
      case 'Check-Out':
        return Icons.logout_rounded;
      default:
        return Icons.how_to_reg_rounded;
    }
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Safety Alert':
        return AppTheme.emergencyCoral;
      case 'Check-Out':
        return AppTheme.primaryNavy;
      default:
        return AppTheme.safeTeal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredNotifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: const Text(
              'Mark all read',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  return ChoiceChip(
                    label: Text(cat),
                    selected: _selectedCategory == cat,
                    selectedColor: AppTheme.emergencyAmber.withValues(
                      alpha: 0.28,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedCategory = cat);
                    },
                  );
                },
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final color = _categoryColor(item.category);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    color: item.isRead
                        ? AppTheme.cardWhite
                        : color.withValues(alpha: 0.05),
                    child: ListTile(
                      onTap: () => setState(() => item.isRead = true),
                      leading: CircleAvatar(
                        backgroundColor: color.withValues(alpha: 0.14),
                        child: Icon(_categoryIcon(item.category), color: color),
                      ),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontWeight:
                              item.isRead ? FontWeight.w600 : FontWeight.w800,
                        ),
                      ),
                      subtitle: Text(
                        item.message,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      trailing: Text(
                        item.timeAgo,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.textSecondary,
                        ),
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
