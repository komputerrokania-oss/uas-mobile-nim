
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  Future<bool> login(String email, String password) async {
    if (email == 'admin@gmail.com' &&
        password == '123456') {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setBool('isLogin', true);
      await prefs.setString('email', email);

      return true;
    }

    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isLogin', false);
    await prefs.remove('email');
  }

  Future<bool> cekLogin() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool('isLogin') ?? false;
  }

  Future<String> getEmail() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('email') ?? '';
  }
}
