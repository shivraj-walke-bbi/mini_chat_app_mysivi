import 'package:uuid/uuid.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/chat_thread.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_local_datasource.dart';
import '../datasources/chat_remote_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatLocalDataSource local;
  final ChatRemoteDataSource remote;
  final _uuid = const Uuid();

  ChatRepositoryImpl({
    required this.local,
    required this.remote,
  });

  @override
  Future<AppUser> addUser(String name) async {
    final trimmed = name.trim();
    final user = AppUser(
      id: _uuid.v4(),
      name: trimmed.isEmpty ? "User ${DateTime.now().millisecondsSinceEpoch}" : trimmed,
    );
    return local.addUser(user);
  }

  @override
  Future<List<AppUser>> getUsers() async => local.getUsers();

  @override
  Future<List<ChatMessage>> getMessages(String userId) async =>
      local.getMessages(userId);

  @override
  Future<void> addMessage(ChatMessage message) async {
    local.addMessage(message);
  }

  @override
  Future<String> fetchReceiverText() => remote.fetchReceiverText();

  @override
  Future<List<ChatThread>> getChatHistory() async {
    final users = local.getUsers();
    final all = local.getAllMessages();

    final threads = <ChatThread>[];
    for (final u in users) {
      final msgs = all[u.id] ?? const [];
      if (msgs.isEmpty) continue;
      final last = msgs.last;
      threads.add(
        ChatThread(
          user: u,
          lastMessage: last.text,
          lastTime: last.time,
        ),
      );
    }

    threads.sort((a, b) => b.lastTime.compareTo(a.lastTime));
    return threads;
  }
}
