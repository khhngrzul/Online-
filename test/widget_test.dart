// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:campus_hub/main.dart';
import 'package:campus_hub/models.dart';
import 'package:campus_hub/nevtreh.dart';
import 'package:campus_hub/register.dart';

void main() {
  testWidgets('Login screen requires backend credentials',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CampusApp());

    expect(find.byType(SchoolLoginScreen), findsOneWidget);
    expect(find.text('Оюутны код'), findsOneWidget);
    expect(find.text('Демо эрхээр нэвтрэх'), findsNothing);
  });

  testWidgets('Registration screen can be opened from login', (tester) async {
    await tester.pumpWidget(const CampusApp());
    await tester.tap(find.text('Бүртгүүлэх').first);
    await tester.pumpAndSettle();

    expect(find.byType(SchoolRegisterScreen), findsOneWidget);
    expect(find.text('Утасны дугаар'), findsOneWidget);
    expect(find.text('БҮРТГҮҮЛЭХ'), findsOneWidget);
  });

  testWidgets('Successful login after registration opens the home shell',
      (tester) async {
    addTearDown(app.logout);
    await tester.pumpWidget(const CampusApp());

    await tester.tap(find.text('Бүртгүүлэх').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Нэвтрэх').first);
    await tester.pumpAndSettle();

    expect(find.byType(SchoolLoginScreen), findsOneWidget);

    app.me = User('Тест', 'STU24001', '', 'Програм хангамж', 1);
    app.change();
    await tester.pumpAndSettle();

    expect(find.byType(SchoolLoginScreen), findsNothing);
    expect(find.byType(Shell), findsOneWidget);
    expect(find.text('Сайн уу, Тест! ☀️'), findsOneWidget);
  });
}
