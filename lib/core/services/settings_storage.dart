import 'package:shared_preferences/shared_preferences.dart';
import '../models/game_settings.dart';
import '../models/user_profile.dart';

class SettingsStorage {
  static const String _keyWithRepeats = 'gs_with_repeats';
  static const String _keyDuration = 'gs_duration_seconds';
  static const String _keyMaxQuestions = 'gs_max_questions';
  static const String _keyCategory = 'gs_category';
  static const String _keyDifficulty = 'gs_difficulty';
  static const String _keyShowProgress = 'gs_show_progress';
  static const String _keyProgressByQuestions = 'gs_progress_by_questions';

  static const String _keyUserName = 'user_name';
  static const String _keyUserEmail = 'user_email';

  static Future<void> saveGameSettings(GameSettings settings) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyWithRepeats, settings.withRepeats);
    await prefs.setInt(_keyDuration, settings.durationSeconds);
    await prefs.setInt(_keyMaxQuestions, settings.maxQuestions);
    await prefs.setString(_keyCategory, settings.category ?? '');
    await prefs.setString(_keyDifficulty, settings.difficulty ?? '');
    await prefs.setBool(_keyShowProgress, settings.showProgress);
    await prefs.setBool(_keyProgressByQuestions, settings.progressByQuestions);
  }

  static Future<GameSettings?> loadGameSettings() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_keyWithRepeats) || !prefs.containsKey(_keyDuration)) {
      return null;
    }
    return GameSettings(
      withRepeats: prefs.getBool(_keyWithRepeats) ?? true,
      durationSeconds: prefs.getInt(_keyDuration) ?? 60,
      maxQuestions: prefs.getInt(_keyMaxQuestions) ?? 20,
      category: (prefs.getString(_keyCategory) ?? '').isEmpty ? null : prefs.getString(_keyCategory),
      difficulty: (prefs.getString(_keyDifficulty) ?? '').isEmpty ? null : prefs.getString(_keyDifficulty),
      showProgress: prefs.getBool(_keyShowProgress) ?? false,
      progressByQuestions: prefs.getBool(_keyProgressByQuestions) ?? true,
    );
  }

  static Future<void> saveUserProfile(UserProfile profile) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, profile.name);
    await prefs.setString(_keyUserEmail, profile.email);
  }

  static Future<UserProfile?> loadUserProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? name = prefs.getString(_keyUserName);
    final String? email = prefs.getString(_keyUserEmail);
    if (name == null || email == null) return null;
    return UserProfile(name: name, email: email);
  }

  static Future<void> clear() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserEmail);
  }
}


