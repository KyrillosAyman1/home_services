import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_services_app/src/app.dart';

void main() {
  testWidgets('renders the home services screen', (tester) async {
    await tester.pumpWidget(const HomeServicesApp());

    expect(find.text('HomeCare'), findsOneWidget);
    expect(find.text('Book a Service'), findsOneWidget);
    expect(find.text('Popular services'), findsOneWidget);
    expect(find.text('Customer feedback'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
