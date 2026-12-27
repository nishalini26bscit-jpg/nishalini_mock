import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/status_styles.dart';

class StatusBadge extends StatelessWidget {
  final int occupied;
  final int total;

  const StatusBadge({
    super.key,
    required this.occupied,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final status = StatusStyles.getCapacityStatus(occupied, total);
    final color = StatusStyles.statusColor(status);
    final label = StatusStyles.statusLabel(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class CapacityProgressBar extends StatelessWidget {
  final int occupied;
  final int total;

  const CapacityProgressBar({
    super.key,
    required this.occupied,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final status = StatusStyles.getCapacityStatus(occupied, total);
    final color = StatusStyles.statusColor(status);
    final progress = total > 0 ? (occupied / total).clamp(0.0, 1.0) : 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$occupied occupied',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(total - occupied).clamp(0, total)} beds available',
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
