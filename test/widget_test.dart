// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:mentaclick/main.dart';

void main() {
  testWidgets('STOP IT increments and RESET clears values', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Health points saved'), findsOneWidget);
    expect(find.text('0 XP'), findsOneWidget);
    expect(find.textContaining('Stickers earned'), findsNothing);
    expect(find.text('🧘‍♀️'), findsNothing);

    await tester.tap(find.text('STOP IT'));
    await tester.pump();

    expect(find.text('100 XP'), findsOneWidget);
    expect(find.text('🧘‍♀️'), findsOneWidget);

    await tester.tap(find.text('RESET'));
    await tester.pump();

    expect(find.text('0 XP'), findsOneWidget);
    expect(find.text('🧘‍♀️'), findsNothing);
  });
}
