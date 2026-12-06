import 'dart:async';

import 'package:flutter/material.dart';
import 'models.dart';

class ChatPage extends StatefulWidget {
  final User other;
  const ChatPage(this.other, {super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _textController = TextEditingController();
  final _messagesController = ScrollController();
  Timer? _pollTimer;
  String? _error;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _refreshMessages();
    _pollTimer = Timer.periodic(
      const Duration(seconds: 2),
      (_) => _refreshMessages(),
    );
  }

  Future<void> _refreshMessages() async {
    final previousCount = app.chats[widget.other.code]?.length ?? 0;
    try {
      await app.loadMessages(widget.other, force: true);
      final currentCount = app.chats[widget.other.code]?.length ?? 0;
      if (currentCount > previousCount) _scrollToLatest();
      if (mounted && _error != null) setState(() => _error = null);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  void _scrollToLatest() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_messagesController.hasClients) return;
      _messagesController.animateTo(
        _messagesController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _sendMessage() async {
    final message = _textController.text.trim();
    if (message.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await app.sendMessage(widget.other, message);
      _textController.clear();
      _scrollToLatest();
      if (mounted) setState(() => _error = null);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _textController.dispose();
    _messagesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: app,
        builder: (context, _) {
          final messages = app.chats[widget.other.code] ?? [];
          return Scaffold(
            appBar: AppBar(
              title: Row(
                children: [
                  avatar(widget.other, r: 16, showOnline: true),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.other.name),
                      Text(
                        widget.other.isOnline == true
                            ? 'Идэвхтэй'
                            : widget.other.isOnline == false
                                ? 'Идэвхгүй'
                                : 'Төлөв шалгаж байна',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            body: Column(
              children: [
                if (_error != null)
                  MaterialBanner(
                    content: Text(_error!),
                    actions: [
                      TextButton(
                        onPressed: _refreshMessages,
                        child: const Text('Дахин'),
                      ),
                    ],
                  ),
                Expanded(
                  child: messages.isEmpty
                      ? const Center(child: Text('Эхний мессежээ бичээрэй'))
                      : ListView(
                          controller: _messagesController,
                          padding: const EdgeInsets.all(14),
                          children: [
                            for (final message in messages)
                              Align(
                                alignment: message.mine
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  constraints: BoxConstraints(
                                    maxWidth:
                                        MediaQuery.of(context).size.width * .75,
                                  ),
                                  decoration: BoxDecoration(
                                    color: message.mine ? kPri : Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: message.mine
                                        ? null
                                        : Border.all(
                                            color: const Color(0xFFF0D5DC),
                                          ),
                                  ),
                                  child: Text(
                                    message.text,
                                    style: TextStyle(
                                      color: message.mine
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            decoration: InputDecoration(
                              hintText: 'Мессеж бичих...',
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          style: IconButton.styleFrom(backgroundColor: kDark),
                          onPressed: _sending ? null : _sendMessage,
                          icon: _sending
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.send),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
}
