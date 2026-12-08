import 'dart:async';

import 'package:flutter/material.dart';
import 'models.dart';

class NotificationsPage extends StatelessWidget {
  final Future<void> Function(AppNotification notification) onOpenNotification;

  const NotificationsPage({super.key, required this.onOpenNotification});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: NotificationsTab(onOpenNotification: onOpenNotification),
      );
}

class NotificationsTab extends StatefulWidget {
  final Future<void> Function(AppNotification notification) onOpenNotification;

  const NotificationsTab({super.key, required this.onOpenNotification});

  @override
  State<NotificationsTab> createState() => _NotificationsTabState();
}

class _NotificationsTabState extends State<NotificationsTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_loadAndMarkRead());
    });
  }

  Future<void> _loadAndMarkRead() async {
    await app.loadNotifications(force: true);
    if (!mounted || app.notificationsError != null) return;
    try {
      await app.markNotificationsRead();
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.toString())),
        );
      }
    }
  }

  User _actor(AppNotification notification) {
    final user = app.users.putIfAbsent(
      notification.actorCode,
      () => User(notification.actorName, notification.actorCode, '', '', 1),
    );
    user
      ..name = notification.actorName
      ..imageUrl = notification.actorImage;
    return user;
  }

  String _timeAgo(DateTime? timestamp) {
    if (timestamp == null) return '';
    final elapsed = DateTime.now().difference(timestamp.toLocal());
    if (elapsed.inSeconds < 60) return 'Одоо';
    if (elapsed.inMinutes < 60) return '${elapsed.inMinutes} мин';
    if (elapsed.inHours < 24) return '${elapsed.inHours} цаг';
    if (elapsed.inDays < 7) return '${elapsed.inDays} өдөр';
    return '${timestamp.month}/${timestamp.day}';
  }

  Future<void> _openNotification(AppNotification notification) async {
    try {
      await app.markNotificationsRead();
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.toString())),
        );
      }
    }
    if (!mounted) return;
    Navigator.of(context).pop();
    await widget.onOpenNotification(notification);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: app,
        builder: (context, _) => SafeArea(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                padding: const EdgeInsets.all(18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [kInk, kPri],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(26)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Буцах',
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Мэдэгдэл',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Чат, лайк, сэтгэгдлээ эндээс хараарай',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    if (app.unreadNotificationCount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          '${app.unreadNotificationCount} шинэ',
                          style: const TextStyle(
                            color: kPri,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: app.notificationsLoading && app.notifications.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : app.notificationsError != null
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Мэдэгдлийг ачаалж чадсангүй\n'
                                  '${app.notificationsError}',
                                  textAlign: TextAlign.center,
                                ),
                                TextButton(
                                  onPressed: () =>
                                      unawaited(_loadAndMarkRead()),
                                  child: const Text('Дахин оролдох'),
                                ),
                              ],
                            ),
                          )
                        : app.notifications.isEmpty
                            ? const Center(
                                child: Text('Одоогоор мэдэгдэл алга'),
                              )
                            : ListView.builder(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 0, 16, 24),
                                itemCount: app.notifications.length,
                                itemBuilder: (context, index) {
                                  final notification = app.notifications[index];
                                  final icon = switch (notification.kind) {
                                    'message' => Icons.chat_bubble_outline,
                                    'like' => Icons.favorite_border,
                                    'comment' => Icons.mode_comment_outlined,
                                    _ => Icons.notifications_none,
                                  };
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    decoration: cardBox(),
                                    child: ListTile(
                                      onTap: () =>
                                          _openNotification(notification),
                                      leading: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          avatar(
                                            _actor(notification),
                                            r: 23,
                                            showOnline: true,
                                          ),
                                          Positioned(
                                            right: -3,
                                            bottom: -3,
                                            child: Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                color: notification.kind ==
                                                        'like'
                                                    ? const Color(0xFFE94057)
                                                    : kPri,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 2,
                                                ),
                                              ),
                                              child: Icon(
                                                icon,
                                                size: 11,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      title: Text(
                                        notification.actorName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(notification.text),
                                          if (notification.createdAt != null)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 3),
                                              child: Text(
                                                _timeAgo(
                                                  notification.createdAt,
                                                ),
                                                style: const TextStyle(
                                                  color: Colors.black45,
                                                  fontSize: 11,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      trailing: notification.postImage == null
                                          ? notification.isRead
                                              ? null
                                              : const Icon(
                                                  Icons.circle,
                                                  size: 10,
                                                  color: kAcc,
                                                )
                                          : ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: Image.network(
                                                notification.postImage!,
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, __, ___) =>
                                                    const Icon(
                                                  Icons.image_not_supported,
                                                  color: kPri,
                                                ),
                                              ),
                                            ),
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
