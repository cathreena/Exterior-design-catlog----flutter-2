import 'package:flutter_test/flutter_test.dart';
import 'package:home_exterior_catalog/main.dart';

void main() {
  testWidgets('Home page shows house listings', (WidgetTester tester) async {
    // Load our app
    await tester.pumpWidget(const MyApp());

    // Verify the AppBar title is present
    expect(find.text('Home Exterior Design Catalog'), findsOneWidget);

    // Verify all house names appear
    expect(find.text('Bungalow'), findsOneWidget);
    expect(find.text('Mansion'), findsOneWidget);
    expect(find.text('Minimal House'), findsOneWidget);
    expect(find.text('Luxury Villa'), findsOneWidget);

    // Check for at least one "View Details" button
    expect(find.text('View Details'), findsWidgets);
  });

  testWidgets('Clicking View Details button works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Tap the first "View Details" button
    await tester.tap(find.text('View Details').first);
    await tester.pump();

    // Currently, the onPressed is empty so no UI change
    expect(find.text('View Details'), findsWidgets);
  });
}
