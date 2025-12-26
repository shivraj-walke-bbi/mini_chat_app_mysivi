import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/entities/chat_thread.dart';
import '../../domain/usecases/add_user.dart';
import '../../domain/usecases/get_chat_history.dart';
import '../../domain/usecases/get_users.dart';

enum HomeTopTab { users, history }

class HomeState {
  final HomeTopTab tab;
  final List<AppUser> users;
  final List<ChatThread> threads;
  final bool loading;

  const HomeState({
    required this.tab,
    required this.users,
    required this.threads,
    required this.loading,
  });

  factory HomeState.initial() => const HomeState(
        tab: HomeTopTab.users,
        users: [],
        threads: [],
        loading: true,
      );

  HomeState copyWith({
    HomeTopTab? tab,
    List<AppUser>? users,
    List<ChatThread>? threads,
    bool? loading,
  }) {
    return HomeState(
      tab: tab ?? this.tab,
      users: users ?? this.users,
      threads: threads ?? this.threads,
      loading: loading ?? this.loading,
    );
  }
}

class HomeController extends StateNotifier<HomeState> {
  final GetUsers getUsers;
  final AddUser addUser;
  final GetChatHistory getChatHistory;

  HomeController({
    required this.getUsers,
    required this.addUser,
    required this.getChatHistory,
  }) : super(HomeState.initial());

  Future<void> init() async {
    await refreshAll();
  }

  Future<void> refreshAll() async {
    state = state.copyWith(loading: true);
    final users = await getUsers();
    final threads = await getChatHistory();
    state = state.copyWith(users: users, threads: threads, loading: false);
  }

  void setTab(HomeTopTab tab) {
    state = state.copyWith(tab: tab);
  }

  Future<AppUser> addNewUser(String name) async {
    final user = await addUser(name);
    await refreshAll();
    return user;
  }

  Future<void> refreshHistoryOnly() async {
    final threads = await getChatHistory();
    state = state.copyWith(threads: threads);
  }
}
