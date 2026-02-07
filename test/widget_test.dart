import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/provider/provider_cart.dart';
import '../lib/main.dart';
void main() {
  testWidgets('Cart Integration Test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => CartProvider(),
        child:  MyApp(),
      ),
    );
    expect(find.text('Route Shop'), findsOneWidget);

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_circle).first);

    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}

