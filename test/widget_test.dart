import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

<<<<<<< Updated upstream
import 'package:campus_hub/main.dart';
import 'package:campus_hub/models.dart';
import 'package:campus_hub/nevtreh.dart';
import 'package:campus_hub/profile.dart';
import 'package:campus_hub/register.dart';
import 'package:campus_hub/student_profile.dart';
import 'package:campus_hub/zar_chat.dart';

Future<void> _pumpHome(WidgetTester tester, [int milliseconds = 350]) async {
  final duration = Duration(milliseconds: milliseconds);
  await tester.pump(duration);
  await tester.pump(duration);
}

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
    await tester.pump();

    expect(find.byType(SchoolLoginScreen), findsNothing);
    expect(find.byType(Shell), findsOneWidget);
    expect(find.text('Сайн уу, Тест! ☀️'), findsOneWidget);
    expect(find.byKey(const ValueKey('home-quick-2')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('bottom-nav-2')));
    await tester.pumpAndSettle();
    expect(find.text('Оюутнуудын самбар'), findsOneWidget);
  });

  testWidgets('Home student search filters students and opens their chat',
      (tester) async {
    addTearDown(app.logout);
    app.me = User('Тест', 'STU24005', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);

    await tester.tap(find.byKey(const ValueKey('student-search')));
    await _pumpHome(tester);
    await tester.enterText(find.byType(TextField).last, 'Тэмүүжин');
    await tester.pump();

    expect(find.text('Тэмүүжин'), findsNWidgets(2));
    expect(find.text('Номин'), findsNothing);
    await tester.tap(find.text('Тэмүүжин').last);
    await _pumpHome(tester);
    expect(find.text('Тэмүүжин'), findsOneWidget);
    expect(find.text('Мессеж бичих...'), findsOneWidget);
  });

  testWidgets('Home hologram animates and announcements turn automatically',
      (tester) async {
    addTearDown(app.logout);
    app.me = User('Тест', 'STU24007', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);

    final hologram = find.byKey(const ValueKey('home-background-hologram'));
    expect(hologram, findsOneWidget);
    final pointerGuards = tester.widgetList<IgnorePointer>(
      find.ancestor(of: hologram, matching: find.byType(IgnorePointer)),
    );
    expect(pointerGuards.any((guard) => guard.ignoring), isTrue);
    final firstFrame = tester.widget<CustomPaint>(hologram).painter;
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      tester.widget<CustomPaint>(hologram).painter,
      isNot(same(firstFrame)),
    );

    expect(find.text('MOVIE CLUB — шинэ элсэлт'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 1));
    final pageTurn = find.byKey(
      const ValueKey('home-announcement-page-turn-1'),
    );
    expect(tester.widget<Transform>(pageTurn).transform.storage[2].abs(),
        greaterThan(0.5));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(tester.widget<Transform>(pageTurn).transform.storage[2].abs(),
        lessThan(0.01));
    expect(find.text('Эрдэм шинжилгээний хурал XII'), findsOneWidget);
  });

  testWidgets('Chat tab can search for a student and start a conversation',
      (tester) async {
    addTearDown(app.logout);
    app.me = User('Тест', 'STU24006', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);

    await tester.tap(find.byKey(const ValueKey('bottom-nav-3')));
    await _pumpHome(tester);
    expect(find.text('Анударь'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byKey(const ValueKey('chat-student-search')),
        matching: find.byType(TextField),
      ),
      'Тэмүүжин',
    );
    await tester.pump();

    expect(find.text('Тэмүүжин'), findsNWidgets(2));
    expect(find.text('Номин'), findsNothing);
    await tester.tap(find.text('Тэмүүжин').last);
    await _pumpHome(tester);
    expect(find.text('Мессеж бичих...'), findsOneWidget);
  });

  testWidgets('AI assistant does not show tuition data', (tester) async {
    addTearDown(app.logout);
    app.me = User('Тест', 'STU24008', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);

    expect(
        find.byKey(const ValueKey('mandakh-white-logo-home')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('home-help')));
    await _pumpHome(tester);

    expect(find.text('Миний төлбөрийн үлдэгдэл хэд вэ?'), findsNothing);
    await tester.enterText(
      find.byType(TextField).last,
      'Миний төлбөрийн үлдэгдэл хэд вэ?',
    );
    await tester.tap(find.byTooltip('Илгээх'));
    await _pumpHome(tester);

    expect(find.textContaining('харуулахгүй'), findsOneWidget);
    final assistantReply = find.byKey(const ValueKey('assistant-message-2'));
    expect(
      find.descendant(
        of: assistantReply,
        matching: find.textContaining('₮'),
      ),
      findsNothing,
    );
  });

  testWidgets('Home displays events and allows joining a club', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(() {
      app.joinedClubs.clear();
      app.homeJobFilter = 'Бүгд';
      app.logout();
    });
    app.me = User('Тест', 'STU24002', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);

    expect(find.text('Хичээлийн материал'), findsNothing);
    expect(find.text('Асуултаа асууж, чиглүүлэг аваарай'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('home-help')));
    await _pumpHome(tester);
    expect(find.text('AI туслах'), findsOneWidget);
    await tester.ensureVisible(find.text('Клубт яаж нэгдэх вэ?'));
    await tester.tap(find.text('Клубт яаж нэгдэх вэ?'));
    await _pumpHome(tester);
    expect(
      find.textContaining('Клубын карт дээрх “Клубт нэгдэх”'),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Хаах'));
    await _pumpHome(tester);

    expect(find.text('ӨДРИЙН ЗӨВЛӨМЖ'), findsOneWidget);
    expect(find.text('25 минутын төвлөрөл'), findsOneWidget);
    expect(find.text('Дараагийнх →'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('campus-tip-dot-1')));
    await _pumpHome(tester);
    expect(find.text('Өөрийгөө шалгаж давт'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Ажил, дадлагын зар 💼'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(
      find.byKey(const ValueKey('home-job-filter-Цагийн ажил')),
    );
    await _pumpHome(tester);
    expect(find.text('Хагас цагийн сургалтын туслах'), findsOneWidget);
    expect(find.text('Вэб хөгжүүлэгчийн дадлага'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('home-job-filter-Бүгд')));
    await _pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('Эвент, тэмцээн'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Campus Code Sprint'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Code Club'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    final clubCard = find.text('Code Club').first;
    await tester.ensureVisible(clubCard);
    await _pumpHome(tester);
    final backdropsBefore = find.byType(BackdropFilter).evaluate().length;
    await tester.tap(clubCard);
    await _pumpHome(tester);

    expect(find.text('Клубын дэлгэрэнгүй'), findsOneWidget);
    expect(
      find.byType(BackdropFilter),
      findsNWidgets(backdropsBefore + 1),
    );
    await tester.tap(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.widgetWithText(FilledButton, 'Клубт нэгдэх'),
      ),
    );
    await _pumpHome(tester);

    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.widgetWithText(FilledButton, 'Нэгдсэн'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.close));
    await _pumpHome(tester);
    expect(find.byType(BackdropFilter), findsNWidgets(backdropsBefore));
    expect(find.text('Нэгдсэн'), findsAtLeastNWidgets(1));
  });

  testWidgets('Home job favorites appear in profile and theme can be toggled',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(() {
      app.saved.clear();
      app.darkMode.value = false;
      app.logout();
    });
    app.saved.clear();
    app.darkMode.value = false;
    app.me = User('Тест', 'STU24003', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);
    expect(
        find.byKey(const ValueKey('home-study-object-layer')), findsOneWidget);

    await tester.tap(find.text('Профайл').last);
    await tester.pumpAndSettle();
    final themeToggle = find.byKey(const ValueKey('theme-toggle'));
    expect(Theme.of(tester.element(themeToggle)).brightness, Brightness.light);
    await tester.tap(themeToggle);
    await _pumpHome(tester);
    expect(Theme.of(tester.element(themeToggle)).brightness, Brightness.dark);
    expect(appSurfaceColor, const Color(0xFF291B22));

    await tester.tap(find.byKey(const ValueKey('bottom-nav-0')));
    await _pumpHome(tester);
    final darkTipCard = tester.widget<Container>(
      find.byKey(const ValueKey('campus-tip-card')),
    );
    expect(
      (darkTipCard.decoration! as BoxDecoration).gradient!.colors.first,
      const Color(0xFF321B25),
    );

    await tester.tap(find.byKey(const ValueKey('home-help')));
    await _pumpHome(tester);
    final helpSurface = tester.widget<Container>(
      find.byKey(const ValueKey('help-center-surface')),
    );
    expect(
      (helpSurface.decoration! as BoxDecoration).color,
      appRaisedSurfaceColor,
    );
    final helpTitle = tester.widget<Text>(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('AI туслах'),
      ),
    );
    expect(helpTitle.style!.color, appTextColor);
    final helpQuestion = tester.widget<Text>(
      find.text('Нэвтрэхэд асуудал гарвал яах вэ?'),
    );
    expect(helpQuestion.data, 'Нэвтрэхэд асуудал гарвал яах вэ?');
    expect(
      Theme.of(
        tester.element(find.text('Нэвтрэхэд асуудал гарвал яах вэ?')),
      ).brightness,
      Brightness.dark,
    );
    await tester.tap(find.byTooltip('Хаах'));
    await _pumpHome(tester);

    final heroLayer = find.byKey(const ValueKey('home-study-object-layer'));
    final studyObjectPaint = find
        .descendant(
          of: heroLayer,
          matching: find.byType(CustomPaint),
        )
        .first;
    final positionBeforeDrag = tester.widget<CustomPaint>(studyObjectPaint).key;
    final dragListener =
        find.byKey(const ValueKey('home-study-object-drag-listener'));
    final listenerTopLeft = tester.getTopLeft(dragListener);
    final listenerSize = tester.getSize(dragListener);
    final dragStart = listenerTopLeft +
        Offset(
          0.96 * (listenerSize.width - 84) + 42,
          0.88 * (listenerSize.height - 56) + 28,
        );
    await tester.dragFrom(dragStart, const Offset(-35, 0));
    await _pumpHome(tester);
    expect(tester.widget<CustomPaint>(studyObjectPaint).key,
        isNot(positionBeforeDrag));

    await tester.tap(find.text('Профайл').last);
    await tester.pumpAndSettle();
    await tester.tap(themeToggle);
    await _pumpHome(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-nav-0')));
    await _pumpHome(tester);
    await tester.tap(find.byKey(const ValueKey('home-profile-avatar')));
    await tester.pumpAndSettle();
    expect(find.text('Тест').first, findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('bottom-nav-0')));
    await _pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('Ажил, дадлагын зар 💼'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    final favoriteButton = find.byKey(const ValueKey('job-favorite-0'));
    await tester.tap(favoriteButton);
    expect(app.saved, contains(0));
    await tester.pump(const Duration(milliseconds: 100));
    final heartScale = tester.widget<AnimatedScale>(
      find.descendant(
        of: favoriteButton,
        matching: find.byKey(const ValueKey('job-favorite-scale')),
      ),
    );
    expect(heartScale.scale, greaterThan(1.5));
    await _pumpHome(tester, 700);
    expect(
        find.byKey(const ValueKey('home-3d-depth-background')), findsOneWidget);

    await tester.tap(find.text('Профайл').last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Хадгалсан зарууд'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Хадгалсан зарууд'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text(jobs[0].title),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(jobs[0].title), findsOneWidget);
  });

  testWidgets('Home job cards open a styled detail sheet', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(app.logout);
    app.me = User('Тест', 'STU24004', '', 'Програм хангамж', 1);
    await tester.pumpWidget(const CampusApp());
    await _pumpHome(tester);

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('home-job-card-0')),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    final jobImage = find.byKey(const ValueKey('home-job-image-0'));
    expect(tester.getSize(jobImage).height, greaterThan(180));
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('home-job-card-0')),
        matching: find.byType(ImageFiltered),
      ),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('home-job-card-0')));
    await _pumpHome(tester);

    final detailsSheet = find.byType(BottomSheet);
    expect(
      find.descendant(
        of: detailsSheet,
        matching: find.text(jobs[0].title),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(of: detailsSheet, matching: find.text(jobs[0].pay)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: detailsSheet, matching: find.text('Дадлага')),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Хаах'));
    await _pumpHome(tester);
    expect(find.byType(BottomSheet), findsNothing);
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
=======
import 'package:onlinezah/login.dart';
import 'package:onlinezah/main.dart';
import 'package:onlinezah/password_requirements.dart';
import 'package:onlinezah/password_validation.dart';
import 'package:onlinezah/register.dart';

void main() {
  group('New password validation', () {
    test('accepts a password without a special character', () {
      expect(validateNewPassword('Abcdefg1'), isNull);
    });

    test('requires mixed case, a digit, and 8 to 20 characters', () {
      expect(
        validateNewPassword('abcdefg1'),
        'Том, жижиг англи үсэг болон тоо агуулсан байх ёстой',
      );
      expect(
        validateNewPassword('Abcdefgh'),
        'Том, жижиг англи үсэг болон тоо агуулсан байх ёстой',
      );
      expect(validateNewPassword('Abc1'), 'Нууц үг 8-20 тэмдэгт байх ёстой');
      expect(
        validateNewPassword('Abcdefghijklmnopqrst1'),
        'Нууц үг 8-20 тэмдэгт байх ёстой',
      );
      expect(validateNewPassword('Abcdefghijklmnopqrs1'), isNull);
    });
  });

  testWidgets('Password requirement indicators update while typing', (
    WidgetTester tester,
  ) async {
    final passwordController = TextEditingController();
    final confirmationController = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                TextField(controller: passwordController),
                PasswordRequirements(
                  controller: passwordController,
                  activeColor: Colors.red,
                  textColor: Colors.black,
                  mutedColor: Colors.grey,
                ),
                TextField(controller: confirmationController),
                PasswordMatchHint(
                  passwordController: passwordController,
                  confirmationController: confirmationController,
                  activeColor: Colors.red,
                  textColor: Colors.black,
                  mutedColor: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.check_box_rounded), findsNothing);
    await tester.enterText(find.byType(TextField).at(0), 'Abcdefg1');
    await tester.enterText(find.byType(TextField).at(1), 'Abcdefg1');
    await tester.pump();
    expect(find.byIcon(Icons.check_box_rounded), findsNWidgets(3));

    passwordController.dispose();
    confirmationController.dispose();
  });

  testWidgets('Snail idle animation keeps moving', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AnimatedSnailMascot())),
    );

    final snail = find.byType(AnimatedSnailMascot);
    final firstOffset = tester
        .widget<Transform>(
          find.descendant(of: snail, matching: find.byType(Transform)).first,
        )
        .transform
        .getTranslation()
        .y;

    await tester.pump(const Duration(milliseconds: 450));

    final nextOffset = tester
        .widget<Transform>(
          find.descendant(of: snail, matching: find.byType(Transform)).first,
        )
        .transform
        .getTranslation()
        .y;

    expect(nextOffset, isNot(firstOffset));
  });

  testWidgets('Login shows the snail form and opens registration', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Нэвтрэх'), findsOneWidget);
    expect(find.text('Оюутны код'), findsOneWidget);
    expect(find.text('Нууц үг'), findsOneWidget);
    expect(
      tester
          .widget<Container>(find.byKey(const ValueKey('login-card')))
          .decoration,
      isA<BoxDecoration>().having(
        (decoration) => decoration.color,
        'background color',
        Colors.white,
      ),
    );

    final snail = find.byKey(const ValueKey('snail-mascot'));
    final loginTab = find.text('Нэвтрэх');
    expect(
      tester.getTopLeft(snail).dy,
      lessThan(tester.getTopLeft(loginTab).dy),
    );

    await tester.tap(find.text('Бүртгүүлэх'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SchoolRegisterScreen), findsOneWidget);
    expect(find.byType(AnimatedSnailMascot), findsOneWidget);

    final mascotState = tester.state<AnimatedSnailMascotState>(
      find.byType(AnimatedSnailMascot),
    );
    final mascot = find.byType(AnimatedSnailMascot);
    final registerButton = find.text('БҮРТГҮҮЛЭХ');
    final mascotTopBeforeScroll = tester.getTopLeft(mascot).dy;
    expect(mascotState.isReacting, isFalse);

    await tester.ensureVisible(registerButton);
    await tester.pump(const Duration(milliseconds: 50));
    expect(tester.getTopLeft(mascot).dy, closeTo(mascotTopBeforeScroll, 4));

    await tester.tap(registerButton);
    await tester.pump();

    expect(mascotState.isReacting, isTrue);
  });

  testWidgets('Registration phone number accepts at most eight digits', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SchoolRegisterScreen()));

    final phoneField = find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.keyboardType == TextInputType.phone,
    );

    await tester.enterText(phoneField, '12ab34567890');
    await tester.pump();

    expect(tester.widget<TextField>(phoneField).controller!.text, '12345678');
>>>>>>> Stashed changes
  });
}
