import 'package:uuid/uuid.dart';
import '../entities/chat_message.dart';
import '../repositories/chat_repository.dart';

class FetchReceiverMessage {
  final ChatRepository repo;
  final _uuid = const Uuid();

  FetchReceiverMessage(this.repo);

  Future<ChatMessage> call(String userId) async {
    final text = await repo.fetchReceiverText();
    final msg = ChatMessage(
      id: _uuid.v4(),
      userId: userId,
      text: text,
      time: DateTime.now(),
      senderType: SenderType.receiver,
    );
    await repo.addMessage(msg);
    return msg;
  }
}
