import '../entities/app_user.dart';
import '../repositories/chat_repository.dart';

class GetUsers {
  final ChatRepository repo;
  GetUsers(this.repo);

  Future<List<AppUser>> call() => repo.getUsers();
}
