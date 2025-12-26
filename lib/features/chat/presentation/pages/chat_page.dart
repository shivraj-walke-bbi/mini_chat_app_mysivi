import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/app_user.dart';
import '../providers/chat_providers.dart';
import '../widgets/message_bubble.dart';

class ChatPage extends ConsumerStatefulWidget {
  final AppUser user;
  const ChatPage({super.key, required this.user});

  @override
  ConsumerState<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  final TextEditingController _text = TextEditingController();
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatControllerProvider(widget.user.id));
    final controller = ref.read(chatControllerProvider(widget.user.id).notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user.name),
      ),
      body: Column(
        children: [
          Expanded(
            child: state.loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    itemCount: state.messages.length + (state.fetchingReceiver ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (state.fetchingReceiver && index == state.messages.length) {
                        return const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                        );
                      }

                      final msg = state.messages[index];
                      final time = DateFormat('h:mm a').format(msg.time);

                      return MessageBubble(
                        text: msg.text,
                        timeText: time,
                        isSender: msg.isSender,
                        senderInitial: "Y",
                        receiverInitial: widget.user.initial,
                      );
                    },
                  ),
          ),
          _Composer(
            controller: _text,
            onSend: () async {
              final value = _text.text;
              _text.clear();
              await controller.send(value);
              if (!mounted) return;
              await Future<void>.delayed(const Duration(milliseconds: 50));
              if (_scroll.hasClients) {
                _scroll.animateTo(
                  _scroll.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              }
              ref.read(homeControllerProvider.notifier).refreshHistoryOnly();
            },
          ),
        ],
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const _Composer({
    required this.controller,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                decoration: const InputDecoration(
                  hintText: "Message…",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.icon(
              onPressed: onSend,
              icon: const Icon(Icons.send),
              label: const Text("Send"),
            ),
          ],
        ),
      ),
    );
  }
}
