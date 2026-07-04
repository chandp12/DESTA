class UserProfile {
  UserProfile({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;
}

class AuthService {
  AuthService._internal();

  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  final List<UserProfile> _users = [
    UserProfile(
      name: 'Coffee Manager',
      email: 'admin@coffeeshop.com',
      password: '123456',
    ),
  ];

  UserProfile? _currentUser;

  UserProfile? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  Future<bool> login(String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final user = _users.where((item) => item.email == email).firstOrNull;
    if (user != null && user.password == password) {
      _currentUser = user;
      return true;
    }
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final exists = _users.any((item) => item.email == email);
    if (exists) {
      return false;
    }

    _users.add(UserProfile(name: name, email: email, password: password));
    _currentUser = UserProfile(name: name, email: email, password: password);
    return true;
  }

  Future<void> logout() async {
    _currentUser = null;
  }
}

extension FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
