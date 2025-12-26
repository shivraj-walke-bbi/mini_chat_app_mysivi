import 'app_user.dart';

class ChatThread {
  final AppUser user;
  final String lastMessage;
  final DateTime lastTime;

  const ChatThread({
    required this.user,
    required this.lastMessage,
    required this.lastTime,
  });
}
