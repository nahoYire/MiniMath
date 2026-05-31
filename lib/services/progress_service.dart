import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_progress.dart';

class ProgressService {
  static const String _progressKey = 'user_progress';
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<UserProgress> loadProgress() async {
    try {
      final jsonString = _prefs.getString(_progressKey);
      if (jsonString != null) {
        return UserProgress.fromJson(jsonDecode(jsonString));
      }
    } catch (e) {
      print('Error loading progress: $e');
    }
    return UserProgress();
  }

  Future<void> saveProgress(UserProgress progress) async {
    try {
      await _prefs.setString(_progressKey, jsonEncode(progress.toJson()));
    } catch (e) {
      print('Error saving progress: $e');
    }
  }

  Future<void> resetProgress() async {
    await _prefs.remove(_progressKey);
  }
}
