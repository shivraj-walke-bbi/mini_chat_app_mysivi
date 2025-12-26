import 'package:flutter/material.dart';
import '../../domain/entities/app_user.dart';

class UserListTile extends StatelessWidget {
  final AppUser user;
  final VoidCallback onTap;

  const UserListTile({
    super.key,
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text(user.initial)),
      title: Text(user.name),
      subtitle: const Text("Tap to chat"),
      onTap: onTap,
    );
  }
}
