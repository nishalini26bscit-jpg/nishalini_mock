# Shelter Log

**Shelter Log** is a modern, user-friendly emergency shelter check-in log application built with Flutter and Material 3. It is designed for rapid, offline-first intake, bed/zone management, special-needs tracking, and check-out logging during emergency response operations.

## Key Features

- **Live Capacity Dashboard**: Real-time occupancy meter, available bed count, status indicator (Open / Near Capacity / Full), emergency alert banner, and recent activity feed.
- **Fast Resident Check-In**: Capture full name, age group, gender, contact info, emergency contact, party size, zone/bed assignment, and medical/special-needs flags.
- **Active Resident Directory**: Searchable and filterable list of currently checked-in residents with quick detail inspection, bed/note updates, and one-tap check-out.
- **Check-Out History**: Audit log of past residents with check-in/check-out timestamps, stay duration, and destination notes.
- **Shelter Settings & Export**: Configure shelter name, total bed capacity, and zones; copy a formatted shift summary report to the clipboard.

## Architecture

```
lib/
├── main.dart
├── app.dart
├── theme/          # Material 3 theme, colors, status styles
├── models/         # Resident, ShelterSettings, ActivityLogEntry, enums
├── services/       # StorageService, ShelterRepository, demo seed data
├── utils/          # Date/duration formatters, summary report generator
├── widgets/        # Reusable cards, badges, tiles, filters, banners
└── screens/        # Dashboard, Check-In, Residents, History, Settings
```
