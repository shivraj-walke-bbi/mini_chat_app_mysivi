import 'package:uuid/uuid.dart';
import '../entities/chat_message.dart';
import '../repositories/chat_repository.dart';

class SendSenderMessage {
  final ChatRepository repo;
  final _uuid = const Uuid();

  SendSenderMessage(this.repo);

  Future<void> call({
    required String userId,
    required String text,
  }) async {
    final msg = ChatMessage(
      id: _uuid.v4(),
      userId: userId,
      text: text,
      time: DateTime.now(),
      senderType: SenderType.sender,
    );
    await repo.addMessage(msg);
  }
}
