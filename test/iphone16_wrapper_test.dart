import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iphone16_wrapper/iphone16_wrapper.dart';

void main() {
  testWidgets('IPhone16Wrapper renders child', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: IPhone16Wrapper(
          child: Scaffold(body: Text('Hello')),
        ),
      ),
    );

    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('Remove frame'), findsOneWidget);
  });

  testWidgets('Remove frame button hides wrapper', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: IPhone16Wrapper(
          child: Scaffold(body: Text('Hello')),
        ),
      ),
    );

    await tester.tap(find.text('Remove frame'));
    await tester.pump();

    // After removing, the wrapper is gone — child renders directly.
    expect(find.text('Remove frame'), findsNothing);
    expect(find.text('Hello'), findsOneWidget);
  });
}
