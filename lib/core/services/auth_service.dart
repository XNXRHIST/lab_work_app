import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class AuthService extends GetxService {
  static const String _keyEmail = 'auth_email';
  static const String _keyName = 'auth_name';
  static const String _keyPassword = 'auth_password';

  final Rxn<UserProfile> currentUser = Rxn<UserProfile>();

  Future<AuthService> init() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? email = prefs.getString(_keyEmail);
    final String? name = prefs.getString(_keyName);
    if (email != null && name != null) {
      currentUser.value = UserProfile(name: name, email: email);
    }
    return this;
  }

  Future<bool> register({required String name, required String email, required String password}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String normalizedEmail = email.trim().toLowerCase();
    final String normalizedPassword = password.trim();
    await prefs.setString(_keyName, name.trim());
    await prefs.setString(_keyEmail, normalizedEmail);
    await prefs.setString(_keyPassword, normalizedPassword);
    currentUser.value = UserProfile(name: name.trim(), email: normalizedEmail);
    return true;
  }

  Future<bool> login({required String email, required String password}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? savedEmail = prefs.getString(_keyEmail);
    final String? savedPassword = prefs.getString(_keyPassword);
    final String? savedName = prefs.getString(_keyName);
    final String normalizedEmail = email.trim().toLowerCase();
    final String normalizedPassword = password.trim();
    if (savedEmail == normalizedEmail && savedPassword == normalizedPassword && savedName != null) {
      currentUser.value = UserProfile(name: savedName, email: normalizedEmail);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    currentUser.value = null;
  }

  Future<void> clearAccount() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyName);
    await prefs.remove(_keyEmail);
    await prefs.remove(_keyPassword);
    currentUser.value = null;
  }
}
