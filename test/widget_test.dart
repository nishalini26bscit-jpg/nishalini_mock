import 'package:flutter_test/flutter_test.dart';
import 'package:shelter_log/main.dart';

void main() {
  testWidgets('Welcome screen renders ShelterLog branding', (WidgetTester tester) async {
    await tester.pumpWidget(const ShelterLogApp());

    expect(find.text('ShelterLog'), findsOneWidget);
    expect(find.text('EMERGENCY SHELTER CHECK-IN'), findsOneWidget);
    expect(find.text('Enter ShelterLog'), findsOneWidget);
  });
}
