class AdminCreatedUser {
  final String id;
  final String type;
  final String name;
  final String contact;
  final String password;
  final DateTime createdAt;

  const AdminCreatedUser({
    required this.id,
    required this.type,
    required this.name,
    required this.contact,
    required this.password,
    required this.createdAt,
  });
}

class AdminStore {
  AdminStore._();

  static final AdminStore instance = AdminStore._();

  final List<AdminCreatedUser> _users = [];

  List<AdminCreatedUser> get users => List.unmodifiable(_users);

  void addUser(AdminCreatedUser user) {
    _users.add(user);
  }
}
