import 'package:shared_preferences/shared_preferences.dart';

class DemoUser {
  const DemoUser({required this.name, required this.email});

  final String name;
  final String email;
}

class DemoAuthService {
  static const _nameKey = 'revisa.demo_user_name';
  static const _emailKey = 'revisa.demo_user_email';

  Future<DemoUser?> getCurrentUser() async {
    final preferences = await SharedPreferences.getInstance();
    final name = preferences.getString(_nameKey);
    final email = preferences.getString(_emailKey);
    if (name == null || email == null) return null;
    return DemoUser(name: name, email: email);
  }

  Future<DemoUser> signUp({required String name, required String email}) async {
    final user = DemoUser(name: name.trim(), email: email.trim().toLowerCase());
    await _saveUser(user);
    return user;
  }

  Future<DemoUser> login({required String email}) async {
    final preferences = await SharedPreferences.getInstance();
    final savedName = preferences.getString(_nameKey);
    final normalizedEmail = email.trim().toLowerCase();
    final user = DemoUser(
      name: savedName?.trim().isNotEmpty == true
          ? savedName!.trim()
          : 'Student',
      email: normalizedEmail,
    );
    await _saveUser(user);
    return user;
  }

  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_nameKey);
    await preferences.remove(_emailKey);
  }

  Future<void> _saveUser(DemoUser user) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_nameKey, user.name);
    await preferences.setString(_emailKey, user.email);
  }
}
