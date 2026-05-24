// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:numgrid/main.dart';

void main() {
  testWidgets('NumGrid UI Smoke Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NumGridApp());

    // Verify that the title text is shown.
    expect(find.text('Number Pattern Visualizer'), findsOneWidget);
    // Verify that numbers from the grid are present.
    expect(find.text('1'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
  });
}
