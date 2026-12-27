import 'package:flutter/material.dart';
import '../services/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/capacity_widgets.dart';
import '../widgets/emergency_alert_banner.dart';
import '../widgets/summary_stat_card.dart';

class DashboardScreen extends StatelessWidget {
  final ShelterRepository repository;
  final VoidCallback onQuickCheckIn;
  final VoidCallback onViewResidents;

  const DashboardScreen({
    super.key,
    required this.repository,
    required this.onQuickCheckIn,
    required this.onViewResidents,
  });

  @override
  Widget build(BuildContext context) {
    final settings = repository.settings;
    final occupied = repository.occupiedBeds;
    final total = settings.totalCapacity;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (settings.showAlertBanner) ...[
          EmergencyAlertBanner(message: settings.alertBannerText),
          const SizedBox(height: 14),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        settings.shelterName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    StatusBadge(occupied: occupied, total: total),
                  ],
                ),
                const SizedBox(height: 14),
                CapacityProgressBar(occupied: occupied, total: total),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onQuickCheckIn,
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text('Check In'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onViewResidents,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.people_outline_rounded),
                label: const Text('Residents'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: SummaryStatCard(
                title: 'Active Parties',
                value: '${repository.activeResidents.length}',
                icon: Icons.groups_rounded,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryStatCard(
                title: 'Special Needs',
                value: '${repository.specialNeedsCount}',
                icon: Icons.medical_services_outlined,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryStatCard(
                title: 'Checked Out',
                value: '${repository.checkedOutResidents.length}',
                icon: Icons.check_circle_outline_rounded,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
