import 'dart:async';

import 'package:flutter/material.dart';

import 'models.dart';
import 'student_profile.dart';

class StudentSearchPage extends StatefulWidget {
  const StudentSearchPage({super.key});

  @override
  State<StudentSearchPage> createState() => _StudentSearchPageState();
}

class _StudentSearchPageState extends State<StudentSearchPage> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _query = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(app.searchStudents(''));
    });
  }

  void _search(String value) {
    _query = value.trim();
    _debounce?.cancel();
    if (_query.isEmpty) {
      unawaited(app.searchStudents(''));
    } else if (_query.length < 2) {
      app.clearStudentSearchResults();
    } else {
      final query = _query;
      _debounce = Timer(
        const Duration(milliseconds: 350),
        () => unawaited(app.searchStudents(query)),
      );
    }
    setState(() {});
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'Оюутан хайх',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: TextField(
                  controller: _controller,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  onChanged: _search,
                  decoration: InputDecoration(
                    hintText: 'Нэр эсвэл оюутны код...',
                    prefixIcon: const Icon(Icons.search, color: kPri),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Арилгах',
                            onPressed: () {
                              _controller.clear();
                              _search('');
                            },
                            icon: const Icon(Icons.close),
                          ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(color: kSoft),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(color: kSoft),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(color: kPri, width: 1.5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListenableBuilder(
                  listenable: app,
                  builder: (context, _) {
                    if (app.studentSearchLoading &&
                        app.studentSearchResults.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (app.studentSearchError != null) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.wifi_off, color: kPri, size: 36),
                            const SizedBox(height: 8),
                            Text(
                              'Оюутан хайж чадсангүй\n'
                              '${app.studentSearchError}',
                              textAlign: TextAlign.center,
                            ),
                            TextButton(
                              onPressed: () =>
                                  unawaited(app.searchStudents(_query)),
                              child: const Text('Дахин хайх'),
                            ),
                          ],
                        ),
                      );
                    }
                    if (_query.isNotEmpty && _query.length < 2) {
                      return const Center(
                        child: Text('Дор хаяж 2 тэмдэгт оруулна уу'),
                      );
                    }
                    if (app.studentSearchResults.isEmpty) {
                      return Center(
                        child: Text(
                          _query.isEmpty
                              ? 'Оюутан олдсонгүй'
                              : 'Хайлтад тохирох оюутан олдсонгүй',
                        ),
                      );
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                      itemCount: app.studentSearchResults.length,
                      separatorBuilder: (_, __) =>
                          const Divider(height: 1, indent: 72),
                      itemBuilder: (context, index) {
                        final student = app.studentSearchResults[index];
                        final details = [
                          if (student.faculty.isNotEmpty) student.faculty,
                          if (student.year > 0) '${student.year}-р курс',
                        ].join(' · ');
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          leading: avatar(
                            student,
                            r: 23,
                            showOnline: true,
                          ),
                          title: Text(
                            student.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            details.isEmpty ? student.code : details,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: Colors.black38,
                          ),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StudentProfilePage(user: student),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
}
