import 'package:flutter_test/flutter_test.dart';
import 'package:villa_stay_app/app.dart';

void main() {
  testWidgets('Splash screen opens the welcome page', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Villa Stay'), findsOneWidget);

    // Wait for the two second splash timer.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Get Started'), findsOneWidget);
  });
}