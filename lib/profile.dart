import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'models.dart';
import 'zar_chat.dart';

enum _ProfileMenuAction { edit, toggleTheme, logout }

PopupMenuItem<_ProfileMenuAction> _profileMenuItem({
  required _ProfileMenuAction action,
  required IconData icon,
  required String title,
  required String subtitle,
  Widget? trailing,
  bool destructive = false,
}) => PopupMenuItem(
      key: action == _ProfileMenuAction.toggleTheme
          ? const ValueKey('profile-theme-menu-item')
          : null,
      value: action,
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: SizedBox(
        width: 224,
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: destructive
                    ? (app.isDarkMode
                        ? const Color(0xFF4A2933)
                        : const Color(0xFFF9E5E8))
                    : appSoftColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: destructive
                    ? (app.isDarkMode
                        ? const Color(0xFFEF9AA7)
                        : const Color(0xFFB63F55))
                    : appAccentColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: appTextColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(color: appMutedTextColor, fontSize: 11),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  String selectedTab = 'mine';

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: app,
        builder: (c, _) {
          final u = app.me!;
          final mine = app.items.where((i) => i.owner == u).toList();
          final saved = app.favs.where((i) => i.owner != u).toList();
          final myPosts = app.posts.where((p) => p.author == u).toList();
          Widget stat(String n, String l) => Expanded(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        width: 42,
                        height: 42,
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/mandakh_logo_white.png',
                            fit: BoxFit.contain,

                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 108,
                      height: 108,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFFFFD4E1),
                            appAccentColor,
                            const Color(0xFFFFE6EC),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(45),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(child: avatar(u, r: 46)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      n,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: app.isDarkMode ? const Color(0xFFE0A0B2) : kDark,
                      ),
                    ),
            Text(l, style: TextStyle(fontSize: 12, color: appMutedTextColor)),
                  ],
                ),
              );
          Widget row(Item i, String sub) => ListTile(
                leading: CircleAvatar(
                  backgroundColor: appSoftColor,
                  backgroundImage: i.img != null
                      ? MemoryImage(i.img!)
                      : i.imageUrl != null
                          ? NetworkImage(i.imageUrl!)
                          : null,
                  child: i.img == null && i.imageUrl == null
                      ? Text(i.emoji.isEmpty ? '📦' : i.emoji)
                      : null,
                ),
                title: Text(i.name),
                subtitle: Text(sub),
        onTap: () =>
            Navigator.push(c, MaterialPageRoute(builder: (_) => ItemPage(i))),
              );
          return ListView(
            padding: EdgeInsets.zero,
            children: [
              SnowfallBanner(
                decoration: gradient,
                padding: EdgeInsets.fromLTRB(
                  20,
                  MediaQuery.of(c).padding.top + 20,
                  20,
                  30,
                ),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: Container(
                            width: 42,
                            height: 42,
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(
                              child: Image.network(
                                'https://cdn.greensoft.mn/uploads/site/883/photos/block/38857_20201027152420_ab74ab6c05f0982361cae703d98810e9.png',
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.school, color: kPri),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: 108,
                          height: 108,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                const Color(0xFFFFD4E1),
                                appAccentColor,
                                const Color(0xFFFFE6EC),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(45),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(child: avatar(u, r: 46)),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          u.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          u.role == 'student'
                              ? '${u.faculty} · ${u.year}-р курс · ${u.code}'
                              : (u.faculty.isEmpty
                                  ? u.code
                                  : '${u.faculty} · ${u.code}'),
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            u.roleLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        if (u.bio.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              u.bio,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                    Positioned(
                      top: 0,
                      left: -12,
                      child: IgnorePointer(
                        child: SizedBox(
                          width: 230,
                          height: 230,
                          child: Transform.flip(
                            flipX: true,
                            child: Lottie.asset(
                              'assets/Christmas wind chimes.json',
                              fit: BoxFit.contain,
                              repeat: true,
                              animate: !WidgetsBinding.instance.runtimeType
                                  .toString()
                                  .contains('TestWidgets'),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: PopupMenuButton<_ProfileMenuAction>(
                        tooltip: 'Профайлын сонголтууд',
                        color: appSurfaceColor,
                        surfaceTintColor: Colors.transparent,
                        elevation: 14,
                        shadowColor: Colors.black26,
                        offset: const Offset(0, 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(color: appSoftColor),
                        ),
                    icon: const Icon(Icons.menu_rounded, color: Colors.white),
                        onSelected: (action) {
                          if (action == _ProfileMenuAction.edit) {
                            editProfile(c);
                          } else if (action == _ProfileMenuAction.toggleTheme) {
                            app.toggleTheme();
                          } else {
                            app.logout();
                          }
                        },
                        itemBuilder: (context) => [
                          _profileMenuItem(
                            action: _ProfileMenuAction.edit,
                            icon: Icons.edit_rounded,
                            title: 'Профайл засах',
                            subtitle: 'Зураг, нэр, мэдээллээ шинэчлэх',
                          ),
                          const PopupMenuDivider(height: 1),
                          _profileMenuItem(
                            action: _ProfileMenuAction.toggleTheme,
                            icon: app.isDarkMode
                                ? Icons.dark_mode_rounded
                                : Icons.light_mode_rounded,
                            title: 'Бараан горим',
                        subtitle: app.isDarkMode ? 'Асаалттай' : 'Унтраалттай',
                            trailing: Icon(
                              app.isDarkMode
                                  ? Icons.toggle_on_rounded
                                  : Icons.toggle_off_rounded,
                              color: appAccentColor,
                              size: 32,
                            ),
                          ),
                          const PopupMenuDivider(height: 1),
                          _profileMenuItem(
                            action: _ProfileMenuAction.logout,
                            icon: Icons.logout_rounded,
                            title: 'Гарах',
                            subtitle: 'Бүртгэлээс гарах',
                            destructive: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: cardBox(),
                child: Row(
                  children: [
                    stat('${mine.length}', 'Миний зар'),
                    stat('${app.favs.length}', 'Хадгалсан'),
                    stat('${myPosts.length}', 'Нийтлэл'),
                  ],
                ),
              ),
              _RotatingQuoteCard(userName: u.name),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2E9EC),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedTab = 'mine'),
                              child: Container(
                                height: 42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedTab == 'mine'
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: selectedTab == 'mine'
                                      ? const [
                                          BoxShadow(
                                            color: Color(0x1A5E011C),
                                            blurRadius: 5,
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Text(
                                  'Зарууд',
                                  style: TextStyle(
                                    color: selectedTab == 'mine' ? kPri : kInk,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                          onTap: () => setState(() => selectedTab = 'posts'),
                              child: Container(
                                height: 42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedTab == 'posts'
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Нийтлэл',
                                  style: TextStyle(
                                    color: selectedTab == 'posts' ? kPri : kInk,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                          onTap: () => setState(() => selectedTab = 'saved'),
                              child: Container(
                                height: 42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedTab == 'saved'
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Хадгалсан',
                                  style: TextStyle(
                                    color: selectedTab == 'saved' ? kPri : kInk,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (selectedTab == 'mine' &&
                        app.itemsLoading &&
                        app.items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(28),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (selectedTab == 'mine' && app.itemsError != null)
                      _ProfileLoadError(
                        message: app.itemsError!,
                        onRetry: () => unawaited(app.loadItems(force: true)),
                      ),
                    if (selectedTab == 'mine' &&
                        !app.itemsLoading &&
                        app.itemsError == null &&
                        mine.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: kPri.withAlpha(70),
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: const BoxDecoration(
                                color: kSoft,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.storefront_outlined,
                                color: kPri,
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Одоогоор зар алга',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: kInk,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Хэрэглэхүй ном, хэрэглээний зүйлийг\nуюулж зар эхлүүлээрэй',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.black54),
                            ),
                            const SizedBox(height: 16),
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: kPri,
                                minimumSize: const Size(220, 48),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () => addItemSheet(c),
                              icon: const Icon(Icons.add),
                              label: const Text('Анхны зар нэмэх'),
                            ),
                          ],
                        ),
                      ),
                    if (selectedTab == 'mine')
                      for (final i in mine) row(i, i.price),
                    if (selectedTab == 'posts' &&
                        app.postsLoading &&
                        app.posts.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(28),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (selectedTab == 'posts' && app.postsError != null)
                      _ProfileLoadError(
                        message: app.postsError!,
                        onRetry: () => unawaited(app.loadPosts(force: true)),
                      ),
                    if (selectedTab == 'posts' &&
                        !app.postsLoading &&
                        app.postsError == null &&
                        myPosts.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: Text('Нийтлэл байхгүй'),
                        ),
                      ),
                    if (selectedTab == 'posts')
                      for (final post in myPosts)
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: cardBox(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: kSoft,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: Text(
                                      '#${post.category}',
                                      style: const TextStyle(
                                        color: kPri,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${post.likeCount} ♡ · '
                                    '${post.comments.length} сэтгэгдэл',
                                    style: const TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              if (post.text.isNotEmpty) ...[
                                const SizedBox(height: 10),
                                Text(post.text),
                              ],
                          if (post.imageUrl != null || post.img != null) ...[
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: post.img != null
                                      ? Image.memory(
                                          post.img!,
                                          width: double.infinity,
                                          height: 180,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.network(
                                          post.imageUrl!,
                                          width: double.infinity,
                                          height: 180,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) =>
                                              const SizedBox(
                                            height: 80,
                                            child: Icon(
                                              Icons.broken_image_outlined,
                                            ),
                                          ),
                                        ),
                                ),
                              ],
                            ],
                          ),
                        ),
                    if (selectedTab == 'saved')
                      if (app.itemsLoading && app.items.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(28),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (app.itemsError != null)
                        _ProfileLoadError(
                          message: app.itemsError!,
                          onRetry: () => unawaited(app.loadItems(force: true)),
                        )
                      else if (saved.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(30),
                            child: Text('Хадгалсан зар алга'),
                          ),
                        )
                      else
                        for (final i in saved)
                          row(i, '${i.owner.name} · ${i.price}'),
                  ],
                ),
              ),
            ],
          );
        },
      );
}

class _ProfileLoadError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ProfileLoadError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kSoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              'Мэдээлэл ачаалж чадсангүй\n$message',
              textAlign: TextAlign.center,
            ),
            TextButton(onPressed: onRetry, child: const Text('Дахин оролдох')),
          ],
        ),
      );
}

class _RotatingQuoteCard extends StatefulWidget {
  const _RotatingQuoteCard({required this.userName});

  final String userName;

  @override
  State<_RotatingQuoteCard> createState() => _RotatingQuoteCardState();
}

class _RotatingQuoteCardState extends State<_RotatingQuoteCard> {
  late int _quoteIndex;
  Timer? _quoteTimer;

  @override
  void initState() {
    super.initState();
    _quoteIndex = app.quoteIdx % quotes.length;
    _quoteTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() {
        _quoteIndex = (_quoteIndex + 1) % quotes.length;
        app.quoteIdx = _quoteIndex;
      });
    });
  }

  @override
  void dispose() {
    _quoteTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: app.isDarkMode
                ? const [Color(0xFF422331), Color(0xFF824058)]
                : const [kDeep, kAcc],
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '💌 ${widget.userName}, чамд зориулав',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            AnimatedSwitcher(
              key: const ValueKey('profile-quote-switcher'),
              duration: const Duration(milliseconds: 650),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
            final slide =
                Tween<Offset>(
                  begin: const Offset(0, 0.18),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                );
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(position: slide, child: child),
                );
              },
              child: Text(
                quotes[_quoteIndex],
                key: ValueKey('profile-quote-$_quoteIndex'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
}

void editProfile(BuildContext context) {
  final u = app.me!;
  final name = TextEditingController(text: u.name);
  final bio = TextEditingController(text: u.bio);
  final customFaculty = TextEditingController(
    text: studentDepartmentOptions.contains(u.faculty) ? '' : u.faculty,
  );
  String? selectedFaculty = studentDepartmentOptions.contains(u.faculty)
      ? u.faculty
      : u.role == 'student'
          ? 'Бусад'
          : null;
  var year = u.year;
  Uint8List? img = u.img;
  var pickedNewImage = false;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setM) {
        Widget profileField({
          required String label,
          required String hint,
          required IconData icon,
          required TextEditingController controller,
          int maxLines = 1,
        }) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: appTextColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                TextField(
                  controller: controller,
                  maxLines: maxLines,
                  minLines: maxLines,
                  decoration: InputDecoration(
                    hintText: hint,
                    prefixIcon: Icon(icon, color: appMutedTextColor, size: 20),
                    filled: true,
                    fillColor: appRaisedSurfaceColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: appSoftColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: appAccentColor, width: 1.5),
                    ),
                  ),
                ),
              ],
            );

        Future<void> selectImage() async {
          final selected = await pickImage();
          if (selected != null) {
            setM(() {
              img = selected;
              pickedNewImage = true;
            });
          }
        }

        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.84,
          ),
          padding: EdgeInsets.fromLTRB(
            20,
            12,
            20,
            MediaQuery.of(ctx).viewInsets.bottom +
                MediaQuery.of(ctx).padding.bottom +
                16,
          ),
          decoration: BoxDecoration(
            color: appSurfaceColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 28,
                offset: Offset(0, -8),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: appSoftColor,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Профайл засах',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: appTextColor,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Мэдээллээ шинэчлээрэй',
                            style: TextStyle(
                              fontSize: 13,
                              color: appMutedTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Material(
                      color: appSoftColor,
                      borderRadius: BorderRadius.circular(13),
                      child: IconButton(
                        tooltip: 'Хаах',
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close_rounded),
                        color: appMutedTextColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: appRaisedSurfaceColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: appSoftColor),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: selectImage,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: appSoftColor,
                              child: ClipOval(
                                child: SizedBox(
                                  width: 64,
                                  height: 64,
                                  child: img == null
                                      ? avatar(u, r: 32)
                                      : Image.memory(img!, fit: BoxFit.cover),
                                ),
                              ),
                            ),
                            Positioned(
                              right: -2,
                              bottom: -2,
                              child: Container(
                                width: 23,
                                height: 23,
                                decoration: BoxDecoration(
                                  color: appAccentColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: appSurfaceColor,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.camera_alt_rounded,
                                  color: Colors.white,
                                  size: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Профайлын зураг',
                              style: TextStyle(
                                color: appTextColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Өөрийн зургаа оруулна уу',
                              style: TextStyle(
                                color: appMutedTextColor,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: selectImage,
                        child: Text(
                          img == null ? 'Сонгох' : 'Солих',
                          style: TextStyle(
                            color: appAccentColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                profileField(
                  label: u.role == 'student' ? 'Оюутны нэр' : 'Нэр',
                  hint: 'Нэрээ оруулна уу',
                  icon: Icons.person_outline_rounded,
                  controller: name,
                ),
                if (u.role == 'student') ...[
                  const SizedBox(height: 14),
                  Text(
                    'Мэргэжил / тэнхим',
                    style: TextStyle(
                      color: appTextColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 7),
                  DropdownButtonFormField<String>(
                    key: const ValueKey('profile-department-dropdown'),
                    initialValue: selectedFaculty,
                    isExpanded: true,
                    hint: const Text('Мэргэжлээ сонгоно уу'),
                    dropdownColor: appSurfaceColor,
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.school_outlined,
                        color: appMutedTextColor,
                        size: 20,
                      ),
                      filled: true,
                      fillColor: appRaisedSurfaceColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: appSoftColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: appAccentColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                    items: studentDepartmentOptions
                        .map(
                          (department) => DropdownMenuItem(
                            value: department,
                            child: Text(
                              department,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: appTextColor),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (department) =>
                        setM(() => selectedFaculty = department),
                  ),
                  if (selectedFaculty == 'Бусад') ...[
                    const SizedBox(height: 14),
                    profileField(
                      label: 'Тэнхимийн нэр',
                      hint: 'Нэрээ оруулна уу',
                      icon: Icons.edit_outlined,
                      controller: customFaculty,
                    ),
                  ],
                ],
                const SizedBox(height: 14),
                profileField(
                  label: 'Товч мэдээлэл',
                  hint: 'Өөрийн тухай товч бичнэ үү',
                  icon: Icons.notes_rounded,
                  controller: bio,
                  maxLines: 2,
                ),
                const SizedBox(height: 18),
                Text(
                  'Курс',
                  style: TextStyle(
                    color: appTextColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    showSelectedIcon: false,
                    style: SegmentedButton.styleFrom(
                      backgroundColor: appRaisedSurfaceColor,
                      foregroundColor: appTextColor,
                      selectedForegroundColor: Colors.white,
                      selectedBackgroundColor: appAccentColor,
                      side: BorderSide(color: appSoftColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    segments: [
                      for (final y in [1, 2, 3, 4])
                        ButtonSegment(value: y, label: Text('$y-р курс')),
                    ],
                    selected: {year},
                    onSelectionChanged: (selection) =>
                        setM(() => year = selection.first),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                    backgroundColor: appAccentColor,
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () async {
                    if (pickedNewImage && img != null) {
                      try {
                        await app.updateProfileImage(img!);
                      } on Exception catch (error) {
                        if (ctx.mounted) {
                          ScaffoldMessenger.of(ctx).showSnackBar(
                            SnackBar(content: Text(error.toString())),
                          );
                        }
                        return;
                      }
                    }
                    if (!ctx.mounted) return;
                    u.name = name.text.trim().isEmpty
                        ? u.name
                        : name.text.trim();
                    u.bio = bio.text.trim();
                    if (u.role == 'student' && selectedFaculty != null) {
                      final faculty = selectedFaculty == 'Бусад'
                          ? customFaculty.text.trim()
                          : selectedFaculty!.trim();
                      if (faculty.isNotEmpty) u.faculty = faculty;
                    }
                    u.year = year;
                    u.img = img;
                    app.change();
                    Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.check_rounded),
                  label: const Text(
                    'Өөрчлөлтийг хадгалах',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
