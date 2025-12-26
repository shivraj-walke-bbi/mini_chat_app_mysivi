import '../entities/chat_thread.dart';
import '../repositories/chat_repository.dart';

class GetChatHistory {
  final ChatRepository repo;
  GetChatHistory(this.repo);

  Future<List<ChatThread>> call() => repo.getChatHistory();
}
