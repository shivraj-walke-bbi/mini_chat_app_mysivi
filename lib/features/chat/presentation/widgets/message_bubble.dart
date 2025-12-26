import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final String timeText;
  final bool isSender;
  final String senderInitial;
  final String receiverInitial;

  const MessageBubble({
    super.key,
    required this.text,
    required this.timeText,
    required this.isSender,
    required this.senderInitial,
    required this.receiverInitial,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final alignment = isSender ? Alignment.centerRight : Alignment.centerLeft;
    final bubbleColor = isSender ? cs.primary : cs.surfaceContainerHighest;
    final textColor = isSender ? cs.onPrimary : cs.onSurface;

    final avatarText = isSender ? senderInitial : receiverInitial;

    final radius = BorderRadius.only(
      topLeft: const Radius.circular(16),
      topRight: const Radius.circular(16),
      bottomLeft: Radius.circular(isSender ? 16 : 4),
      bottomRight: Radius.circular(isSender ? 4 : 16),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Align(
        alignment: alignment,
        child: Row(
          mainAxisAlignment: isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!isSender) ...[
              CircleAvatar(radius: 14, child: Text(avatarText)),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: bubbleColor,
                  borderRadius: radius,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(text, style: TextStyle(color: textColor)),
                    const SizedBox(height: 4),
                    Text(
                      timeText,
                      style: TextStyle(
                        fontSize: 11,
                        color: isSender ? textColor.withOpacity(0.8) : cs.onSurfaceVariant,
                      ),
                    )
                  ],
                ),
              ),
            ),
            if (isSender) ...[
              const SizedBox(width: 8),
              CircleAvatar(radius: 14, child: Text(avatarText)),
            ],
          ],
        ),
      ),
    );
  }
}
