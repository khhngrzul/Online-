// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_hub/main.dart';
import 'package:campus_hub/models.dart';
import 'package:campus_hub/nevtreh.dart';
import 'package:campus_hub/profile.dart';
import 'package:campus_hub/register.dart';
import 'package:campus_hub/student_profile.dart';
import 'package:campus_hub/zar_chat.dart';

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

  testWidgets('Tapping a board author opens their profile', (tester) async {
    addTearDown(app.logout);
    final author = User('Тэмүүжин', 'STU24002', '', 'Мэдээллийн систем', 3);
    final post = Post(author, 'Алгоритмын шалгалтын материал хэнд байна?', null,
        null, 'Материал');
    app.posts.insert(0, post);
    addTearDown(() => app.posts.remove(post));
    app.me = User('Тест', 'STU24001', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());

    await tester.tap(find.text('Самбар').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Тэмүүжин').first);
    await tester.pumpAndSettle();

    expect(find.text('Оюутны профайл'), findsOneWidget);
    expect(
        find.text('Алгоритмын шалгалтын материал хэнд байна?'), findsOneWidget);
  });

  testWidgets('Tapping a marketplace seller opens their profile',
      (tester) async {
    final owner = User('Зарын эзэн', 'remote-Зарын эзэн', '', '', 1);
    final item = Item(
      'Тестийн ном',
      '',
      '5,000₮',
      '',
      Kind.sell,
      owner,
      null,
      ItemCategory.books,
    );
    app.items.add(item);
    addTearDown(() => app.items.remove(item));

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(body: itemCard(context, item)),
        ),
      ),
    );
    await tester.tap(find.text('👤 Зарын эзэн'));
    await tester.pumpAndSettle();

    expect(find.text('Оюутны профайл'), findsOneWidget);
    expect(find.text('Зарын эзэн'), findsOneWidget);
    expect(find.text('Тестийн ном'), findsOneWidget);
  });

  testWidgets('Registered students have a clear chat action on their profile',
      (tester) async {
    addTearDown(app.logout);
    final me = User('Миний нэр', 'STU24001', '', 'Програм хангамж', 1);
    final other = User('Өөр оюутан', 'STU24002', '', 'Мэдээллийн систем', 2);
    app.me = me;

    await tester.pumpWidget(
      MaterialApp(
        home: StudentProfilePage(user: other),
      ),
    );

    expect(find.text('Холбогдох'), findsOneWidget);
    expect(
      find.text('Тухайн оюутантай хувийн чатаар ярилцаарай.'),
      findsOneWidget,
    );
    expect(find.text('Чат бичих'), findsOneWidget);
  });

  testWidgets('Profile displays own posts and saved listings', (tester) async {
    addTearDown(app.logout);
    final me = User('Миний нэр', 'STU24001', '', 'Програм хангамж', 1);
    final seller = User('Зарын эзэн', 'STU24002', '', 'Мэдээллийн систем', 2);
    final item = Item(
      'Хадгалсан ном',
      '',
      '5,000₮',
      '',
      Kind.sell,
      seller,
      null,
      ItemCategory.books,
      null,
      101,
    )..isFavorite = true;
    app.me = me;
    app.items.add(item);
    app.favs.add(item);
    app.posts
        .add(Post(me, 'Миний хадгалсан нийтлэл', null, null, 'Асуулт', 202));

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ProfileTab())),
    );
    await tester.ensureVisible(find.text('Нийтлэл').last);
    await tester.tap(find.text('Нийтлэл').last);
    await tester.pump();

    expect(find.text('Миний хадгалсан нийтлэл'), findsOneWidget);

    await tester.ensureVisible(find.text('Хадгалсан').last);
    await tester.tap(find.text('Хадгалсан').last);
    await tester.pump();

    expect(find.text('Хадгалсан ном'), findsOneWidget);
  });
}
