import 'dart:async';
import 'dart:typed_data';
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
          final f = facts[app.factIdx % facts.length];
          final n = DateTime.now();

          return ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                decoration: gradient,
                padding: EdgeInsets.fromLTRB(
                  20,
                  MediaQuery.of(c).padding.top + 18,
                  20,
                  64,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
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
                                      size: 20,
                                      color: kPri,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Мандах МТ Их Сургууль',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.white70, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Сайн уу, ${u.name}! ☀️',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '${u.faculty} ·${u.year}-р курс · ${n.month}/${n.day}',
                            style: const TextStyle(color: Colors.white70),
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
                          ),
                          Text('УБ ☁️', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -40),
                child: GestureDetector(
                  onTap: () {
                    app.factIdx++;
                    app.change();
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFE9C9), Color(0xFFFFD0DA)],
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      children: [
                        Text(f.$1, style: const TextStyle(fontSize: 38)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                f.$2,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: kInk,
                                ),
                              ),
                              Text(
                                f.$3,
                                style:
                                    const TextStyle(fontSize: 13, color: kInk),
                              ),
                              const Text(
                                'Дараагийнх →',
                                style: TextStyle(
                                  fontSize: 12,
                                  decoration: TextDecoration.underline,
                                  color: kInk,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Transform.translate(
                      offset: const Offset(0, -24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          title('Ажил, дадлагын зар 💼'),
                          const SizedBox(height: 8),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.75,
                            ),
                            itemCount: jobs.length,
                            itemBuilder: (context, i) {
                              final job = jobs[i];
                              final isSaved = app.saved.contains(i);
                              return Container(
                                decoration: cardBox(),
                                child: Stack(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 110,
                                          width: double.infinity,
                                          decoration: const BoxDecoration(
                                            color: kSoft,
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(16),
                                            ),
                                          ),
                                          child: Center(
                                            child: job.emoji.startsWith('http')
                                                ? ClipRRect(
                                                    borderRadius:
                                                        const BorderRadius
                                                            .vertical(
                                                      top: Radius.circular(16),
                                                    ),
                                                    child: Image.network(
                                                      job.emoji,
                                                      height: 110,
                                                      width: double.infinity,
                                                      fit: BoxFit.cover,
                                                      errorBuilder:
                                                          (_, __, ___) =>
                                                              const Text(
                                                        '💼',
                                                        style: TextStyle(
                                                            fontSize: 48),
                                                      ),
                                                    ),
                                                  )
                                                : Text(
                                                    job.emoji,
                                                    style: const TextStyle(
                                                        fontSize: 48),
                                                  ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                job.title,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 13,
                                                  color: kInk,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                job.company,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: 11,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                job.pay,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 12,
                                                  color: kPri,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: GestureDetector(
                                        onTap: () {
                                          isSaved
                                              ? app.saved.remove(i)
                                              : app.saved.add(i);
                                          app.change();
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: const BoxDecoration(
                                            color: Colors.white70,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            isSaved
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            size: 18,
                                            color: Colors.redAccent,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -24),
                      child: title('Сургуулийн мэдээ'),
                    ),
                    for (final n in const [
                      ('🎬', 'MOVIE CLUB — шинэ элсэлт', 'Баасан бүр 18:00'),
                      (
                        '🎓',
                        'Эрдэм шинжилгээний хурал XII',
                        '11-р сарын 30 хүртэл'
                      ),
                      ('🏀', 'Сагсан бөмбөгийн лиг', 'Спорт заалд бүртгүүлнэ'),
                    ])
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: cardBox(),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: kSoft,
                              child: Text(n.$1),
                            ),
                            title: Text(
                              n.$2,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(n.$3),
                          ),
                        ),
                      ),
                    Transform.translate(
                      offset: const Offset(0, -24),
                      child: title('Санал, гомдлын хайрцаг 💌'),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -24),
                      child: Column(
                        children: [
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(46),
                              backgroundColor: kAcc,
                            ),
                            onPressed: () async {
                              final t = await textDialog(
                                c,
                                'Санал, гомдол (нэрээ нууцлана)',
                                'Юу гэж хэлэх вэ?',
                              );
                              if (t != null && t.isNotEmpty) {
                                app.sug.insert(0, Suggestion(t, 0));
                                app.change();
                              }
                            },
                            icon: const Icon(Icons.edit),
                            label: const Text('Санал бичих'),
                          ),
                          const SizedBox(height: 10),
                          for (final s in app.sug)
                            Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                              decoration: cardBox(),
                              child: Row(
                                children: [
                                  Expanded(child: Text(s.text)),
                                  ActionChip(
                                    backgroundColor: s.liked ? kPri : kSoft,
                                    label: Text(
                                      '👍 ${s.votes + (s.liked ? 1 : 0)}',
                                      style: TextStyle(
                                        color: s.liked ? Colors.white : kDark,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    onPressed: () {
                                      s.liked = !s.liked;
                                      app.change();
                                    },
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          );
        },
      );
}

// ===== САМБАР =====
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
                          selectedColor: kPri,
                          checkmarkColor: Colors.white,
                          labelStyle: TextStyle(
                            color: category == item ? Colors.white : kInk,
                            fontWeight: FontWeight.w700,
                          ),
                          side: BorderSide(
                              color: category == item ? kPri : kSoft),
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
                              color: kSoft,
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
                              color: const Color(0xFFFBF7F8),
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
                              color: Colors.redAccent,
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
          color: Colors.white,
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
                            style: const TextStyle(
                              color: kInk,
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
                        const Expanded(
                          child: Text(
                            'Ангилал сонгох',
                            style: TextStyle(
                              color: kInk,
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
                            backgroundColor: const Color(0xFFFFF5F7),
                            side: BorderSide(
                              color:
                                  category == item ? kPri : kPri.withAlpha(35),
                            ),
                            labelStyle: TextStyle(
                              color: category == item ? Colors.white : kInk,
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
                        hintStyle: const TextStyle(
                          color: Color(0xFF9A8790),
                          fontSize: 13,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFFFF9FA),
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
                        counterStyle: const TextStyle(
                          color: Colors.black38,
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
                          color: const Color(0xFFFFF5F7),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: kPri.withAlpha(38)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: img == null
                            ? const Row(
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
                                          color: Colors.black54,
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
