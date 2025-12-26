import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/usecases/fetch_receiver_message.dart';
import '../../domain/usecases/send_sender_message.dart';

class ChatState {
  final List<ChatMessage> messages;
  final bool loading;
  final bool fetchingReceiver;

  const ChatState({
    required this.messages,
    required this.loading,
    required this.fetchingReceiver,
  });

  factory ChatState.initial() => const ChatState(
        messages: [],
        loading: true,
        fetchingReceiver: false,
      );

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? loading,
    bool? fetchingReceiver,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      loading: loading ?? this.loading,
      fetchingReceiver: fetchingReceiver ?? this.fetchingReceiver,
    );
  }
}

class ChatController extends StateNotifier<ChatState> {
  final String userId;
  final ChatRepository repo;
  final SendSenderMessage sendSender;
  final FetchReceiverMessage fetchReceiver;

  ChatController({
    required this.userId,
    required this.repo,
    required this.sendSender,
    required this.fetchReceiver,
  }) : super(ChatState.initial());

  Future<void> load() async {
    final msgs = await repo.getMessages(userId);
    state = state.copyWith(messages: msgs, loading: false);
  }

  Future<void> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    await sendSender(userId: userId, text: trimmed);

    final afterSend = await repo.getMessages(userId);
    state = state.copyWith(messages: afterSend);

    state = state.copyWith(fetchingReceiver: true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    await fetchReceiver(userId);
    final afterRecv = await repo.getMessages(userId);
    state = state.copyWith(messages: afterRecv, fetchingReceiver: false);
  }
}
