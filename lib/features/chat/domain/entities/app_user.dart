class AppUser {
  final String id;
  final String name;

  const AppUser({
    required this.id,
    required this.name,
  });

  String get initial => name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
}
