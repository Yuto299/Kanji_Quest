import 'package:flutter/foundation.dart';
import '../models/user_progress_model.dart';
import '../services/user_progress_service.dart';

class UserProgressProvider with ChangeNotifier {
  UserProgressModel? _userProgress;
  final UserProgressService _progressService = UserProgressService();
  bool _isLoading = false;

  UserProgressModel? get userProgress => _userProgress;
  bool get isLoading => _isLoading;

  Future<void> loadUserProgress(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _userProgress = await _progressService.getOrCreateUserProgress(userId);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading user progress: $e');
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addLearnedKanji(String kanji) async {
    if (_userProgress == null) return;

    await _progressService.addLearnedKanji(_userProgress!.userId, kanji);
    await loadUserProgress(_userProgress!.userId);
  }

  Future<void> addPoints(int points) async {
    if (_userProgress == null) return;

    await _progressService.addPoints(_userProgress!.userId, points);
    await loadUserProgress(_userProgress!.userId);
  }

  Future<void> addBadge(String badge) async {
    if (_userProgress == null) return;

    await _progressService.addBadge(_userProgress!.userId, badge);
    await loadUserProgress(_userProgress!.userId);
  }

  Future<void> updateGradeProgress(int grade, int learnedCount) async {
    if (_userProgress == null) return;

    await _progressService.updateGradeProgress(
      _userProgress!.userId,
      grade,
      learnedCount,
    );
    await loadUserProgress(_userProgress!.userId);
  }

  bool hasLearnedKanji(String kanji) {
    return _userProgress?.learnedKanji.contains(kanji) ?? false;
  }

  int getLearnedKanjiCount() {
    return _userProgress?.learnedKanji.length ?? 0;
  }

  int getGradeProgress(int grade) {
    return _userProgress?.gradeProgress[grade] ?? 0;
  }
}
