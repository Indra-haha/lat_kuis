/// Model pengguna hasil login.
class User {
  const User({
    required this.id,
    required this.username,
    required this.name,
    required this.password,
  });

  final int id;
  final String username;
  final String name;
  final String password;

  /// Memeriksa username dan password sekaligus.
  bool matches(String username, String password) =>
      this.username == username.trim() && this.password == password;
}

