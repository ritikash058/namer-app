import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_app/main.dart';

void main() {
  testWidgets('Namer app generates and favorites ideas', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2)); 
    await tester.pumpAndSettle();

    expect(find.text('Like'), findsOneWidget);
    expect(find.text('Generate'), findsOneWidget);

    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNWidgets(2));

    await tester.tap(find.text('Favorites'));
    await tester.pump();
    expect(find.text('You have 1 favorites:'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();
    expect(find.text('No favorites yet.'), findsOneWidget);
  });
}
