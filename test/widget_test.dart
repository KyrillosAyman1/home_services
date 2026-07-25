import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_services_app/main.dart';

void main() {
  testWidgets('renders Arabic home services flow', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeServicesApp());

    expect(find.text('أي خدمة'), findsOneWidget);
    expect(find.text('خدمات منزلك\nفي نقرة واحدة'), findsOneWidget);
    expect(find.text('احجز خدمة'), findsOneWidget);

    await tester.tap(find.text('احجز خدمة'));
    await tester.pumpAndSettle();

    expect(find.text('خدمات التنظيف'), findsOneWidget);
    expect(find.text('تنظيف المنازل'), findsWidgets);

    await tester.tap(find.text('تنظيف المنازل').last);
    await tester.pumpAndSettle();

    expect(find.text('وصف الخدمة'), findsOneWidget);
    expect(find.text('احجز الآن'), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);

    await tester.tap(find.text('احجز الآن'));
    await tester.pumpAndSettle();

    expect(find.text('تأكيد الحجز'), findsWidgets);
    expect(find.text('Date Picker'), findsNothing);
    expect(find.text('اختار التاريخ'), findsOneWidget);
    expect(find.text('اختار الوقت'), findsOneWidget);

    await tester.drag(find.byType(ListView).last, const Offset(0, -650));
    await tester.pumpAndSettle();

    expect(find.text('Address / Location'), findsOneWidget);
    expect(find.text('Additional Notes'), findsOneWidget);
    expect(find.text('Total Price'), findsOneWidget);
    expect(find.text('تأكيد الحجز'), findsWidgets);
  });
}
