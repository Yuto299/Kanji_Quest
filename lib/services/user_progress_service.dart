import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_progress_model.dart';
import 'dart:convert';

class UserProgressService {
  static const String _userIdKey = 'current_user_id';
  static const String _progressPrefix = 'user_progress_';

  Future<void> saveCurrentUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userIdKey, userId);
  }

  Future<String?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userIdKey);
  }

  Future<void> saveUserProgress(UserProgressModel progress) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_progressPrefix${progress.userId}';
    await prefs.setString(key, jsonEncode(progress.toMap()));
  }

  Future<UserProgressModel?> getUserProgress(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_progressPrefix$userId';
    final data = prefs.getString(key);
    
    if (data != null) {
      return UserProgressModel.fromMap(jsonDecode(data));
    }
    return null;
  }

  Future<UserProgressModel> getOrCreateUserProgress(String userId) async {
    var progress = await getUserProgress(userId);
    if (progress == null) {
      progress = UserProgressModel(userId: userId);
      await saveUserProgress(progress);
    }
    return progress;
  }

  Future<void> addLearnedKanji(String userId, String kanji) async {
    final progress = await getOrCreateUserProgress(userId);
    if (!progress.learnedKanji.contains(kanji)) {
      final updatedProgress = progress.copyWith(
        learnedKanji: [...progress.learnedKanji, kanji],
        totalPoints: progress.totalPoints + 10,
        lastStudyDate: DateTime.now(),
      );
      await saveUserProgress(updatedProgress);
    }
  }

  Future<void> updateGradeProgress(String userId, int grade, int learnedCount) async {
    final progress = await getOrCreateUserProgress(userId);
    final updatedGradeProgress = Map<int, int>.from(progress.gradeProgress);
    updatedGradeProgress[grade] = learnedCount;
    
    final updatedProgress = progress.copyWith(
      gradeProgress: updatedGradeProgress,
      lastStudyDate: DateTime.now(),
    );
    await saveUserProgress(updatedProgress);
  }

  Future<void> addPoints(String userId, int points) async {
    final progress = await getOrCreateUserProgress(userId);
    final newTotalPoints = progress.totalPoints + points;
    final newLevel = (newTotalPoints / 100).floor() + 1;
    
    final updatedProgress = progress.copyWith(
      totalPoints: newTotalPoints,
      level: newLevel,
      lastStudyDate: DateTime.now(),
    );
    await saveUserProgress(updatedProgress);
  }

  Future<void> addBadge(String userId, String badge) async {
    final progress = await getOrCreateUserProgress(userId);
    if (!progress.earnedBadges.contains(badge)) {
      final updatedProgress = progress.copyWith(
        earnedBadges: [...progress.earnedBadges, badge],
        lastStudyDate: DateTime.now(),
      );
      await saveUserProgress(updatedProgress);
    }
  }

  Future<bool> hasLearnedKanji(String userId, String kanji) async {
    final progress = await getUserProgress(userId);
    return progress?.learnedKanji.contains(kanji) ?? false;
  }

  Future<int> getLearnedKanjiCount(String userId) async {
    final progress = await getUserProgress(userId);
    return progress?.learnedKanji.length ?? 0;
  }
}
