class UserProgressModel {
  final String userId;
  final int totalPoints;
  final int level;
  final List<String> learnedKanji;
  final Map<int, int> gradeProgress; // grade -> learned count
  final List<String> earnedBadges;
  final DateTime lastStudyDate;

  UserProgressModel({
    required this.userId,
    this.totalPoints = 0,
    this.level = 1,
    List<String>? learnedKanji,
    Map<int, int>? gradeProgress,
    List<String>? earnedBadges,
    DateTime? lastStudyDate,
  })  : learnedKanji = learnedKanji ?? [],
        gradeProgress = gradeProgress ?? {},
        earnedBadges = earnedBadges ?? [],
        lastStudyDate = lastStudyDate ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'totalPoints': totalPoints,
      'level': level,
      'learnedKanji': learnedKanji,
      'gradeProgress': gradeProgress,
      'earnedBadges': earnedBadges,
      'lastStudyDate': lastStudyDate.toIso8601String(),
    };
  }

  factory UserProgressModel.fromMap(Map<String, dynamic> map) {
    return UserProgressModel(
      userId: map['userId'] ?? '',
      totalPoints: map['totalPoints'] ?? 0,
      level: map['level'] ?? 1,
      learnedKanji: List<String>.from(map['learnedKanji'] ?? []),
      gradeProgress: Map<int, int>.from(map['gradeProgress'] ?? {}),
      earnedBadges: List<String>.from(map['earnedBadges'] ?? []),
      lastStudyDate: map['lastStudyDate'] != null
          ? DateTime.parse(map['lastStudyDate'])
          : DateTime.now(),
    );
  }

  UserProgressModel copyWith({
    String? userId,
    int? totalPoints,
    int? level,
    List<String>? learnedKanji,
    Map<int, int>? gradeProgress,
    List<String>? earnedBadges,
    DateTime? lastStudyDate,
  }) {
    return UserProgressModel(
      userId: userId ?? this.userId,
      totalPoints: totalPoints ?? this.totalPoints,
      level: level ?? this.level,
      learnedKanji: learnedKanji ?? this.learnedKanji,
      gradeProgress: gradeProgress ?? this.gradeProgress,
      earnedBadges: earnedBadges ?? this.earnedBadges,
      lastStudyDate: lastStudyDate ?? this.lastStudyDate,
    );
  }
}
