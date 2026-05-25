import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:dsapatterns/main.dart';
import 'package:dsapatterns/providers/progress_provider.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ProgressProvider(),
        child: const DSATrackerApp(),
      ),
    );
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
