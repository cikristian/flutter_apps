import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/main.dart';

void main() {
  testWidgets('Home page loads with login fields', (WidgetTester tester) async {
    // Build the HealthApp widget.
    await tester.pumpWidget(HealthApp());

    // Verify that login fields appear.
    expect(find.text('Health App - Login'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Navigate to BMI Calculator page', (WidgetTester tester) async {
    await tester.pumpWidget(HealthApp());

    // Tap the BMI Calculator button.
    await tester.tap(find.text('BMI Calculator'));
    await tester.pumpAndSettle(); // Wait for navigation animation.

    // Verify the BMI Calculator screen loaded.
    expect(find.text('BMI Calculator'), findsOneWidget);
    expect(find.text('Height (cm)'), findsOneWidget);
    expect(find.text('Weight (kg)'), findsOneWidget);
  });

  testWidgets('Navigate to Appointment page', (WidgetTester tester) async {
    await tester.pumpWidget(HealthApp());

    // Tap the Book Appointment button.
    await tester.tap(find.text('Book Appointment'));
    await tester.pumpAndSettle();

    // Verify appointment page loaded.
    expect(find.text('Book Appointment'), findsOneWidget);
    expect(find.text('Your Name'), findsOneWidget);
  });
}
