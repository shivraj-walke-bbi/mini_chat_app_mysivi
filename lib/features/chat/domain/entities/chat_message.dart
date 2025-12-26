enum SenderType { sender, receiver }

class ChatMessage {
  final String id;
  final String userId;
  final String text;
  final DateTime time;
  final SenderType senderType;

  const ChatMessage({
    required this.id,
    required this.userId,
    required this.text,
    required this.time,
    required this.senderType,
  });

  bool get isSender => senderType == SenderType.sender;
}
