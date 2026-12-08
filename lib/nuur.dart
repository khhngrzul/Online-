import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'models.dart';
import 'zar_chat.dart';

const _homeAnnouncements = <(String, String, String)>[
  ('🎬', 'MOVIE CLUB — шинэ элсэлт', 'Баасан бүр 18:00'),
  ('🎓', 'Эрдэм шинжилгээний хурал XII', '11-р сарын 30 хүртэл'),
  ('🏀', 'Сагсан бөмбөгийн лиг', 'Спорт заалд бүртгүүлнэ'),
];
const _homeJobFilters = ['Бүгд', 'Дадлага', 'Цагийн ажил', 'Контент'];

Color _jobAccent(String category, bool isDark) => switch (category) {
      'Дадлага' => isDark ? const Color(0xFFB7A2FF) : const Color(0xFF7351D8),
      'Цагийн ажил' =>
        isDark ? const Color(0xFF72E0D9) : const Color(0xFF008C95),
      'Контент' => isDark ? const Color(0xFFFFA0C2) : const Color(0xFFC54178),
      _ => isDark ? const Color(0xFFE0A0B2) : kPri,
    };

Widget _homeHeaderTag(IconData icon, String label) => Container(
      constraints: const BoxConstraints(maxWidth: 260),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label.isEmpty ? 'Оюутан' : label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

class _HomeAnnouncementCard extends StatelessWidget {
  const _HomeAnnouncementCard({
    required this.index,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final int index;
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = app.isDarkMode;
    final accents = isDark
        ? const [
            Color(0xFFE0A0B2),
            Color(0xFF94BAFF),
            Color(0xFF79D4BD),
          ]
        : [kPri, const Color(0xFF357AEB), const Color(0xFF008C95)];
    final accent = accents[index % accents.length];
    final card = Container(
      key: ValueKey('home-announcement-card-$index'),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: isDark ? 0.58 : 0.22),
            const Color(0xFF61C7D9).withValues(alpha: isDark ? 0.34 : 0.16),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: isDark ? 0.11 : 0.08),
            blurRadius: 22,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1),
      child: Material(
        color: appSurfaceColor,
        borderRadius: BorderRadius.circular(23),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  appSurfaceColor,
                  isDark ? appRaisedSurfaceColor : const Color(0xFFFFFBFD),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          accent.withValues(alpha: 0.18),
                          const Color(0xFF63CADD).withValues(alpha: 0.15),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Text(
                      icon,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: accent,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'СУРГАЛТЫН АЛБА',
                              style: TextStyle(
                                color: accent,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.9,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appTextColor,
                            fontSize: 14,
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 13,
                              color: appMutedTextColor,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: appMutedTextColor,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 17,
                      color: accent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return card;
  }
}

void _showHomeInfo(BuildContext context, String heading, String message) {
  unawaited(
    _showWithBlur<void>(
      context,
      () => showDialog<void>(
        context: context,
        useRootNavigator: true,
        barrierColor: Colors.transparent,
        builder: (context) => AlertDialog(
          title: Text(heading),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Хаах'),
            ),
          ],
        ),
      ),
    ),
  );
}

void _showJobDetails(BuildContext context, Job job) {
  unawaited(
    _showWithBlur<void>(
      context,
      () => showModalBottomSheet<void>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.transparent,
        builder: (sheetContext) => SafeArea(
          top: false,
          child: Container(
            decoration: BoxDecoration(
              color: appSurfaceColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        job.emoji,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => ColoredBox(
                          color: appSoftColor,
                          child: const Center(
                            child: Icon(Icons.work_rounded, size: 52),
                          ),
                        ),
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.18),
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.54),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        bottom: 18,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: appAccentColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            job.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 12,
                        top: 12,
                        child: IconButton.filledTonal(
                          tooltip: 'Хаах',
                          onPressed: () => Navigator.pop(sheetContext),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        job.title,
                        style: TextStyle(
                          color: appTextColor,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.business_rounded,
                              size: 17, color: appMutedTextColor),
                          const SizedBox(width: 7),
                          Text(job.company,
                              style: TextStyle(color: appMutedTextColor)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: appSoftColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.payments_rounded, color: appAccentColor),
                            const SizedBox(width: 10),
                            Text(
                              job.pay,
                              style: TextStyle(
                                color: appAccentColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Оюутнуудад зориулсан ${job.category.toLowerCase()} '
                        'боломж. Дэлгэрэнгүй мэдээллийг ажил олгогчоос лавлана уу.',
                        style: TextStyle(
                          color: appMutedTextColor,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          style: FilledButton.styleFrom(
                            backgroundColor: appAccentColor,
                            minimumSize: const Size.fromHeight(48),
                          ),
                          child: const Text('Хаах'),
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
    ),
  );
}

void showHelpCenter(BuildContext context) {
  unawaited(
    _showWithBlur<void>(
      context,
      () => showModalBottomSheet<void>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.transparent,
        builder: (context) => SafeArea(
          top: false,
          child: Container(
            key: const ValueKey('help-center-surface'),
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.78,
            ),
            height: MediaQuery.sizeOf(context).height * 0.72,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            decoration: BoxDecoration(
              color: appRaisedSurfaceColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(28),
              ),
              border: Border.all(
                color: appAccentColor.withValues(alpha: 0.18),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black
                      .withValues(alpha: app.isDarkMode ? 0.4 : 0.12),
                  blurRadius: 28,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: appAccentColor.withValues(alpha: 0.42),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8D1538), Color(0xFFD66C88)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.support_agent_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI туслах',
                            style: TextStyle(
                              color: appTextColor,
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            'Чиглүүлэгтэй · хурдан хариулт',
                            style: TextStyle(
                              color: appMutedTextColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Хаах',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Expanded(child: _GuidedAssistantChat()),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _GuidedAssistantChat extends StatefulWidget {
  const _GuidedAssistantChat();

  @override
  State<_GuidedAssistantChat> createState() => _GuidedAssistantChatState();
}

class _GuidedAssistantChatState extends State<_GuidedAssistantChat> {
  static const _prompts = [
    'Сургалтын албаны утас хэд вэ?',
    'Мандах хэдэн онд байгуулагдсан бэ?',
    'Нэвтрэхэд асуудал гарвал яах вэ?',
    'Клубт яаж нэгдэх вэ?',
  ];

  final _messages = <(bool, String)>[
    (
      false,
      'Сайн уу! Мандах Их Сургуулийн албан ёсны мэдээлэл, '
          'нэвтрэх болон клубын талаар тусалъя. '
          'Доорх сонголтоос асуултаа сонгох эсвэл өөрөө бичээрэй.'
    ),
  ];
  final _input = TextEditingController();
  final _scrollController = ScrollController();
  bool _isResponding = false;

  @override
  void dispose() {
    _input.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<String> _answerFor(String question) async {
    final normalized = question.toLowerCase();
    if (normalized.contains('төлбөр') || normalized.contains('санхүү')) {
      return 'Төлбөрийн мэдээллийг энэ туслахад харуулахгүй. '
          'Албан ёсны мэдээллийг сургуулийн Санхүүгийн албанаас лавлана уу.';
    }
    if (normalized.contains('нэвтр') || normalized.contains('нууц үг')) {
      return 'Интернет холболтоо шалгаад сургуулийн эрхээрээ дахин нэвтэрч үзээрэй. '
          'Асуудал хэвээр байвал нууц үг сэргээх хэсгийг ашиглах эсвэл сургуулийн системийн админтай холбогдоно уу.';
    }
    if (normalized.contains('клуб') &&
        (normalized.contains('яаж нэгдэх') ||
            normalized.contains('яаж элсэх'))) {
      return 'Клубын карт дээрх “Клубт нэгдэх” товчийг дарна. '
          'Карт дээр дарж клубын дэлгэрэнгүй мэдээллийг үзээрэй.';
    }
    return _answerFromOfficialSite(question);
  }

  Future<String> _answerFromOfficialSite(String question) async {
    try {
      final result = await app.fetchSchoolInfo(question);
      return '${result['answer']}\n\nЭх сурвалж: ${result['source_url']}';
    } on Exception {
      return 'Мандах Их Сургуулийн албан ёсны мэдээллийг одоогоор авч чадсангүй. '
          'Шууд https://mandakh.edu.mn сайтаас шалгана уу.';
    }
  }

  Future<void> _send(String text) async {
    final question = text.trim();
    if (question.isEmpty || _isResponding) return;
    setState(() {
      _messages.add((true, question));
      _isResponding = true;
    });
    _input.clear();
    final answer = await _answerFor(question);
    if (!mounted) return;
    setState(() {
      _messages.add((false, answer));
      _isResponding = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 4),
              children: [
                for (var index = 0; index < _messages.length; index++)
                  _AssistantMessage(
                    isUser: _messages[index].$1,
                    text: _messages[index].$2,
                    key: ValueKey('assistant-message-$index'),
                  ),
                if (_isResponding)
                  const _AssistantMessage(
                    isUser: false,
                    text: 'Түр хүлээнэ үү…',
                    key: ValueKey('assistant-typing'),
                  ),
                if (_messages.length == 1)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final prompt in _prompts)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ActionChip(
                                label: Text(prompt),
                                onPressed: () => _send(prompt),
                                labelStyle: TextStyle(
                                  color: appTextColor,
                                  fontSize: 12,
                                ),
                                backgroundColor: appRaisedSurfaceColor,
                                side: BorderSide(
                                  color: appAccentColor.withValues(alpha: 0.28),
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
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _input,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _send,
                  decoration: InputDecoration(
                    hintText: 'Асуултаа бичээрэй...',
                    filled: true,
                    fillColor: appRaisedSurfaceColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                tooltip: 'Илгээх',
                onPressed: _isResponding ? null : () => _send(_input.text),
                style: IconButton.styleFrom(backgroundColor: appAccentColor),
                icon: const Icon(Icons.send_rounded),
              ),
            ],
          ),
        ],
      );
}

class _AssistantMessage extends StatelessWidget {
  const _AssistantMessage({
    required this.isUser,
    required this.text,
    super.key,
  });

  final bool isUser;
  final String text;

  @override
  Widget build(BuildContext context) => Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.72,
          ),
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: isUser ? appAccentColor : appRaisedSurfaceColor,
            borderRadius: BorderRadius.circular(18),
            border: isUser
                ? null
                : Border.all(color: appAccentColor.withValues(alpha: 0.18)),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isUser ? Colors.white : appTextColor,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ),
      );
}

class AssistantFab extends StatefulWidget {
  const AssistantFab({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  State<AssistantFab> createState() => _AssistantFabState();
}

class _AssistantFabState extends State<AssistantFab>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
        scale: Tween<double>(begin: 0.86, end: 1).animate(
          CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
        ),
        child: FloatingActionButton.small(
          heroTag: 'assistant-help-fab',
          tooltip: 'AI туслах',
          backgroundColor: appAccentColor,
          foregroundColor: Colors.white,
          onPressed: widget.onPressed,
          child: const Icon(Icons.smart_toy_rounded),
        ),
      );
}

void _showStudentSearch(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _StudentSearchSheet(),
  );
}

class _StudentSearchSheet extends StatefulWidget {
  const _StudentSearchSheet();

  @override
  State<_StudentSearchSheet> createState() => _StudentSearchSheetState();
}

class _StudentSearchSheetState extends State<_StudentSearchSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final students = app.users.values.where((student) {
      if (student == app.me) return false;
      final query = _query.toLowerCase().trim();
      return query.isEmpty ||
          student.name.toLowerCase().contains(query) ||
          student.code.toLowerCase().contains(query) ||
          student.faculty.toLowerCase().contains(query);
    }).toList()
      ..sort((first, second) => first.name.compareTo(second.name));

    return SafeArea(
      child: Container(
        height: MediaQuery.sizeOf(context).height * 0.72,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        decoration: BoxDecoration(
          color: appRaisedSurfaceColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            Container(
              width: 42,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: appAccentColor.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Оюутан хайх',
                    style: TextStyle(
                      color: appTextColor,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Хаах',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            TextField(
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Нэр, оюутны код, мэргэжлээр хайх',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: appSurfaceColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: students.isEmpty
                  ? Center(
                      child: Text(
                        'Оюутан олдсонгүй',
                        style: TextStyle(color: appMutedTextColor),
                      ),
                    )
                  : ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        final student = students[index];
                        return Material(
                          color: Colors.transparent,
                          child: ListTile(
                            leading: avatar(student),
                            title: Text(
                              student.name,
                              style: TextStyle(
                                color: appTextColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              '${student.faculty} · ${student.code}',
                              style: TextStyle(color: appMutedTextColor),
                            ),
                            trailing: const Icon(Icons.chat_bubble_outline),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => ChatPage(student.name),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<T?> _showWithBlur<T>(
  BuildContext context,
  Future<T?> Function() openModal,
) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final blurRoute = PageRouteBuilder<void>(
    opaque: false,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (context, animation, secondaryAnimation) =>
        const _BlurredBackdrop(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
  unawaited(navigator.push<void>(blurRoute));
  try {
    return await openModal();
  } finally {
    if (blurRoute.isActive) {
      navigator.removeRoute(blurRoute);
    }
  }
}

class _BlurredBackdrop extends StatelessWidget {
  const _BlurredBackdrop();

  @override
  Widget build(BuildContext context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
        child: SizedBox.expand(
          child: ColoredBox(color: kInk.withValues(alpha: 0.18)),
        ),
      );
}

void _showClubDetails(
  BuildContext context,
  (String, String, String, String) club,
) {
  unawaited(
    _showWithBlur<void>(
      context,
      () => showModalBottomSheet<void>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.transparent,
        builder: (sheetContext) => StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            final isJoined = app.joinedClubs.contains(club.$1);
            return SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
                decoration: BoxDecoration(
                  color: appSurfaceColor,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 42,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: appSoftColor,
                          child: Text(
                            club.$2,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                club.$3,
                                style: TextStyle(
                                  color: appTextColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'Клубын дэлгэрэнгүй',
                                style: TextStyle(color: appMutedTextColor),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      club.$4,
                      style: const TextStyle(fontSize: 15, height: 1.4),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Жишээ мэдээлэл · Нэгдсэн төлөв одоогоор энэ төхөөрөмжид түр хадгалагдана.',
                      style: TextStyle(color: appMutedTextColor, fontSize: 12),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: isJoined ? kDeep : kPri,
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: () {
                          if (isJoined) {
                            app.joinedClubs.remove(club.$1);
                          } else {
                            app.joinedClubs.add(club.$1);
                          }
                          app.change();
                          setSheetState(() {});
                        },
                        icon: Icon(isJoined ? Icons.check : Icons.group_add),
                        label: Text(isJoined ? 'Нэгдсэн' : 'Клубт нэгдэх'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
}

class _AnimatedHomeAvatar extends StatelessWidget {
  const _AnimatedHomeAvatar({required this.initial});

  final String initial;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.72, end: 1),
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeOutBack,
        builder: (context, scale, child) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0015)
            ..rotateY((1 - scale) * 0.7)
            ..scaleByDouble(scale, scale, scale, 1),
          child: child,
        ),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [
                Color(0xFFE0A0B2),
                Color(0xFFA34C68),
                Color(0xFF8D1538),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.75)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF8D1538).withValues(alpha: 0.35),
                blurRadius: 16,
                offset: const Offset(0, 7),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.35),
                blurRadius: 5,
                offset: const Offset(-2, -2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            initial,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      );
}

class _ClubCarousel extends StatefulWidget {
  const _ClubCarousel({required this.clubs});

  final List<(String, String, String, String)> clubs;

  @override
  State<_ClubCarousel> createState() => _ClubCarouselState();
}

class _ClubCarouselState extends State<_ClubCarousel> {
  late final PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.92);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
        children: [
          SizedBox(
            height: 194,
            child: PageView.builder(
              controller: _controller,
              clipBehavior: Clip.none,
              itemCount: widget.clubs.length,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) {
                final club = widget.clubs[index];
                final isJoined = app.joinedClubs.contains(club.$1);
                final accent = app.isDarkMode ? const Color(0xFFE0A0B2) : kPri;
                final surface = appSoftColor;
                return AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final page = _controller.hasClients
                        ? _controller.page ?? _currentPage.toDouble()
                        : _currentPage.toDouble();
                    final distance = (page - index).clamp(-1.0, 1.0).toDouble();
                    final depth = 1 - distance.abs() * 0.055;
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.0014)
                        ..rotateY(distance * -0.09)
                        ..scaleByDouble(depth, depth, depth, 1),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(6, 4, 6, 12),
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(24),
                            onTap: () => _showClubDetails(context, club),
                            child: Ink(
                              decoration: BoxDecoration(
                                color: appSurfaceColor,
                                border: Border.all(
                                  color: accent.withValues(alpha: 0.18),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: accent.withValues(alpha: 0.12),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      appSurfaceColor,
                                      surface,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: 46,
                                            height: 46,
                                            decoration: BoxDecoration(
                                              color: Colors.white
                                                  .withValues(alpha: 0.9),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: accent.withValues(
                                                      alpha: 0.22),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              club.$2,
                                              style:
                                                  const TextStyle(fontSize: 24),
                                            ),
                                          ),
                                          const Spacer(),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: Colors.white
                                                  .withValues(alpha: 0.75),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(Icons.touch_app_rounded,
                                                    size: 14, color: accent),
                                                SizedBox(width: 4),
                                                Text(
                                                  'Дэлгэрэнгүй',
                                                  style: TextStyle(
                                                    color: accent,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        club.$3,
                                        style: TextStyle(
                                          color: appTextColor,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        club.$4,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: appMutedTextColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const Spacer(),
                                      SizedBox(
                                        height: 38,
                                        width: double.infinity,
                                        child: FilledButton.icon(
                                          style: FilledButton.styleFrom(
                                            backgroundColor:
                                                isJoined ? kDeep : accent,
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                          ),
                                          onPressed: () {
                                            if (isJoined) {
                                              app.joinedClubs.remove(club.$1);
                                            } else {
                                              app.joinedClubs.add(club.$1);
                                            }
                                            app.change();
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  isJoined
                                                      ? '${club.$3}-ээс гарлаа'
                                                      : '${club.$3}-т нэгдлээ',
                                                ),
                                                duration:
                                                    const Duration(seconds: 2),
                                              ),
                                            );
                                          },
                                          icon: Icon(
                                            isJoined
                                                ? Icons.check_rounded
                                                : Icons.group_add_rounded,
                                            size: 17,
                                          ),
                                          label: Text(
                                            isJoined
                                                ? 'Нэгдсэн'
                                                : 'Клубт нэгдэх',
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w800),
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
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < widget.clubs.length; index++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  width: index == _currentPage ? 18 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: index == _currentPage
                        ? kPri
                        : kPri.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              const SizedBox(width: 8),
              Text(
                '${_currentPage + 1} / ${widget.clubs.length}',
                style: const TextStyle(
                  color: Colors.black45,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      );
}

void _flyFavoriteToProfile(
  BuildContext context,
  BuildContext sourceContext,
  GlobalKey destinationKey,
) {
  final overlay = Overlay.of(context);
  final sourceRenderObject = sourceContext.findRenderObject();
  final destinationRenderObject =
      destinationKey.currentContext?.findRenderObject();
  final overlayRenderObject = overlay.context.findRenderObject();
  if (sourceRenderObject is! RenderBox ||
      destinationRenderObject is! RenderBox ||
      overlayRenderObject is! RenderBox) {
    return;
  }

  final start = overlayRenderObject.globalToLocal(
    sourceRenderObject.localToGlobal(
      sourceRenderObject.size.center(Offset.zero),
    ),
  );
  final end = overlayRenderObject.globalToLocal(
    destinationRenderObject.localToGlobal(
      destinationRenderObject.size.center(Offset.zero),
    ),
  );
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _FlyingMail(
      start: start,
      end: end,
      onFinished: () {
        if (entry.mounted) entry.remove();
      },
    ),
  );
  overlay.insert(entry);
}

class _FlyingMail extends StatefulWidget {
  const _FlyingMail({
    required this.start,
    required this.end,
    required this.onFinished,
  });

  final Offset start;
  final Offset end;
  final VoidCallback onFinished;

  @override
  State<_FlyingMail> createState() => _FlyingMailState();
}

class _FlyingMailState extends State<_FlyingMail>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) widget.onFinished();
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final progress = Curves.easeInOutCubic.transform(_controller.value);
          final arc = math.sin(math.pi * progress);
          final position = Offset.lerp(widget.start, widget.end, progress)! +
              Offset(0, -56 * arc);
          final opacity =
              (1 - ((progress - 0.78) / 0.22).clamp(0, 1)).toDouble();
          return Positioned.fill(
            child: IgnorePointer(
              child: Stack(
                children: [
                  Positioned(
                    left: position.dx - 18,
                    top: position.dy - 18,
                    child: Opacity(
                      opacity: opacity,
                      child: Transform.rotate(
                        angle: 0.35 * progress,
                        child: Transform.scale(
                          scale: 1 - progress * 0.35,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFE0A0B2),
                                  Color(0xFFA34C68),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFA34C68)
                                      .withValues(alpha: 0.4),
                                  blurRadius: 14,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.mark_email_unread_rounded,
                              color: Colors.white,
                              size: 19,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
}

class _FavoriteHeartButton extends StatefulWidget {
  const _FavoriteHeartButton({
    super.key,
    required this.isSaved,
    required this.onToggle,
    required this.onSaved,
    required this.onAnimationComplete,
  });

  final bool isSaved;
  final ValueChanged<bool> onToggle;
  final ValueChanged<BuildContext> onSaved;
  final VoidCallback onAnimationComplete;

  @override
  State<_FavoriteHeartButton> createState() => _FavoriteHeartButtonState();
}

class _FavoriteHeartButtonState extends State<_FavoriteHeartButton> {
  bool? _localIsSaved;
  bool _isPulsing = false;
  int _burstSequence = 0;
  Timer? _pulseTimer;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pulseTimer?.cancel();
    super.dispose();
  }

  void _toggle() {
    final saving = !(_localIsSaved ?? widget.isSaved);
    _pulseTimer?.cancel();
    setState(() {
      _localIsSaved = saving;
      _isPulsing = true;
      _burstSequence++;
    });
    widget.onToggle(saving);
    if (saving) widget.onSaved(context);
    _pulseTimer = Timer(const Duration(milliseconds: 180), () {
      if (mounted) setState(() => _isPulsing = false);
    });
    Future<void>.delayed(
      const Duration(milliseconds: 520),
      widget.onAnimationComplete,
    );
  }

  @override
  void didUpdateWidget(covariant _FavoriteHeartButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_localIsSaved == widget.isSaved) _localIsSaved = null;
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            IgnorePointer(
              child: TweenAnimationBuilder<double>(
                key: ValueKey(_burstSequence),
                tween: Tween(
                  begin: _burstSequence == 0 ? 1.0 : 0.0,
                  end: 1.0,
                ),
                duration: const Duration(milliseconds: 520),
                builder: (context, progress, _) => CustomPaint(
                  key: const ValueKey('job-favorite-burst'),
                  size: const Size(62, 62),
                  painter: _HeartBurstPainter(progress),
                ),
              ),
            ),
            AnimatedScale(
              key: const ValueKey('job-favorite-scale'),
              scale: _isPulsing ? 1.55 : 1,
              duration: Duration(milliseconds: _isPulsing ? 160 : 300),
              curve: Curves.easeOutBack,
              child: IconButton(
                tooltip: (_localIsSaved ?? widget.isSaved)
                    ? 'Хадгалснаас хасах'
                    : 'Хадгалсан заруудад нэмэх',
                onPressed: _toggle,
                style: IconButton.styleFrom(
                  foregroundColor: (_localIsSaved ?? widget.isSaved)
                      ? appAccentColor
                      : kDeep,
                  backgroundColor: appSurfaceColor.withValues(alpha: 0.96),
                  minimumSize: const Size(44, 44),
                  maximumSize: const Size(44, 44),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
                icon: Icon(
                  (_localIsSaved ?? widget.isSaved)
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      );
}

class _HomeJobCard extends StatelessWidget {
  const _HomeJobCard({
    required this.width,
    required this.job,
    required this.jobIndex,
    required this.isSaved,
    required this.accent,
    required this.onOpen,
    required this.onToggleFavorite,
    required this.onAnimationComplete,
    required this.onSaved,
  });

  final double width;
  final Job job;
  final int jobIndex;
  final bool isSaved;
  final Color accent;
  final VoidCallback onOpen;
  final ValueChanged<bool> onToggleFavorite;
  final VoidCallback onAnimationComplete;
  final ValueChanged<BuildContext> onSaved;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        height: 362,
        child: Container(
          decoration: BoxDecoration(
            color: appSurfaceColor,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: app.isDarkMode ? 0.18 : 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(26),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: ValueKey('home-job-card-$jobIndex'),
              onTap: onOpen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    key: ValueKey('home-job-image-$jobIndex'),
                    height: 194,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (job.emoji.startsWith('http'))
                          ClipRect(
                            child: ImageFiltered(
                              imageFilter: ImageFilter.blur(
                                sigmaX: 3.2,
                                sigmaY: 3.2,
                              ),
                              child: Image.network(
                                job.emoji,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    _jobImageFallback(),
                              ),
                            ),
                          )
                        else
                          _jobImageFallback(),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.18),
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.32),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: appSurfaceColor.withValues(alpha: 0.94),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              job.category,
                              style: TextStyle(
                                color: accent,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: _FavoriteHeartButton(
                            key: ValueKey('job-favorite-$jobIndex'),
                            isSaved: isSaved,
                            onToggle: onToggleFavorite,
                            onAnimationComplete: onAnimationComplete,
                            onSaved: onSaved,
                          ),
                        ),
                        Positioned(
                          left: 14,
                          bottom: 12,
                          child: Row(
                            children: [
                              const Icon(
                                Icons.auto_awesome_rounded,
                                color: Colors.white,
                                size: 15,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'ШИНЭ БОЛОМЖ',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.96),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 13),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appTextColor,
                              fontSize: 15,
                              height: 1.16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.business_rounded,
                                size: 15,
                                color: appMutedTextColor,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  job.company,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: appMutedTextColor,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 9),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.09),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.payments_rounded,
                                  size: 15,
                                  color: accent,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  job.pay,
                                  style: TextStyle(
                                    color: accent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          SizedBox(
                            height: 38,
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: accent,
                                padding: EdgeInsets.zero,
                                side: BorderSide(
                                  color: accent.withValues(alpha: 0.3),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                              onPressed: onOpen,
                              icon: const Icon(
                                Icons.arrow_outward_rounded,
                                size: 15,
                              ),
                              label: const Text(
                                'Дэлгэрэнгүй',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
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
        ),
      );

  Widget _jobImageFallback() => DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              accent.withValues(alpha: 0.32),
              const Color(0xFF49C7D2).withValues(alpha: 0.24),
              const Color(0xFF9170E8).withValues(alpha: 0.24),
            ],
          ),
        ),
        child: const Center(
          child:
              Icon(Icons.work_outline_rounded, size: 48, color: Colors.white),
        ),
      );
}

class _HeartBurstPainter extends CustomPainter {
  const _HeartBurstPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final center = size.center(Offset.zero);
    final distance = 4 + progress * 22;
    final radius = 3.2 * (1 - progress);
    final paint = Paint()..color = kPri.withValues(alpha: 1 - progress);
    for (var index = 0; index < 8; index++) {
      final angle = index * math.pi / 4;
      final point = center +
          Offset(math.cos(angle) * distance, math.sin(angle) * distance);
      canvas.drawCircle(point, radius, paint);
    }
  }

  @override
  bool shouldRepaint(_HeartBurstPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _HomeGleam extends StatelessWidget {
  const _HomeGleam({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 2400),
        curve: Curves.easeInOutCubic,
        builder: (context, progress, _) => Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  key: const ValueKey('home-3d-depth-background'),
                  painter: _DepthBackgroundPainter(
                    progress: progress,
                    isDark: app.isDarkMode,
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _GleamPainter(progress)),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: _AnimatedBackgroundHologram(isDark: app.isDarkMode),
              ),
            ),
            child,
          ],
        ),
      );
}

class _AnimatedBackgroundHologram extends StatefulWidget {
  const _AnimatedBackgroundHologram({required this.isDark});

  final bool isDark;

  @override
  State<_AnimatedBackgroundHologram> createState() =>
      _AnimatedBackgroundHologramState();
}

class _AnimatedBackgroundHologramState
    extends State<_AnimatedBackgroundHologram>
    with SingleTickerProviderStateMixin {
  late final _rotation = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  )..repeat();

  @override
  void dispose() {
    _rotation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _rotation,
        builder: (context, _) => CustomPaint(
          key: const ValueKey('home-background-hologram'),
          painter: _HologramPainter(
            progress: _rotation.value,
            isDark: widget.isDark,
          ),
          child: const SizedBox.expand(),
        ),
      );
}

class _HologramPainter extends CustomPainter {
  const _HologramPainter({
    required this.progress,
    required this.isDark,
  });

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final x = -42 + (size.width + 84) * progress;
    final y = size.height * (0.16 + 0.07 * math.sin(progress * math.pi * 2));
    final orbitAngle = progress * math.pi * 2;
    final glow = isDark ? const Color(0xFF8BE7FF) : const Color(0xFF39B9E8);
    final violet = isDark ? const Color(0xFFD8A8FF) : const Color(0xFF9974F5);
    final core = isDark ? const Color(0xFF172D65) : const Color(0xFF3454A4);
    const orbitBounds = Rect.fromLTRB(-32, -12, 32, 12);

    canvas.save();
    canvas.translate(x, y);
    canvas.drawOval(
      const Rect.fromLTRB(-23, 15, 23, 21),
      Paint()
        ..color = Colors.black.withValues(alpha: isDark ? 0.16 : 0.08)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );

    canvas.save();
    canvas.rotate(orbitAngle);
    final orbitPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          glow.withValues(alpha: 0.18),
          glow.withValues(alpha: 0.82),
          violet.withValues(alpha: 0.72),
        ],
      ).createShader(orbitBounds)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7;
    canvas.drawArc(orbitBounds, math.pi, math.pi, false, orbitPaint);
    canvas.drawCircle(
      Offset(28 * math.cos(orbitAngle), 9 * math.sin(orbitAngle)),
      2.4,
      Paint()..color = glow,
    );
    canvas.restore();

    canvas.drawCircle(
      Offset.zero,
      15,
      Paint()
        ..color = glow.withValues(alpha: 0.14)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawCircle(
      Offset.zero,
      12,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.42, -0.58),
          colors: [
            Colors.white.withValues(alpha: 0.95),
            glow,
            core,
            violet.withValues(alpha: 0.92),
          ],
          stops: const [0, 0.2, 0.72, 1],
        ).createShader(const Rect.fromLTRB(-13, -13, 13, 13)),
    );

    canvas.save();
    canvas.rotate(-orbitAngle * 0.55);
    final crystal = Path()
      ..moveTo(0, -9)
      ..lineTo(7, -4)
      ..lineTo(6, 5)
      ..lineTo(0, 9)
      ..lineTo(-7, 4)
      ..lineTo(-6, -5)
      ..close();
    canvas.drawPath(
      crystal,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [glow, core, violet],
        ).createShader(const Rect.fromLTRB(-8, -10, 8, 10)),
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, -9)
        ..lineTo(1, 0)
        ..lineTo(-6, -5)
        ..close(),
      Paint()..color = Colors.white.withValues(alpha: 0.38),
    );
    canvas.drawPath(
      crystal,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.58)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7,
    );
    canvas.restore();

    canvas.save();
    canvas.rotate(orbitAngle);
    canvas.drawArc(orbitBounds, 0, math.pi, false, orbitPaint);
    canvas.drawCircle(
      Offset(-28 * math.cos(orbitAngle), -9 * math.sin(orbitAngle)),
      1.7,
      Paint()..color = violet,
    );
    canvas.restore();

    final sparklePaint = Paint()..color = glow.withValues(alpha: 0.8);
    canvas.drawCircle(
      Offset(22 * math.cos(orbitAngle * 1.3), -20),
      1.1,
      sparklePaint,
    );
    canvas.drawCircle(
      Offset(-22, 16 * math.sin(orbitAngle * 0.8)),
      0.9,
      Paint()..color = violet.withValues(alpha: 0.72),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_HologramPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isDark != isDark;
}

class _HomeHeroDecoration extends StatefulWidget {
  const _HomeHeroDecoration({
    required this.child,
    required this.isDark,
  });

  final Widget child;
  final bool isDark;

  @override
  State<_HomeHeroDecoration> createState() => _HomeHeroDecorationState();
}

class _HomeHeroDecorationState extends State<_HomeHeroDecoration>
    with SingleTickerProviderStateMixin {
  static const _handleSize = Size(84, 56);
  final _studyObjectPosition = ValueNotifier<Offset>(const Offset(0.96, 0.88));
  late final AnimationController _floatController;
  int? _activePointer;
  Offset _grabOffset = Offset.zero;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _studyObjectPosition.dispose();
    super.dispose();
  }

  void _startDragging(PointerDownEvent event) {
    final box = context.findRenderObject()! as RenderBox;
    final maxLeft = math.max(0.0, box.size.width - _handleSize.width);
    final maxTop = math.max(0.0, box.size.height - _handleSize.height);
    final topLeft = Offset(
      _studyObjectPosition.value.dx * maxLeft,
      _studyObjectPosition.value.dy * maxTop,
    );
    final localPosition = box.globalToLocal(event.position);
    if (localPosition.dx < topLeft.dx ||
        localPosition.dx > topLeft.dx + _handleSize.width ||
        localPosition.dy < topLeft.dy ||
        localPosition.dy > topLeft.dy + _handleSize.height) {
      return;
    }
    _activePointer = event.pointer;
    _grabOffset = localPosition - topLeft;
  }

  void _dragObject(PointerMoveEvent event) {
    if (_activePointer != event.pointer) return;
    final box = context.findRenderObject()! as RenderBox;
    final maxLeft = math.max(0.0, box.size.width - _handleSize.width);
    final maxTop = math.max(0.0, box.size.height - _handleSize.height);
    final localPosition = box.globalToLocal(event.position);
    final left = (localPosition.dx - _grabOffset.dx).clamp(0.0, maxLeft);
    final top = (localPosition.dy - _grabOffset.dy).clamp(0.0, maxTop);
    _studyObjectPosition.value = Offset(
      maxLeft == 0 ? 0 : left / maxLeft,
      maxTop == 0 ? 0 : top / maxTop,
    );
  }

  void _stopDragging(PointerEvent event) {
    if (_activePointer == event.pointer) _activePointer = null;
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _floatController,
        builder: (context, _) => ValueListenableBuilder<Offset>(
          valueListenable: _studyObjectPosition,
          builder: (context, position, _) => Listener(
            key: const ValueKey('home-study-object-drag-listener'),
            behavior: HitTestBehavior.translucent,
            onPointerDown: _startDragging,
            onPointerMove: _dragObject,
            onPointerUp: _stopDragging,
            onPointerCancel: _stopDragging,
            child: KeyedSubtree(
              key: const ValueKey('home-study-object-layer'),
              child: CustomPaint(
                key: ValueKey(
                  'home-study-position-${position.dx.toStringAsFixed(3)}-'
                  '${position.dy.toStringAsFixed(3)}',
                ),
                painter: _HeroStudyObjectPainter(
                  isDark: widget.isDark,
                  progress: _floatController.value,
                  position: position,
                ),
                child: widget.child,
              ),
            ),
          ),
        ),
      );
}

class _DepthBackgroundPainter extends CustomPainter {
  const _DepthBackgroundPainter({
    required this.progress,
    required this.isDark,
  });

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final background = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? const [
              Color(0xFF1B111A),
              Color(0xFF302039),
              Color(0xFF19303D),
              Color(0xFF35202C),
              Color(0xFF1B111A),
            ]
          : const [
              Color(0xFFFFF0F6),
              Color(0xFFF4E8FF),
              Color(0xFFE8F6FF),
              Color(0xFFFFEFE7),
              Color(0xFFFFF4F8),
            ],
      stops: const [0, 0.25, 0.52, 0.78, 1],
    );
    canvas.drawRect(bounds, Paint()..shader = background.createShader(bounds));

    void sphere(
      Offset origin,
      double radius,
      double phase,
      Color primary,
      Color secondary,
    ) {
      final drift = (1 - progress) * 18;
      final center = origin + Offset(-drift * phase, drift * (1 - phase));
      canvas.drawCircle(
        center.translate(0, radius * 0.18),
        radius * 0.92,
        Paint()
          ..color = primary.withValues(alpha: isDark ? 0.16 : 0.10)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.22),
      );
      final shader = RadialGradient(
        center: const Alignment(-0.38, -0.46),
        radius: 0.92,
        colors: [
          Colors.white.withValues(alpha: isDark ? 0.42 : 0.72),
          primary.withValues(alpha: isDark ? 0.34 : 0.30),
          secondary.withValues(alpha: isDark ? 0.22 : 0.18),
          secondary.withValues(alpha: 0),
        ],
        stops: const [0, 0.28, 0.68, 1],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, Paint()..shader = shader);
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = primary.withValues(alpha: isDark ? 0.27 : 0.20)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.15,
      );
    }

    sphere(
      Offset(size.width * 0.98, size.height * 0.23),
      size.width * 0.22,
      0.35,
      const Color(0xFFE45D9A),
      const Color(0xFF9B6DDE),
    );
    sphere(
      Offset(size.width * 0.02, size.height * 0.56),
      size.width * 0.16,
      0.8,
      const Color(0xFF36BFC7),
      const Color(0xFF8DD9F4),
    );
    sphere(
      Offset(size.width * 0.95, size.height * 0.91),
      size.width * 0.27,
      0.6,
      const Color(0xFF8D6DE0),
      const Color(0xFFDF85B6),
    );
  }

  @override
  bool shouldRepaint(_DepthBackgroundPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isDark != isDark;
}

class _HeroStudyObjectPainter extends CustomPainter {
  const _HeroStudyObjectPainter({
    required this.isDark,
    required this.progress,
    required this.position,
  });

  final bool isDark;
  final double progress;
  final Offset position;

  @override
  void paint(Canvas canvas, Size size) {
    const handleSize = Size(84, 56);
    final center = Offset(
      position.dx * math.max(0, size.width - handleSize.width) +
          handleSize.width / 2,
      position.dy * math.max(0, size.height - handleSize.height) +
          handleSize.height / 2,
    );
    final float = Offset(
      math.sin(progress * math.pi * 2) * 3,
      math.cos(progress * math.pi * 2) * 4,
    );

    canvas.save();
    canvas.translate(center.dx + float.dx, center.dy + float.dy);
    canvas.rotate(math.sin(progress * math.pi * 2) * 0.035);

    final shadowColor = Colors.black.withValues(alpha: isDark ? 0.22 : 0.15);
    canvas.drawOval(
      const Rect.fromLTRB(-36, 12, 38, 27),
      Paint()
        ..color = shadowColor
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    final leftPage = Path()
      ..moveTo(0, -13)
      ..quadraticBezierTo(-20, -20, -36, -12)
      ..lineTo(-34, 13)
      ..quadraticBezierTo(-16, 8, 0, 20)
      ..close();
    final rightPage = Path()
      ..moveTo(0, -13)
      ..quadraticBezierTo(20, -20, 36, -12)
      ..lineTo(34, 13)
      ..quadraticBezierTo(16, 8, 0, 20)
      ..close();
    final pageFill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? const [Color(0x66F2D8E0), Color(0x337F4055)]
            : const [Color(0x66FFFFFF), Color(0x44E7A8BA)],
      ).createShader(const Rect.fromLTRB(-38, -22, 38, 22));
    canvas.drawPath(leftPage, pageFill);
    canvas.drawPath(rightPage, pageFill);
    canvas.drawPath(
      leftPage,
      Paint()
        ..color = Colors.white.withValues(alpha: isDark ? 0.30 : 0.42)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    canvas.drawPath(
      rightPage,
      Paint()
        ..color = Colors.white.withValues(alpha: isDark ? 0.30 : 0.42)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    final ink = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.19 : 0.26)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
    for (var index = 0; index < 3; index++) {
      final y = -7.0 + index * 6;
      canvas.drawLine(Offset(-27, y), Offset(-8, y + 3), ink);
      canvas.drawLine(Offset(8, y + 3), Offset(27, y), ink);
    }
    canvas.drawLine(
      const Offset(0, -13),
      const Offset(0, 20),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.42)
        ..strokeWidth = 1.5,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_HeroStudyObjectPainter oldDelegate) =>
      oldDelegate.isDark != isDark ||
      oldDelegate.progress != progress ||
      oldDelegate.position != position;
}

class _GleamPainter extends CustomPainter {
  const _GleamPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final shader = LinearGradient(
      begin: Alignment(-2 + progress * 4, -1),
      end: Alignment(-1 + progress * 4, 1),
      colors: [
        Colors.transparent,
        Colors.white.withValues(alpha: 0.025),
        Colors.white.withValues(alpha: 0.10),
        Colors.white.withValues(alpha: 0.025),
        Colors.transparent,
      ],
      stops: const [0, 0.35, 0.5, 0.65, 1],
    ).createShader(bounds);
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = shader
        ..blendMode = BlendMode.screen,
    );
  }

  @override
  bool shouldRepaint(_GleamPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// ===== НҮҮР =====
class HomeTab extends StatefulWidget {
  const HomeTab({
    super.key,
    required this.onOpenTab,
    required this.profileDestinationKey,
  });

  final ValueChanged<int> onOpenTab;
  final GlobalKey profileDestinationKey;

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  Timer? _announcementTimer;
  int _activeAnnouncement = 0;

  @override
  void initState() {
    super.initState();
    _startAnnouncementTimer();
  }

  void _startAnnouncementTimer() {
    _announcementTimer?.cancel();
    _announcementTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() {
        _activeAnnouncement =
            (_activeAnnouncement + 1) % _homeAnnouncements.length;
      });
    });
  }

  @override
  void dispose() {
    _announcementTimer?.cancel();
    super.dispose();
  }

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
                                color: kPri,
                                shape: BoxShape.circle,
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/mandakh_logo_white.png',
                                  key:
                                      const ValueKey('mandakh-white-logo-home'),
                                  fit: BoxFit.contain,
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
                                onTap: () => widget.onOpenTab(4),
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
                            Row(
                              children: [
                                Expanded(child: title('Ажил, дадлагын зар 💼')),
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
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 38,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _homeJobFilters.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 8),
                                itemBuilder: (context, index) {
                                  final filter = _homeJobFilters[index];
                                  final selected = app.homeJobFilter == filter;
                                  final filterAccent =
                                      _jobAccent(filter, app.isDarkMode);
                                  return ChoiceChip(
                                    key: ValueKey('home-job-filter-$filter'),
                                    label: Text(filter),
                                    selected: selected,
                                    showCheckmark: false,
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: filterAccent.withValues(
                                      alpha: 0.1,
                                    ),
                                    selectedColor: filterAccent,
                                    side: BorderSide(
                                      color: filterAccent.withValues(
                                        alpha: selected ? 0.8 : 0.24,
                                      ),
                                    ),
                                    labelStyle: TextStyle(
                                      color: selected
                                          ? Colors.white
                                          : filterAccent,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    onSelected: (_) {
                                      app.homeJobFilter = filter;
                                      app.change();
                                    },
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final cardWidth = math.min(
                                    360.0, constraints.maxWidth * 0.86);
                                return SizedBox(
                                  height: 362,
                                  child: ListView.separated(
                                    key: const ValueKey('home-jobs-carousel'),
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.only(right: 8),
                                    itemCount: visibleJobs.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(width: 14),
                                    itemBuilder: (context, index) {
                                      final job = visibleJobs[index];
                                      final jobIndex = jobs.indexOf(job);
                                      return _HomeJobCard(
                                        width: cardWidth,
                                        job: job,
                                        jobIndex: jobIndex,
                                        isSaved: app.saved.contains(jobIndex),
                                        accent: _jobAccent(
                                          job.category,
                                          app.isDarkMode,
                                        ),
                                        onOpen: () => _showJobDetails(c, job),
                                        onToggleFavorite: (saving) {
                                          if (saving) {
                                            app.saved.add(jobIndex);
                                          } else {
                                            app.saved.remove(jobIndex);
                                          }
                                          ScaffoldMessenger.of(c).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                saving
                                                    ? 'Профайлын хадгалсан заруудад нэмлээ'
                                                    : 'Хадгалсан зараас хаслаа',
                                              ),
                                              duration: const Duration(
                                                milliseconds: 1300,
                                              ),
                                            ),
                                          );
                                        },
                                        onAnimationComplete: app.change,
                                        onSaved: (buttonContext) =>
                                            _flyFavoriteToProfile(
                                          c,
                                          buttonContext,
                                          widget.profileDestinationKey,
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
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
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: appAccentColor.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: appAccentColor.withValues(alpha: 0.16),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.auto_awesome_rounded,
                                    size: 12,
                                    color: appAccentColor,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    'ЖИШЭЭ',
                                    style: TextStyle(
                                      color: appAccentColor,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: SizedBox(
                          height: 112,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 900),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (transitionChild, animation) {
                              final childKey = transitionChild.key;
                              final pageIndex = childKey is ValueKey<int>
                                  ? childKey.value
                                  : -1;
                              final isLeaving =
                                  animation.status == AnimationStatus.reverse;
                              return AnimatedBuilder(
                                animation: animation,
                                child: transitionChild,
                                builder: (context, animatedChild) {
                                  final progress =
                                      Curves.easeInOutCubic.transform(
                                    animation.value,
                                  );
                                  final remaining = 1 - progress;
                                  final rotation =
                                      (isLeaving ? 1 : -1) * 0.78 * remaining;
                                  final slide =
                                      (isLeaving ? -1 : 1) * 46 * remaining;
                                  return Opacity(
                                    opacity: progress,
                                    child: Transform.translate(
                                      offset: Offset(slide, 2 * remaining),
                                      child: Transform(
                                        key: ValueKey(
                                          'home-announcement-page-turn-$pageIndex',
                                        ),
                                        alignment: Alignment.centerLeft,
                                        transform: Matrix4.identity()
                                          ..setEntry(3, 2, 0.0016)
                                          ..rotateY(rotation),
                                        child: animatedChild,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: _HomeAnnouncementCard(
                              key: ValueKey<int>(_activeAnnouncement),
                              index: _activeAnnouncement,
                              icon: _homeAnnouncements[_activeAnnouncement].$1,
                              title: _homeAnnouncements[_activeAnnouncement].$2,
                              subtitle:
                                  _homeAnnouncements[_activeAnnouncement].$3,
                              onTap: () => _showHomeInfo(
                                c,
                                _homeAnnouncements[_activeAnnouncement].$2,
                                '${_homeAnnouncements[_activeAnnouncement].$3}\n\n'
                                'Сургалтын албаны жишээ мэдээлэл.',
                              ),
                            ),
                          ),
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -24),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 4,
                            right: 4,
                            top: 2,
                            bottom: 8,
                          ),
                          child: Row(
                            children: [
                              for (var index = 0;
                                  index < _homeAnnouncements.length;
                                  index++)
                                Padding(
                                  key: ValueKey(
                                    'home-announcement-dot-$index',
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 6,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 280),
                                    width:
                                        index == _activeAnnouncement ? 22 : 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: index == _activeAnnouncement
                                          ? appAccentColor
                                          : appMutedTextColor.withValues(
                                              alpha: 0.28),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              const Spacer(),
                              Text(
                                '${(_activeAnnouncement + 1).toString().padLeft(2, '0')} / '
                                '${_homeAnnouncements.length.toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  color: appMutedTextColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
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
class BoardTab extends StatefulWidget {
  const BoardTab({super.key});

  @override
  State<BoardTab> createState() => _BoardTabState();
}

class _BoardTabState extends State<BoardTab> {
  String query = '';
  String category = 'Бүгд';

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
                              color: kPri, shape: BoxShape.circle),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/mandakh_logo_white.png',
                              key: const ValueKey('mandakh-white-logo-board'),
                              fit: BoxFit.contain,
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
              for (final p in app.posts.where((p) {
                final matchesQuery = query.isEmpty ||
                    p.text.toLowerCase().contains(query.toLowerCase()) ||
                    p.author.name.toLowerCase().contains(query.toLowerCase());
                final matchesCategory =
                    category == 'Бүгд' || p.category == category;
                return matchesQuery && matchesCategory;
              }))
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: cardBox(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          avatar(p.author, r: 16),
                          const SizedBox(width: 10),
                          Expanded(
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
                                  style: TextStyle(
                                      color: appMutedTextColor, fontSize: 12),
                                ),
                              ],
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
                            onPressed: () {
                              p.likes.contains(app.me)
                                  ? p.likes.remove(app.me)
                                  : p.likes.add(app.me!);
                              app.change();
                            },
                            icon: Icon(
                              p.likes.contains(app.me)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 18,
                              color: appAccentColor,
                            ),
                            label: Text('${p.likes.length}'),
                          ),
                          TextButton.icon(
                            onPressed: () async {
                              final t = await textDialog(
                                c,
                                'Сэтгэгдэл',
                                'Сэтгэгдэл бичих...',
                              );
                              if (t != null && t.isNotEmpty) {
                                p.comments.add((app.me!, t));
                                app.change();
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
                        onPressed: text.text.trim().isEmpty && img == null
                            ? null
                            : () {
                                app.posts.insert(
                                  0,
                                  Post(app.me!, text.text.trim(), img, null,
                                      category),
                                );
                                app.change();
                                Navigator.pop(ctx);
                              },
                        icon: const Icon(Icons.send_rounded, size: 17),
                        label: const Text('Нийтлэх'),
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
