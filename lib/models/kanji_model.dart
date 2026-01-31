class KanjiModel {
  final String character;
  final String meaning;
  final String onyomi;
  final String kunyomi;
  final int grade;
  final List<String> examples;
  final int strokeCount;

  KanjiModel({
    required this.character,
    required this.meaning,
    required this.onyomi,
    required this.kunyomi,
    required this.grade,
    required this.examples,
    required this.strokeCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'character': character,
      'meaning': meaning,
      'onyomi': onyomi,
      'kunyomi': kunyomi,
      'grade': grade,
      'examples': examples,
      'strokeCount': strokeCount,
    };
  }

  factory KanjiModel.fromMap(Map<String, dynamic> map) {
    return KanjiModel(
      character: map['character'] ?? '',
      meaning: map['meaning'] ?? '',
      onyomi: map['onyomi'] ?? '',
      kunyomi: map['kunyomi'] ?? '',
      grade: map['grade'] ?? 1,
      examples: List<String>.from(map['examples'] ?? []),
      strokeCount: map['strokeCount'] ?? 0,
    );
  }
}
