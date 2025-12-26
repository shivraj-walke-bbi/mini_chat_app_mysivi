import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/home_controller.dart';
import '../providers/chat_providers.dart';
import '../widgets/appbar_switcher.dart';
import '../widgets/user_list_tile.dart';
import '../widgets/thread_list_tile.dart';
import 'chat_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final PageStorageBucket _bucket = PageStorageBucket();

  final PageStorageKey<String> _usersKey = const PageStorageKey("users_list");
  final PageStorageKey<String> _historyKey = const PageStorageKey("history_list");

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeControllerProvider);
    final controller = ref.read(homeControllerProvider.notifier);

    final isUsers = state.tab == HomeTopTab.users;

    return Scaffold(
      floatingActionButton: isUsers
          ? FloatingActionButton(
              onPressed: () async {
                final name = await _showAddUserDialog(context);
                if (name == null) return;
                final user = await controller.addNewUser(name);
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('User added: ${user.name}')),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            floating: true,
            snap: true,
            title: AppBarSwitcher(
              selected: state.tab,
              onChanged: controller.setTab,
            ),
            centerTitle: true,
          ),
        ],
        body: PageStorage(
          bucket: _bucket,
          child: IndexedStack(
            index: isUsers ? 0 : 1,
            children: [
              _UsersListView(
                storageKey: _usersKey,
                loading: state.loading,
                usersCount: state.users.length,
                itemBuilder: (i) {
                  final user = state.users[i];
                  return UserListTile(
                    user: user,
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ChatPage(user: user),
                        ),
                      );
                      await controller.refreshHistoryOnly();
                    },
                  );
                },
              ),
              _HistoryListView(
                storageKey: _historyKey,
                loading: state.loading,
                threadsCount: state.threads.length,
                itemBuilder: (i) {
                  final thread = state.threads[i];
                  return ThreadListTile(
                    thread: thread,
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ChatPage(user: thread.user),
                        ),
                      );
                      await controller.refreshHistoryOnly();
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<String?> _showAddUserDialog(BuildContext context) async {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add User"),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(
            hintText: "Enter name",
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          FilledButton(
            onPressed: () => Navigator.pop(context, ctrl.text),
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}

class _UsersListView extends StatelessWidget {
  final PageStorageKey storageKey;
  final bool loading;
  final int usersCount;
  final Widget Function(int) itemBuilder;

  const _UsersListView({
    required this.storageKey,
    required this.loading,
    required this.usersCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    if (usersCount == 0) {
      return const Center(
        child: Text("No users yet.\nTap + to add."),
      );
    }

    return ListView.separated(
      key: storageKey,
      padding: const EdgeInsets.only(bottom: 90, top: 8),
      itemCount: usersCount,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) => itemBuilder(i),
    );
  }
}

class _HistoryListView extends StatelessWidget {
  final PageStorageKey storageKey;
  final bool loading;
  final int threadsCount;
  final Widget Function(int) itemBuilder;

  const _HistoryListView({
    required this.storageKey,
    required this.loading,
    required this.threadsCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    if (threadsCount == 0) {
      return const Center(
        child: Text("No chat history yet."),
      );
    }

    return ListView.separated(
      key: storageKey,
      padding: const EdgeInsets.only(bottom: 16, top: 8),
      itemCount: threadsCount,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) => itemBuilder(i),
    );
  }
}
