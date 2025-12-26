import '../entities/app_user.dart';
import '../repositories/chat_repository.dart';

class AddUser {
  final ChatRepository repo;
  AddUser(this.repo);

  Future<AppUser> call(String name) => repo.addUser(name);
}
