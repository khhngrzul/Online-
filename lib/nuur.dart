import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'models.dart';
import 'student_profile.dart';
import 'student_search.dart';

// ===== НҮҮР =====
class HomeTab extends StatelessWidget {
  final VoidCallback onOpenNotifications;

  const HomeTab({super.key, required this.onOpenNotifications});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: app,
        builder: (c, _) {
          final u = app.me!;
          final tip = campusTips[app.campusTipIdx % campusTips.length];
          final n = DateTime.now();
          const events = <(String, String, String, String)>[
            (
              '🏆',
              'Campus Code Sprint',
              'Багаараа код бичиж, бодлогоо хурдтай шийдээрэй.',
              'Огноо: удахгүй'
            ),
            (
              '🎨',
              'IT санааны уралдаан',
              'Оюутны бүтээл, төслөө танилцуулах нээлттэй өдөр.',
              'Огноо: удахгүй'
            ),
          ];
          const clubs = <(String, String, String, String)>[
            ('code', '👩‍💻', 'Code Club', 'Код, алгоритм, багийн төсөл'),
            ('movie', '🎬', 'Movie Club', 'Кино үзвэр, хэлэлцүүлэг'),
            ('volunteer', '💚', 'Сайн дурын клуб', 'Сайн үйлсийн аян, эвент'),
          ];
          final department = u.faculty.toLowerCase();
          final isItStudent = const [
            'програм хангамж',
            'мэдээллийн систем',
            'компьютер',
            'кибер аюулгүй',
            'хиймэл оюун',
          ].any(department.contains);
          final visibleJobs = jobs
              .where((job) =>
                  app.homeJobFilter == 'Бүгд' ||
                  job.category == app.homeJobFilter)
              .toList();

          return _HomeGleam(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Container(
                  decoration: gradient,
                  padding: EdgeInsets.fromLTRB(
                    20,
                    MediaQuery.of(c).padding.top + 18,
                    20,
                    52,
                  ),
                  child: _HomeHeroDecoration(
                    isDark: app.isDarkMode,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: ClipOval(
                                child: Image.network(
                                  'https://cdn.greensoft.mn/uploads/site/883/photos/block/38857_20201027152420_ab74ab6c05f0982361cae703d98810e9.png',
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.school,
                                    size: 22,
                                    color: kPri,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Campus Hub',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    'Мандах МТ Их Сургууль',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              key: const ValueKey('student-search'),
                              tooltip: 'Оюутан хайх',
                              onPressed: () => _showStudentSearch(c),
                              style: IconButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.14),
                                minimumSize: const Size(46, 46),
                                padding: EdgeInsets.zero,
                              ),
                              icon: const Icon(Icons.person_search_rounded),
                            ),
                            const SizedBox(width: 8),
                            Semantics(
                              button: true,
                              label: 'Профайл нээх',
                              child: GestureDetector(
                                key: const ValueKey('home-profile-avatar'),
                                onTap: () => onOpenTab(4),
                                child: _AnimatedHomeAvatar(
                                  initial: u.name.isEmpty
                                      ? '?'
                                      : u.name[0].toUpperCase(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Сайн уу, ${u.name}! ☀️',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Өнөөдрийн хэрэгтэй мэдээлэл энд байна.',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _homeHeaderTag(Icons.school_outlined, u.faculty),
                            _homeHeaderTag(
                              Icons.calendar_today_outlined,
                              '${u.year}-р курс · ${n.month}/${n.day}',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -40),
                  child: Container(
                    key: const ValueKey('campus-tip-card'),
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: app.isDarkMode
                            ? const [
                                Color(0xFF321B25),
                                Color(0xFF783249),
                              ]
                            : const [kInk, kPri],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: kPri.withValues(alpha: 0.22),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: GestureDetector(
                      onHorizontalDragEnd: (details) {
                        final velocity = details.primaryVelocity ?? 0;
                        if (velocity.abs() < 100) return;
                        final step = velocity < 0 ? 1 : -1;
                        app.campusTipIdx =
                            (app.campusTipIdx + step + campusTips.length) %
                                campusTips.length;
                        app.change();
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.18),
                              ),
                            ),
                            child: Text(
                              tip.$1,
                              style: const TextStyle(fontSize: 27),
                            ),
                          ),
                          const SizedBox(width: 13),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'ӨДРИЙН ЗӨВЛӨМЖ',
                                        style: TextStyle(
                                          color: Color(0xFFE0A0B2),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.9,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${app.campusTipIdx + 1} / ${campusTips.length}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 260),
                                  transitionBuilder: (child, animation) =>
                                      FadeTransition(
                                    opacity: animation,
                                    child: SlideTransition(
                                      position: Tween<Offset>(
                                        begin: const Offset(0, 0.12),
                                        end: Offset.zero,
                                      ).animate(animation),
                                      child: child,
                                    ),
                                  ),
                                  child: Column(
                                    key: ValueKey(app.campusTipIdx),
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        tip.$2,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        tip.$3,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 9),
                                Row(
                                  children: [
                                    for (var index = 0;
                                        index < campusTips.length;
                                        index++)
                                      InkWell(
                                        key: ValueKey('campus-tip-dot-$index'),
                                        borderRadius: BorderRadius.circular(8),
                                        onTap: () {
                                          app.campusTipIdx = index;
                                          app.change();
                                        },
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(right: 6),
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                                milliseconds: 220),
                                            width: index == app.campusTipIdx
                                                ? 18
                                                : 6,
                                            height: 6,
                                            decoration: BoxDecoration(
                                              color: index == app.campusTipIdx
                                                  ? const Color(0xFFE0A0B2)
                                                  : Colors.white38,
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                          ),
                                        ),
                                      ),
                                    const Spacer(),
                                    const Icon(
                                      Icons.swipe_rounded,
                                      color: Colors.white54,
                                      size: 15,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Оюутан хайх',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => Navigator.push(
                        c,
                        MaterialPageRoute(
                          builder: (_) => const StudentSearchPage(),
                        ),
                      ),
                      icon: const Icon(Icons.search),
                    ),
                    IconButton(
                      tooltip: 'Мэдэгдэл',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: onOpenNotifications,
                      icon: Badge(
                        isLabelVisible: app.unreadNotificationCount > 0,
                        label: Text('${app.unreadNotificationCount}'),
                        child: const Icon(Icons.notifications_none),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            '12°',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ],
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: Row(
                          children: [
                            Expanded(
                              child: title('Сургалтын албаны мэдээ'),
                            ),
                            Text(
                              'ЖИШЭЭ',
                              style: TextStyle(
                                color: appAccentColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      for (var index = 0;
                          index < _homeAnnouncements.length;
                          index++)
                        Transform.translate(
                          offset: const Offset(0, -24),
                          child: Builder(
                            builder: (context) {
                              final announcement = _homeAnnouncements[index];
                              final accent = app.isDarkMode
                                  ? const Color(0xFFE0A0B2)
                                  : kPri;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: cardBox(),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(22),
                                    onTap: () => _showHomeInfo(
                                      c,
                                      announcement.$2,
                                      '${announcement.$3}\n\n'
                                      'Сургалтын албаны жишээ мэдээлэл.',
                                    ),
                                    child: Ink(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: appSurfaceColor,
                                        borderRadius: BorderRadius.circular(22),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 5,
                                            height: 58,
                                            decoration: BoxDecoration(
                                              color: accent,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          CircleAvatar(
                                            radius: 23,
                                            backgroundColor:
                                                accent.withValues(alpha: 0.1),
                                            child: Text(
                                              announcement.$1,
                                              style:
                                                  const TextStyle(fontSize: 20),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'СУРГАЛТЫН АЛБА',
                                                  style: TextStyle(
                                                    color: accent,
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.w800,
                                                    letterSpacing: 0.8,
                                                  ),
                                                ),
                                                const SizedBox(height: 3),
                                                Text(
                                                  announcement.$2,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: appTextColor,
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                                Text(
                                                  announcement.$3,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: appMutedTextColor,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Icon(Icons.chevron_right,
                                              color: accent),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: Row(
                          children: [
                            Expanded(child: title('Эвент, тэмцээн')),
                            Text(
                              'ЖИШЭЭ',
                              style: TextStyle(
                                color: appAccentColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: SizedBox(
                          height: 210,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: events.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final event = events[index];
                              final colors = app.isDarkMode
                                  ? const [
                                      Color(0xFF422331),
                                      Color(0xFF824058),
                                    ]
                                  : const [kInk, kPri];
                              return SizedBox(
                                width: 280,
                                child: Material(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(22),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(22),
                                    onTap: () => _showHomeInfo(
                                      c,
                                      event.$2,
                                      '${event.$3}\n\n${event.$4}',
                                    ),
                                    child: Ink(
                                      padding: const EdgeInsets.all(18),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: colors,
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(22),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                event.$1,
                                                style: const TextStyle(
                                                    fontSize: 34),
                                              ),
                                              const Spacer(),
                                              const Icon(
                                                Icons.arrow_outward_rounded,
                                                color: Colors.white70,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                event.$2,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                event.$3,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                    color: Colors.white70),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            event.$4,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: Row(
                          children: [
                            Expanded(child: title('Клубт нэгдэх')),
                            Text(
                              'ЖИШЭЭ',
                              style: TextStyle(
                                color: appAccentColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: _ClubCarousel(clubs: clubs),
                      ),
                      if (isItStudent)
                        Transform.translate(
                          offset: const Offset(0, -24),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(22),
                            onTap: () => _showHomeInfo(
                              c,
                              'Хичээлийн материал',
                              'Мэдээллийн технологийн хичээлийн материал энд харагдана. '
                                  'Одоогоор багшийн байршуулсан материал байхгүй байна.',
                            ),
                            child: Ink(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: app.isDarkMode
                                      ? const [
                                          Color(0xFF35222B),
                                          Color(0xFF4A2936),
                                        ]
                                      : const [
                                          Color(0xFFF9E8ED),
                                          Color(0xFFF3DCE4),
                                        ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: kPri.withValues(alpha: 0.12),
                                ),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: appSurfaceColor,
                                    child: Icon(
                                      Icons.menu_book_rounded,
                                      color: app.isDarkMode
                                          ? const Color(0xFFE0A0B2)
                                          : kPri,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Хичээлийн материал',
                                          style: TextStyle(
                                            color: appTextColor,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        Text(
                                          'МТ-ийн оюутны материалын сан',
                                          style: TextStyle(
                                            color: appMutedTextColor,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: appSurfaceColor.withValues(
                                          alpha: 0.9),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 18,
                                      color: app.isDarkMode
                                          ? const Color(0xFFE0A0B2)
                                          : kPri,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () => showHelpCenter(c),
                          child: Ink(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: app.isDarkMode
                                    ? const [
                                        Color(0xFF35222B),
                                        Color(0xFF4A2936),
                                      ]
                                    : const [
                                        Color(0xFFF9E8ED),
                                        Color(0xFFF3DCE4),
                                      ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: kPri.withValues(alpha: 0.12),
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: appSurfaceColor,
                                  child: Icon(
                                    Icons.smart_toy_rounded,
                                    color: app.isDarkMode
                                        ? const Color(0xFFE0A0B2)
                                        : kPri,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'AI туслах',
                                        style: TextStyle(
                                          color: appTextColor,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      Text(
                                        'Асуултаа асууж, чиглүүлэг аваарай',
                                        style: TextStyle(
                                          color: appMutedTextColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color:
                                        appSurfaceColor.withValues(alpha: 0.9),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 18,
                                    color: app.isDarkMode
                                        ? const Color(0xFFE0A0B2)
                                        : kPri,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: title('Санал, гомдлын хайрцаг 💌'),
                            ),
                            FilledButton.tonalIcon(
                              style: FilledButton.styleFrom(
                                foregroundColor: kPri,
                                backgroundColor: kSoft,
                                visualDensity: VisualDensity.compact,
                              ),
                              onPressed: () async {
                                final suggestion = await textDialog(
                                  c,
                                  'Санал, гомдол (нэрээ нууцлана)',
                                  'Саналаа бичнэ үү',
                                );
                                if (suggestion != null &&
                                    suggestion.trim().isNotEmpty) {
                                  app.sug.insert(
                                    0,
                                    Suggestion(suggestion.trim(), 0),
                                  );
                                  app.change();
                                }
                              },
                              icon: const Icon(Icons.add, size: 18),
                              label: const Text('Санал бичих'),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 140,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: app.sug.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final suggestion = app.sug[index];
                            final voteCount =
                                suggestion.votes + (suggestion.liked ? 1 : 0);
                            final cardWidth = (MediaQuery.sizeOf(c).width - 48)
                                .clamp(280.0, 360.0)
                                .toDouble();
                            return Container(
                              width: cardWidth,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    appSurfaceColor,
                                    appRaisedSurfaceColor,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: kSoft),
                                boxShadow: [
                                  BoxShadow(
                                    color: kPri.withValues(alpha: 0.07),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.lightbulb_outline_rounded,
                                        color: kPri,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'Оюутны санал',
                                          style: TextStyle(
                                            color: kPri,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '${index + 1}/${app.sug.length}',
                                        style: TextStyle(
                                          color: appMutedTextColor,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Expanded(
                                    child: Text(
                                      suggestion.text,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: appTextColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ActionChip(
                                      visualDensity: VisualDensity.compact,
                                      avatar: AnimatedSwitcher(
                                        duration:
                                            const Duration(milliseconds: 220),
                                        transitionBuilder: (child, animation) =>
                                            ScaleTransition(
                                          scale: animation,
                                          child: child,
                                        ),
                                        child: Icon(
                                          suggestion.liked
                                              ? Icons.thumb_up
                                              : Icons.thumb_up_outlined,
                                          key: ValueKey(suggestion.liked),
                                          size: 16,
                                          color: suggestion.liked
                                              ? Colors.white
                                              : kPri,
                                        ),
                                      ),
                                      label: AnimatedSwitcher(
                                        duration:
                                            const Duration(milliseconds: 220),
                                        child: Text(
                                          '$voteCount',
                                          key: ValueKey(voteCount),
                                          style: TextStyle(
                                            color: suggestion.liked
                                                ? Colors.white
                                                : kPri,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      backgroundColor:
                                          suggestion.liked ? kPri : kSoft,
                                      onPressed: () {
                                        suggestion.liked = !suggestion.liked;
                                        app.change();
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
}

// ===== САМБАР =====
Future<void> _editBoardPost(BuildContext context, Post post) async {
  final controller = TextEditingController(text: post.text);
  final text = await showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Пост засах'),
      content: TextField(
        controller: controller,
        minLines: 3,
        maxLines: 8,
        maxLength: 2000,
        decoration: const InputDecoration(labelText: 'Постын текст'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Болих'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, controller.text.trim()),
          child: const Text('Хадгалах'),
        ),
      ],
    ),
  );
  controller.dispose();
  if (text == null || text.isEmpty) return;
  try {
    await app.updatePost(post, text);
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Засаж чадсангүй: $error')));
    }
  }
}

Future<void> _deleteBoardPost(BuildContext context, Post post) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Пост устгах уу?'),
      content: const Text('Устгасан постыг буцаах боломжгүй.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Болих'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Устгах'),
        ),
      ],
    ),
  );
  if (confirmed != true) return;
  try {
    await app.deletePost(post);
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Устгаж чадсангүй: $error')));
    }
  }
}

class BoardTab extends StatefulWidget {
  final int? focusPostId;

  const BoardTab({super.key, this.focusPostId});

  @override
  State<BoardTab> createState() => _BoardTabState();
}

class _BoardTabState extends State<BoardTab> {
  String query = '';
  String category = 'Бүгд';
  late int? _focusedPostId;

  List<Post> get _displayPosts {
    final visible = app.posts.where((post) {
      final matchesQuery = query.isEmpty ||
          post.text.toLowerCase().contains(query.toLowerCase()) ||
          post.author.name.toLowerCase().contains(query.toLowerCase());
      final matchesCategory = category == 'Бүгд' || post.category == category;
      return matchesQuery && matchesCategory;
    }).toList();
    if (_focusedPostId != null) {
      final focused = app.posts.where(
        (post) => post.backendId == _focusedPostId,
      );
      if (focused.isNotEmpty) {
        visible.remove(focused.first);
        visible.insert(0, focused.first);
      }
    }
    return visible;
  }

  @override
  void initState() {
    super.initState();
    _focusedPostId = widget.focusPostId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(app.loadPosts(force: _focusedPostId != null));
      }
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: app,
        builder: (c, _) => SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [kInk, kPri],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(26)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Оюутнуудын самбар',
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          width: 42,
                          height: 42,
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                              color: Colors.white, shape: BoxShape.circle),
                          child: ClipOval(
                            child: Image.network(
                              'https://cdn.greensoft.mn/uploads/site/883/photos/block/38857_20201027152420_ab74ab6c05f0982361cae703d98810e9.png',
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.school, color: kPri),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Асуулт асуух, мэдлэгээ хуваалцаарай',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    SearchBar(
                      hintText: 'Хэлэлцүүлэг хайх...',
                      hintStyle: const WidgetStatePropertyAll(
                        TextStyle(color: Colors.white70),
                      ),
                      textStyle: const WidgetStatePropertyAll(
                        TextStyle(color: Colors.white),
                      ),
                      elevation: const WidgetStatePropertyAll(0),
                      backgroundColor:
                          const WidgetStatePropertyAll(Color(0x33FFFFFF)),
                      leading: const Icon(Icons.search, color: Colors.white),
                      padding: const WidgetStatePropertyAll(
                        EdgeInsets.symmetric(horizontal: 12),
                      ),
                      onChanged: (value) => setState(() => query = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              if (app.postsError != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: kSoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Нийтлэлүүдийг ачаалж чадсангүй: ${app.postsError}',
                          style: const TextStyle(color: kInk, fontSize: 12),
                        ),
                      ),
                      TextButton(
                        onPressed: () => unawaited(
                          app.loadPosts(force: true),
                        ),
                        child: const Text('Дахин'),
                      ),
                    ],
                  ),
                ),
              SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final item in [
                      'Бүгд',
                      'Шалгалт',
                      'Материал',
                      'Асуулт',
                      'Чөлөө',
                    ])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(item),
                          selected: category == item,
                          selectedColor: appAccentColor,
                          checkmarkColor: Colors.white,
                          labelStyle: TextStyle(
                            color:
                                category == item ? Colors.white : appTextColor,
                            fontWeight: FontWeight.w700,
                          ),
                          side: BorderSide(
                              color: category == item ? kPri : appSoftColor),
                          onSelected: (_) => setState(() => category = item),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              for (final p in _displayPosts)
                Container(
                  key: p.backendId == null
                      ? null
                      : ValueKey('board-post-${p.backendId}'),
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration:
                      _focusedPostId != null && p.backendId == _focusedPostId
                          ? BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: kAcc, width: 2),
                              boxShadow: [
                                BoxShadow(
                                  color: kPri.withAlpha(30),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            )
                          : cardBox(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(24),
                            onTap: () => Navigator.push(
                              c,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentProfilePage(user: p.author),
                              ),
                            ),
                            child: avatar(
                              p.author,
                              r: 16,
                              showOnline: true,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: InkWell(
                              onTap: () => Navigator.push(
                                c,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      StudentProfilePage(user: p.author),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.author.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16),
                                  ),
                                  Text(
                                    '${p.author.year}-р курс · 2ц өмнө',
                                    style: const TextStyle(
                                        color: Colors.black54, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: appSoftColor,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              '#${p.category}',
                              style: const TextStyle(
                                  color: kPri,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11),
                            ),
                          ),
                          if (app.me != null &&
                              (p.author.code == app.me!.code ||
                                  app.me!.role == 'admin'))
                            PopupMenuButton<String>(
                              tooltip: 'Постын үйлдэл',
                              onSelected: (action) {
                                if (action == 'edit') {
                                  _editBoardPost(c, p);
                                } else if (action == 'delete') {
                                  _deleteBoardPost(c, p);
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('Засах'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Устгах'),
                                ),
                              ],
                            ),
                        ],
                      ),
                      if (p.text.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Text(
                            p.text,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      if (p.img != null || p.imageUrl != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: p.img != null
                                ? Image.memory(
                                    p.img!,
                                    width: double.infinity,
                                    height: 220,
                                    fit: BoxFit.cover,
                                  )
                                : Image.network(
                                    p.imageUrl!,
                                    width: double.infinity,
                                    height: 220,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      height: 120,
                                      color: kSoft,
                                      alignment: Alignment.center,
                                      child: const Icon(
                                        Icons.broken_image_outlined,
                                        color: kPri,
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      if (p.comments.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: appRaisedSurfaceColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '💬 ${p.comments.first.$1.name}: ${p.comments.first.$2}',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13),
                                ),
                                if (p.comments.length > 1) ...[
                                  const SizedBox(height: 6),
                                  if (p.showAllComments)
                                    for (final cm in p.comments.skip(1))
                                      Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Text(
                                          '💬 ${cm.$1.name}: ${cm.$2}',
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ),
                                  TextButton(
                                    onPressed: () {
                                      p.showAllComments = !p.showAllComments;
                                      app.change();
                                    },
                                    style: TextButton.styleFrom(
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      padding: EdgeInsets.zero,
                                      foregroundColor: kPri,
                                    ),
                                    child: Text(
                                      p.showAllComments
                                          ? 'Сэтгэгдэл нуух'
                                          : 'Бусад ${p.comments.length - 1} сэтгэгдэл',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () async {
                              try {
                                await app.togglePostLike(p);
                              } on Exception catch (error) {
                                if (c.mounted) {
                                  ScaffoldMessenger.of(c).showSnackBar(
                                    SnackBar(
                                      content: Text(error.toString()),
                                    ),
                                  );
                                }
                              }
                            },
                            icon: Icon(
                              p.likedByMe
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 18,
                              color: appAccentColor,
                            ),
                            label: Text('${p.likeCount}'),
                          ),
                          TextButton.icon(
                            onPressed: () async {
                              final t = await textDialog(
                                c,
                                'Сэтгэгдэл',
                                'Сэтгэгдэл бичих...',
                              );
                              if (t != null && t.isNotEmpty) {
                                try {
                                  await app.addPostComment(p, t);
                                } on Exception catch (error) {
                                  if (c.mounted) {
                                    ScaffoldMessenger.of(c).showSnackBar(
                                      SnackBar(
                                        content: Text(error.toString()),
                                      ),
                                    );
                                  }
                                }
                              }
                            },
                            icon: const Icon(
                              Icons.mode_comment_outlined,
                              size: 18,
                            ),
                            label: Text('${p.comments.length}'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      );
}

void addPostSheet(BuildContext context) {
  final text = TextEditingController();
  Uint8List? img;
  var category = 'Материал';
  var submitting = false;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: kInk.withAlpha(120),
    useSafeArea: true,
    constraints: BoxConstraints(
      maxWidth: 560,
      maxHeight: MediaQuery.of(context).size.height * .92,
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setM) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * .92,
        ),
        decoration: BoxDecoration(
          color: appSurfaceColor,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: kInk.withAlpha(35),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 20, 14, 18),
              decoration: gradient,
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(35),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.edit_note_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Шинэ нийтлэл',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Санаа, мэдээллээ оюутнуудтай хуваалцаарай',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    tooltip: 'Хаах',
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withAlpha(25),
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  22,
                  18,
                  22,
                  MediaQuery.of(ctx).viewInsets.bottom + 22,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        avatar(app.me, r: 17),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            app.me?.name ?? 'Оюутан',
                            style: TextStyle(
                              color: appTextColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const Icon(Icons.public_rounded, color: kPri, size: 17),
                        const SizedBox(width: 5),
                        const Text(
                          'Оюутнуудад',
                          style: TextStyle(
                            color: kPri,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Ангилал сонгох',
                            style: TextStyle(
                              color: appTextColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          category,
                          style: const TextStyle(
                            color: kPri,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final item in [
                          'Шалгалт',
                          'Материал',
                          'Асуулт',
                          'Чөлөө',
                          'Бусад',
                        ])
                          ChoiceChip(
                            label: Text(item),
                            selected: category == item,
                            showCheckmark: false,
                            selectedColor: kPri,
                            backgroundColor: appRaisedSurfaceColor,
                            side: BorderSide(
                              color:
                                  category == item ? kPri : kPri.withAlpha(35),
                            ),
                            labelStyle: TextStyle(
                              color: category == item
                                  ? Colors.white
                                  : appTextColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                            onSelected: (_) => setM(() => category = item),
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: text,
                      minLines: 4,
                      maxLines: 6,
                      onChanged: (_) => setM(() {}),
                      decoration: InputDecoration(
                        hintText: 'Юу хуваалцах гэж байгаагаа бичээрэй...',
                        hintStyle: TextStyle(
                          color: appMutedTextColor,
                          fontSize: 13,
                        ),
                        filled: true,
                        fillColor: appRaisedSurfaceColor,
                        contentPadding: const EdgeInsets.all(16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(17),
                          borderSide: BorderSide(color: kPri.withAlpha(32)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(17),
                          borderSide: BorderSide(color: kPri.withAlpha(32)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(17),
                          borderSide: const BorderSide(color: kPri, width: 1.4),
                        ),
                        counterText: '${text.text.length} тэмдэгт',
                        counterStyle: TextStyle(
                          color: appMutedTextColor,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () async {
                        final b = await pickImage();
                        if (b != null) setM(() => img = b);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        height: img == null ? 72 : 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: appRaisedSurfaceColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: kPri.withAlpha(38)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: img == null
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate_outlined,
                                      size: 23, color: kPri),
                                  SizedBox(width: 9),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Зураг нэмэх',
                                        style: TextStyle(
                                          color: kPri,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 12,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Зурагтай нийтлэл илүү анхаарал татна',
                                        style: TextStyle(
                                          color: appMutedTextColor,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            : Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.memory(img!, fit: BoxFit.cover),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: IconButton(
                                      onPressed: () => setM(() => img = null),
                                      tooltip: 'Зургийг устгах',
                                      style: IconButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: kPri,
                                      ),
                                      icon: const Icon(
                                          Icons.delete_outline_rounded),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(50),
                          backgroundColor: kPri,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        onPressed: (text.text.trim().isEmpty && img == null) ||
                                submitting
                            ? null
                            : () async {
                                setM(() => submitting = true);
                                try {
                                  await app.createPost(
                                    text: text.text.trim(),
                                    category: category,
                                    image: img,
                                  );
                                  if (ctx.mounted) Navigator.pop(ctx);
                                } on Exception catch (error) {
                                  if (ctx.mounted) {
                                    setM(() => submitting = false);
                                    ScaffoldMessenger.of(ctx).showSnackBar(
                                      SnackBar(
                                        content: Text(error.toString()),
                                      ),
                                    );
                                  }
                                }
                              },
                        icon: const Icon(Icons.send_rounded, size: 17),
                        label: Text(
                          submitting ? 'Нийтэлж байна...' : 'Нийтлэх',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  ).whenComplete(text.dispose);
}
