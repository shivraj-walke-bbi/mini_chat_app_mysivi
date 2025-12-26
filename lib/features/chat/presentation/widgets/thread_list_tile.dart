import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/chat_thread.dart';

class ThreadListTile extends StatelessWidget {
  final ChatThread thread;
  final VoidCallback onTap;

  const ThreadListTile({
    super.key,
    required this.thread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final timeText = DateFormat('h:mm a').format(thread.lastTime);

    return ListTile(
      leading: CircleAvatar(child: Text(thread.user.initial)),
      title: Text(thread.user.name),
      subtitle: Text(
        thread.lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(timeText),
      onTap: onTap,
    );
  }
}
