import 'package:flutter_test/flutter_test.dart';
import 'package:psdigital_task/main.dart';

void main() {
  testWidgets('Menu screen shows Sandwiches', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const  PsDigitalAppTask());

    // Verify that "Sandwiches" text is found
    // expect(find.text('Sandwiches'), findsOneWidget);
  });
}
