import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelter_log/main.dart';
import 'package:shelter_log/screens/check_in_screen.dart';
import 'package:shelter_log/screens/check_out_screen.dart';
import 'package:shelter_log/screens/current_status_screen.dart';
import 'package:shelter_log/screens/dashboard_screen.dart';
import 'package:shelter_log/screens/history_screen.dart';
import 'package:shelter_log/screens/notifications_screen.dart';
import 'package:shelter_log/screens/preparedness_screen.dart';
import 'package:shelter_log/screens/profile_screen.dart';
import 'package:shelter_log/screens/safety_checklist_screen.dart';
import 'package:shelter_log/screens/summary_report_screen.dart';
import 'package:shelter_log/services/storage_service.dart';
import 'package:shelter_log/screens/login_screen.dart';
import 'package:shelter_log/screens/register_screen.dart';

void main() {
  testWidgets('Welcome screen renders ShelterLog branding', (WidgetTester tester) async {
    await tester.pumpWidget(const ShelterLogApp());

    expect(find.text('ShelterLog'), findsOneWidget);
    expect(find.text('EMERGENCY SHELTER CHECK-IN'), findsOneWidget);
    expect(find.text('Enter ShelterLog'), findsOneWidget);
  });

  testWidgets('Login screen validates email, password, and confirm password', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'staff@shelterlog.org');
    await tester.enterText(find.byType(TextFormField).at(1), 'Shelter123');
    await tester.enterText(find.byType(TextFormField).at(2), 'Mismatch123');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('Register screen validates name, email, password, and confirm password', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Full name is required'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
  });

  testWidgets('Dashboard screen displays shelter status, quick access, and check-in records', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));

    expect(find.text('ShelterLog Dashboard'), findsOneWidget);
    expect(find.text('Shelter Status'), findsOneWidget);
    expect(find.text('Checked-In'), findsOneWidget);
    expect(find.text('Checked-Out'), findsOneWidget);
    expect(find.text('Available Capacity'), findsOneWidget);
    expect(find.text('Quick Access'), findsOneWidget);
    expect(find.text('Recent Check-In Records'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsOneWidget);
  });

  testWidgets('CheckInScreen validates required personal and shelter fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CheckInScreen()));

    expect(find.text('Emergency Check-In'), findsOneWidget);
    expect(find.text('Personal Information'), findsOneWidget);
    expect(find.text('Shelter Assignment'), findsOneWidget);
    expect(find.text('Location / Origin *'), findsOneWidget);
    expect(find.text('Check-In Date & Time'), findsOneWidget);
    expect(find.text('Shelter Name *'), findsOneWidget);
    expect(find.text('Shelter ID *'), findsOneWidget);
    expect(find.text('Capacity *'), findsOneWidget);
    expect(find.text('Occupancy Status *'), findsOneWidget);

    await tester.ensureVisible(find.text('Complete Check-In'));
    await tester.tap(find.text('Complete Check-In'));
    await tester.pumpAndSettle();

    expect(find.text('Full name is required'), findsOneWidget);
    expect(find.text('Location is required'), findsOneWidget);
    expect(find.text('Bed ID required'), findsOneWidget);
  });

  testWidgets('CheckOutScreen validates occupant departure fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CheckOutScreen()));

    expect(find.text('Occupant Check-Out'), findsOneWidget);
    expect(find.text('Departure Date & Time'), findsOneWidget);
    expect(find.text('Departure Reason *'), findsOneWidget);

    await tester.ensureVisible(find.text('Confirm Check-Out'));
    await tester.tap(find.text('Confirm Check-Out'));
    await tester.pumpAndSettle();

    expect(find.text('Occupant name is required'), findsOneWidget);
    expect(find.text('Bed / Cot ID is required'), findsOneWidget);
    expect(find.text('Staff name is required'), findsOneWidget);
  });

  testWidgets('HistoryScreen displays saved records and filters by status', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HistoryScreen()));

    expect(find.text('Check-In History'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsOneWidget);
    expect(find.text('David Kim'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Medical'));
    await tester.pumpAndSettle();

    expect(find.text('David Kim'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsNothing);
  });

  testWidgets('CheckInScreen supports editing an existing record', (WidgetTester tester) async {
    const existing = CheckInRecord(
      name: 'Maria Gonzalez',
      zone: 'Family Zone A',
      bed: 'A-12',
      partySize: 3,
      timeAgo: 'Today, 4:15 PM',
      status: 'Checked In',
    );

    await tester.pumpWidget(
      const MaterialApp(home: CheckInScreen(existingRecord: existing)),
    );

    expect(find.text('Edit Check-In Record'), findsOneWidget);
    expect(find.text('Update Record'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsOneWidget);
    expect(find.text('A-12'), findsOneWidget);
  });

  testWidgets('HistoryScreen deletes a record after confirmation', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HistoryScreen()));

    expect(find.text('Maria Gonzalez'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    expect(find.text('Delete Record?'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Maria Gonzalez'), findsNothing);
  });

  testWidgets('HistoryScreen searches by name, shelter ID, or location', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HistoryScreen()));

    await tester.enterText(find.byType(TextField), 'SHL-108');
    await tester.pumpAndSettle();
    expect(find.text('David Kim'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Oakridge');
    await tester.pumpAndSettle();
    expect(find.text('Maria Gonzalez'), findsOneWidget);
    expect(find.text('David Kim'), findsNothing);
  });

  testWidgets('HistoryScreen filters by date and shelter name', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HistoryScreen()));

    await tester.tap(find.text('All Dates'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yesterday').last);
    await tester.pumpAndSettle();

    expect(find.text('Elena Rostova'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsNothing);

    await tester.tap(find.text('Yesterday'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('All Dates').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('All Shelters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Riverdale Aid Center').last);
    await tester.pumpAndSettle();

    expect(find.text('David Kim'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsNothing);
  });

  testWidgets('CurrentStatusScreen displays active, completed, and pending tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CurrentStatusScreen()));

    expect(find.text('Current Status'), findsOneWidget);
    expect(find.text('Active (2)'), findsOneWidget);
    expect(find.text('Completed (2)'), findsOneWidget);
    expect(find.text('Pending (2)'), findsOneWidget);
    expect(find.text('Maria Gonzalez'), findsOneWidget);

    await tester.tap(find.text('Pending (2)'));
    await tester.pumpAndSettle();
    expect(find.text('Priya Patel'), findsOneWidget);
  });

  testWidgets('PreparednessScreen displays emergency safety guidelines', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: PreparednessScreen()));

    expect(find.text('Emergency Preparedness'), findsOneWidget);
    expect(find.text('Safety First'), findsOneWidget);
    expect(find.text('Fire & Evacuation'), findsOneWidget);
    expect(find.text('Medical & First Aid'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Earthquakes'),
      200,
    );
    expect(find.text('Disaster Response Guidance'), findsOneWidget);
    expect(find.text('Floods'), findsOneWidget);
    expect(find.text('Earthquakes'), findsOneWidget);
  });

  testWidgets('SafetyChecklistScreen tracks task completion', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SafetyChecklistScreen()));

    expect(find.text('Safety Checklist'), findsOneWidget);
    expect(find.text('2 of 6 tasks completed'), findsOneWidget);

    await tester.tap(
      find.text('Test backup generator and emergency flashlights'),
    );
    await tester.pumpAndSettle();

    expect(find.text('3 of 6 tasks completed'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Important Documents'),
      200,
    );
    expect(find.text('Emergency Essentials'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Water'), findsOneWidget);
    expect(find.text('Medicines'), findsOneWidget);
    expect(find.text('Important Documents'), findsOneWidget);
  });

  testWidgets('SummaryReportScreen displays occupancy overview and download button', (WidgetTester tester) async {
    const sample = [
      CheckInRecord(
        name: 'Maria Gonzalez',
        zone: 'Family Zone A',
        bed: 'A-12',
        partySize: 3,
        timeAgo: '8m ago',
        status: 'Checked In',
      ),
    ];

    await tester.pumpWidget(
      const MaterialApp(home: SummaryReportScreen(records: sample)),
    );

    expect(find.text('Summary Report'), findsOneWidget);
    expect(find.text('Occupancy Overview'), findsOneWidget);
    expect(find.text('Download Summary Report'), findsOneWidget);
  });

  testWidgets('ProfileScreen displays and updates user profile', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));

    expect(find.text('User Profile'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsNWidgets(2));
    expect(find.text('Save Profile'), findsOneWidget);
  });

  testWidgets('NotificationsScreen displays check-in, check-out, and safety alerts', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: NotificationsScreen()));

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Emergency Safety Alert'), findsOneWidget);
    expect(find.text('New Check-In Recorded'), findsOneWidget);
    expect(find.text('Occupant Checked Out'), findsOneWidget);
  });

  test('StorageService saves and retrieves shelter records', () async {
    final tempFile =
        '${Directory.systemTemp.path}/test_shelterlog_${DateTime.now().millisecondsSinceEpoch}.json';
    final storage = StorageService(filePath: tempFile);

    const records = [
      CheckInRecord(
        name: 'Maria Gonzalez',
        zone: 'Family Zone A',
        bed: 'A-12',
        partySize: 3,
        timeAgo: '8m ago',
        status: 'Checked In',
        shelterId: 'SHL-104',
        location: 'Oakridge',
      ),
    ];

    await storage.saveRecords(records);
    final loaded = await storage.loadRecords();

    expect(loaded.length, 1);
    expect(loaded.first.name, 'Maria Gonzalez');
    expect(loaded.first.shelterId, 'SHL-104');
    expect(loaded.first.location, 'Oakridge');

    final file = File(tempFile);
    if (await file.exists()) {
      await file.delete();
    }
  });
}
