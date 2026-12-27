import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class PreparednessScreen extends StatelessWidget {
  const PreparednessScreen({super.key});

  static const List<_SafetyGuideline> _guidelines = [
    _SafetyGuideline(
      title: 'Fire & Evacuation',
      icon: Icons.local_fire_department_rounded,
      color: AppTheme.emergencyCoral,
      steps: [
        'Locate the two nearest emergency exits upon arrival.',
        'If an alarm sounds, leave belongings behind and walk calmly.',
        'Gather at the designated outdoor assembly point for headcount.',
      ],
    ),
    _SafetyGuideline(
      title: 'Medical & First Aid',
      icon: Icons.medical_services_rounded,
      color: AppTheme.safeTeal,
      steps: [
        'Report any injury, fever, or breathing difficulty to staff immediately.',
        'Keep Medical Bay aisles and doorways clear at all times.',
        'Inform intake staff of essential medications or severe allergies.',
      ],
    ),
    _SafetyGuideline(
      title: 'Severe Weather',
      icon: Icons.thunderstorm_rounded,
      color: AppTheme.primaryNavy,
      steps: [
        'Move to interior shelter zones away from windows and glass.',
        'Keep flashlights, water, and emergency kits within reach.',
        'Wait for official all-clear announcements before exiting.',
      ],
    ),
    _SafetyGuideline(
      title: 'Shelter Hygiene & Conduct',
      icon: Icons.clean_hands_rounded,
      color: AppTheme.emergencyAmber,
      steps: [
        'Wash or sanitize hands before meals and after using restrooms.',
        'Keep personal items stored neatly to keep walkways clear.',
        'Follow posted quiet hours so all residents can rest safely.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Preparedness'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.emergencyCoral.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.emergencyCoral.withValues(alpha: 0.35),
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.health_and_safety_rounded,
                    color: AppTheme.emergencyCoral,
                    size: 30,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Safety First',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Stay calm and follow shelter staff instructions during any emergency.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ..._guidelines.map((item) => _GuidelineCard(guideline: item)),
          ],
        ),
      ),
    );
  }
}

class _SafetyGuideline {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> steps;

  const _SafetyGuideline({
    required this.title,
    required this.icon,
    required this.color,
    required this.steps,
  });
}

class _GuidelineCard extends StatelessWidget {
  final _SafetyGuideline guideline;

  const _GuidelineCard({required this.guideline});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: guideline.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(guideline.icon, color: guideline.color, size: 22),
                ),
                const SizedBox(width: 12),
                Text(
                  guideline.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...guideline.steps.map(
              (step) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: guideline.color,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        step,
                        style: const TextStyle(
                          fontSize: 13.5,
                          height: 1.4,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
