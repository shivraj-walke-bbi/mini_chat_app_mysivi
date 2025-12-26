import '../../domain/entities/app_user.dart';
import '../../domain/entities/chat_message.dart';

class ChatLocalDataSource {
  final List<AppUser> _users = [];
  final Map<String, List<ChatMessage>> _messagesByUser = {};

  List<AppUser> getUsers() => List.unmodifiable(_users);

  AppUser addUser(AppUser user) {
    _users.insert(0, user);
    _messagesByUser.putIfAbsent(user.id, () => []);
    return user;
  }

  List<ChatMessage> getMessages(String userId) =>
      List.unmodifiable(_messagesByUser[userId] ?? const []);

  void addMessage(ChatMessage message) {
    final list = _messagesByUser.putIfAbsent(message.userId, () => []);
    list.add(message);
  }

  Map<String, List<ChatMessage>> getAllMessages() => _messagesByUser;
}
