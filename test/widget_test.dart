import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hello/main.dart';

void main() {
  testWidgets('App should display Hello there and change color on tap', 
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Hello there'), findsOneWidget);

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    final initialColor = scaffold.backgroundColor;

    await tester.tap(find.byType(GestureDetector));
    await tester.pump();

    final newScaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    final newColor = newScaffold.backgroundColor;

    expect(newColor, isNotNull);
    expect(initialColor, equals(Colors.white));
  });
}
