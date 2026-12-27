import 'package:flutter/material.dart';
import '../models/resident.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

class ResidentListTile extends StatelessWidget {
  final Resident resident;
  final VoidCallback onTap;
  final VoidCallback? onCheckOut;

  const ResidentListTile({
    super.key,
    required this.resident,
    required this.onTap,
    this.onCheckOut,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: resident.hasSpecialNeeds
                    ? AppColors.accent.withValues(alpha: 0.15)
                    : AppColors.primary.withValues(alpha: 0.12),
                child: Text(
                  resident.fullName.isNotEmpty
                      ? resident.fullName[0].toUpperCase()
                      : '?',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: resident.hasSpecialNeeds
                        ? AppColors.accent
                        : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            resident.fullName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (resident.hasSpecialNeeds)
                          const Padding(
                            padding: EdgeInsets.only(left: 6),
                            child: Icon(
                              Icons.medical_services_outlined,
                              size: 16,
                              color: AppColors.accent,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${resident.zone} • Bed ${resident.bedNumber} • Party of ${resident.partySize}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Checked in ${Formatters.formatDateTime(resident.checkInTime)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (onCheckOut != null)
                IconButton(
                  tooltip: 'Check Out',
                  icon: const Icon(Icons.logout_rounded),
                  color: AppColors.primary,
                  onPressed: onCheckOut,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
