import 'package:flutter_test/flutter_test.dart';

import 'package:quiz/quiz.dart';

void main() {
  testWidgets('Quiz App Smoke Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Quiz());

    // Verify that our app starts on the Start Screen.
    expect(find.text('Sarkari Exam Preparation'), findsOneWidget);
  });
}
