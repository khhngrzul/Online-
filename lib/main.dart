import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'models.dart';
import 'nevtreh.dart';
import 'nuur.dart';
import 'zar_chat.dart';
import 'profile.dart';

void main() => runApp(const CampusApp());

class CampusApp extends StatelessWidget {
  const CampusApp({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
        valueListenable: app.darkMode,
        builder: (_, isDarkMode, __) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Campus Hub',
          themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: kPri,
              brightness: Brightness.light,
            ).copyWith(
              primary: kPri,
              secondary: kAcc,
              surface: const Color(0xFFFFFCFD),
              onSurface: kInk,
            ),
            scaffoldBackgroundColor: const Color(0xFFFFF8F9),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFFFF8F9),
              foregroundColor: kInk,
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFB96882),
              brightness: Brightness.dark,
            ).copyWith(
              primary: const Color(0xFFE0A0B2),
              secondary: const Color(0xFFC67B91),
              surface: const Color(0xFF291B22),
              onSurface: const Color(0xFFF8EAF0),
            ),
            scaffoldBackgroundColor: const Color(0xFF1B1116),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1B1116),
              foregroundColor: Color(0xFFF8EAF0),
            ),
          ),
          home: ListenableBuilder(
            listenable: app,
            builder: (_, __) =>
                app.me == null ? const SchoolLoginScreen() : const Shell(),
          ),
        ),
      );
}

// ===== ДООД ЦЭС (SHELL) =====
class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int idx = 0;
  final _profileDestinationKey = GlobalKey();

  static const items = <(IconData, IconData, String)>[
    (Icons.home_outlined, Icons.home, 'Нүүр'),
    (Icons.storefront_outlined, Icons.storefront, 'Зар'),
    (Icons.forum_outlined, Icons.forum, 'Самбар'),
    (Icons.chat_bubble_outline, Icons.chat_bubble, 'Чат'),
    (Icons.person_outline, Icons.person, 'Профайл'),
  ];

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeTab(
        onOpenTab: (index) => setState(() => idx = index),
        profileDestinationKey: _profileDestinationKey,
      ),
      const MarketTab(),
      const BoardTab(),
      const ChatsTab(),
      const ProfileTab(),
    ];
    return Scaffold(
      body: tabs[idx],
      floatingActionButton: switch (idx) {
        0 => AssistantFab(
            key: const ValueKey('home-help'),
            onPressed: () => showHelpCenter(context),
          ),
        1 => FloatingActionButton.extended(
            backgroundColor: kAcc,
            foregroundColor: Colors.white,
            onPressed: () => addItemSheet(context),
            icon: const Icon(Icons.add),
            label: const Text('Зар нэмэх')),
        2 => FloatingActionButton.extended(
            backgroundColor: kAcc,
            foregroundColor: Colors.white,
            onPressed: () => addPostSheet(context),
            icon: const Icon(Icons.edit),
            label: const Text('Нийтлэх'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            )),
        _ => null,
      },
      bottomNavigationBar: _GlassBottomNavBar(
        currentIndex: idx,
        items: items,
        onTap: (index) => setState(() => idx = index),
        profileDestinationKey: _profileDestinationKey,
      ),
    );
  }
}

class _GlassBottomNavBar extends StatelessWidget {
  const _GlassBottomNavBar({
    required this.currentIndex,
    required this.items,
    required this.onTap,
    required this.profileDestinationKey,
  });

  final int currentIndex;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onTap;
  final GlobalKey profileDestinationKey;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 58,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    (isDark ? const Color(0xFF402A34) : Colors.white)
                        .withValues(alpha: 0.88),
                    (isDark ? const Color(0xFF291B22) : Colors.white)
                        .withValues(alpha: 0.76),
                  ],
                ),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: (isDark ? const Color(0xFF9A6578) : kPri)
                      .withValues(alpha: 0.24),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: kInk.withValues(alpha: 0.14),
                    blurRadius: 22,
                    offset: const Offset(0, 7),
                  ),
                  BoxShadow(
                    color: (isDark ? const Color(0xFFB96882) : Colors.white)
                        .withValues(alpha: isDark ? 0.10 : 0.6),
                    blurRadius: 8,
                    offset: const Offset(-2, -2),
                  ),
                ],
              ),
              child: LayoutBuilder(
                builder: (context, constraints) => GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onHorizontalDragUpdate: (details) {
                    final index = (details.localPosition.dx *
                            items.length /
                            constraints.maxWidth)
                        .floor()
                        .clamp(0, items.length - 1);
                    if (index != currentIndex) onTap(index);
                  },
                  child: Row(
                    children: [
                      for (var index = 0; index < items.length; index++)
                        Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: index == currentIndex
                                  ? (isDark
                                      ? const Color(0xFF8D435D)
                                      : const Color(0xFFD393A2))
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: index == currentIndex
                                  ? [
                                      BoxShadow(
                                        color: kPri.withValues(alpha: 0.2),
                                        blurRadius: 10,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                key: index == 4
                                    ? profileDestinationKey
                                    : ValueKey('bottom-nav-$index'),
                                borderRadius: BorderRadius.circular(24),
                                onTap: () => onTap(index),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      index == currentIndex
                                          ? items[index].$2
                                          : items[index].$1,
                                      size: 18,
                                      color: index == currentIndex
                                          ? Colors.white
                                          : (isDark
                                              ? const Color(0xFFE0A0B2)
                                                  .withValues(alpha: 0.9)
                                              : kPri.withValues(alpha: 0.82)),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      items[index].$3,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: index == currentIndex
                                            ? Colors.white
                                            : (isDark
                                                ? const Color(0xFFE0A0B2)
                                                    .withValues(alpha: 0.9)
                                                : kPri.withValues(alpha: 0.82)),
                                        fontSize: 9,
                                        fontWeight: index == currentIndex
                                            ? FontWeight.w800
                                            : FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
