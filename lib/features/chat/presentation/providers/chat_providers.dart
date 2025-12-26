import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/chat_local_datasource.dart';
import '../../data/datasources/chat_remote_datasource.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/usecases/add_user.dart';
import '../../domain/usecases/get_users.dart';
import '../../domain/usecases/send_sender_message.dart';
import '../../domain/usecases/fetch_receiver_message.dart';
import '../../domain/usecases/get_chat_history.dart';
import '../controllers/home_controller.dart';
import '../controllers/chat_controller.dart';

final apiClientProvider = Provider((ref) => ApiClient());

final chatLocalDataSourceProvider = Provider((ref) => ChatLocalDataSource());

final chatRemoteDataSourceProvider = Provider((ref) {
  final api = ref.watch(apiClientProvider);
  return ChatRemoteDataSource(api.dio);
});

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(
    local: ref.watch(chatLocalDataSourceProvider),
    remote: ref.watch(chatRemoteDataSourceProvider),
  );
});

final addUserUCProvider = Provider((ref) => AddUser(ref.watch(chatRepositoryProvider)));
final getUsersUCProvider = Provider((ref) => GetUsers(ref.watch(chatRepositoryProvider)));
final sendSenderMessageUCProvider =
    Provider((ref) => SendSenderMessage(ref.watch(chatRepositoryProvider)));
final fetchReceiverMessageUCProvider =
    Provider((ref) => FetchReceiverMessage(ref.watch(chatRepositoryProvider)));
final getChatHistoryUCProvider =
    Provider((ref) => GetChatHistory(ref.watch(chatRepositoryProvider)));

final homeControllerProvider =
    StateNotifierProvider<HomeController, HomeState>((ref) {
  return HomeController(
    getUsers: ref.watch(getUsersUCProvider),
    addUser: ref.watch(addUserUCProvider),
    getChatHistory: ref.watch(getChatHistoryUCProvider),
  )..init();
});

final chatControllerProvider = StateNotifierProviderFamily<ChatController, ChatState, String>(
  (ref, userId) {
    return ChatController(
      userId: userId,
      repo: ref.watch(chatRepositoryProvider),
      sendSender: ref.watch(sendSenderMessageUCProvider),
      fetchReceiver: ref.watch(fetchReceiverMessageUCProvider),
    )..load();
  },
);
