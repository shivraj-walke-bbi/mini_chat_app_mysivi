import '../entities/app_user.dart';
import '../entities/chat_message.dart';
import '../entities/chat_thread.dart';

abstract class ChatRepository {
  Future<List<AppUser>> getUsers();
  Future<AppUser> addUser(String name);

  Future<List<ChatMessage>> getMessages(String userId);
  Future<void> addMessage(ChatMessage message);

  Future<String> fetchReceiverText();

  Future<List<ChatThread>> getChatHistory();
}
