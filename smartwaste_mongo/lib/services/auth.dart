import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart'; // only import once
import 'api.dart';

class AuthService {
  // Register
  Future<MyUser?> register(UserData user, String password) async {
    final res = await ApiService.post('auth/register', {
      'fullName': user.name,
      'email': user.email,
      'password': password,
    });

    if (res != null && res['customerId'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('customerId', res['customerId']);
      await prefs.setString('fullName', user.name);
      return MyUser(id: res['customerId'], fullName: user.name);
    }
    return null;
  }

  // Login
  Future<MyUser?> login(String email, String password) async {
    final res = await ApiService.post('auth/login', {
      'email': email,
      'password': password,
    });

    if (res != null && res['customerId'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('customerId', res['customerId']);
      await prefs.setString('fullName', res['fullName']);
      return MyUser(id: res['customerId'], fullName: res['fullName']);
    }
    return null;
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('customerId');
    await prefs.remove('fullName');
  }

  // Get current logged-in user
  Future<MyUser?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final customerId = prefs.getString('customerId');
    final fullName = prefs.getString('fullName');

    if (customerId != null) {
      return MyUser(id: customerId, fullName: fullName ?? '');
    }
    return null;
  }
}
