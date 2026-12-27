import 'package:flutter/material.dart';
import 'app_theme.dart';

enum ShelterCapacityStatus {
  open,
  nearCapacity,
  full,
}

class StatusStyles {
  static ShelterCapacityStatus getCapacityStatus(int occupied, int total) {
    if (total <= 0 || occupied >= total) {
      return ShelterCapacityStatus.full;
    }
    final ratio = occupied / total;
    if (ratio >= 0.85) {
      return ShelterCapacityStatus.nearCapacity;
    }
    return ShelterCapacityStatus.open;
  }

  static Color statusColor(ShelterCapacityStatus status) {
    switch (status) {
      case ShelterCapacityStatus.open:
        return AppColors.success;
      case ShelterCapacityStatus.nearCapacity:
        return AppColors.warning;
      case ShelterCapacityStatus.full:
        return AppColors.danger;
    }
  }

  static String statusLabel(ShelterCapacityStatus status) {
    switch (status) {
      case ShelterCapacityStatus.open:
        return 'OPEN';
      case ShelterCapacityStatus.nearCapacity:
        return 'NEAR CAPACITY';
      case ShelterCapacityStatus.full:
        return 'FULL';
    }
  }
}
