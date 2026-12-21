import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:demo_kt/main.dart';

void main() {
  testWidgets('shows package results and updates on input', (tester) async {
    await tester.pumpWidget(const DemoApp());

    expect(find.text('Hello Flutter World'), findsOneWidget);
    expect(find.text('hello_flutter_world'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('input')), 'dev@example.com');
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('isValidEmail'),
      100,
      scrollable: find.byType(Scrollable).first,
    );

    final emailCard = find.ancestor(
      of: find.text('isValidEmail'),
      matching: find.byType(ListTile),
    );
    expect(
      find.descendant(of: emailCard, matching: find.text('true')),
      findsOneWidget,
    );
  });
}
