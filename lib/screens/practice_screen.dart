import 'package:flutter/material.dart';
import '../services/kanji_service.dart';
import '../models/kanji_model.dart';
import 'package:provider/provider.dart';
import '../providers/user_progress_provider.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int _selectedGrade = 1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('練習モード'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '練習する学年を選ぼう',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            
            // 学年選択
            Wrap(
              spacing: 10,
              children: List.generate(6, (index) {
                final grade = index + 1;
                final isSelected = grade == _selectedGrade;
                return ChoiceChip(
                  label: Text('$grade年生'),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedGrade = grade;
                      });
                    }
                  },
                  selectedColor: theme.colorScheme.primary,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : theme.colorScheme.onSurface,
                  ),
                );
              }),
            ),
            const SizedBox(height: 36),

            // 練習モード選択
            Text(
              '練習モード',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),

            _buildPracticeModeCard(
              context,
              '読み方クイズ',
              '漢字の読み方を答えよう',
              Icons.abc,
              Colors.blue,
              () => _startQuiz(context, QuizType.reading),
            ),
            const SizedBox(height: 16),

            _buildPracticeModeCard(
              context,
              '意味クイズ',
              '漢字の意味を答えよう',
              Icons.lightbulb,
              Colors.orange,
              () => _startQuiz(context, QuizType.meaning),
            ),
            const SizedBox(height: 16),

            _buildPracticeModeCard(
              context,
              '漢字選択クイズ',
              '正しい漢字を選ぼう',
              Icons.check_circle,
              Colors.green,
              () => _startQuiz(context, QuizType.character),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPracticeModeCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 32, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }

  void _startQuiz(BuildContext context, QuizType type) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(
          grade: _selectedGrade,
          quizType: type,
        ),
      ),
    );
  }
}

enum QuizType { reading, meaning, character }

class QuizScreen extends StatefulWidget {
  final int grade;
  final QuizType quizType;

  const QuizScreen({
    super.key,
    required this.grade,
    required this.quizType,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<KanjiModel> _kanjiList = [];
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  bool _isLoading = true;
  bool _hasAnswered = false;
  int? _selectedAnswerIndex;

  List<String> _currentOptions = [];
  String _currentQuestion = '';
  String _correctAnswer = '';

  @override
  void initState() {
    super.initState();
    _loadQuiz();
  }

  Future<void> _loadQuiz() async {
    final kanjiService = KanjiService();
    final kanji = await kanjiService.getKanjiByGrade(widget.grade);
    if (kanji.isEmpty) {
      return;
    }

    // ランダムに10問選択
    kanji.shuffle();
    setState(() {
      _kanjiList = kanji.take(10).toList();
      _isLoading = false;
      _generateQuestion();
    });
  }

  void _generateQuestion() {
    if (_currentQuestionIndex >= _kanjiList.length) {
      return;
    }

    final currentKanji = _kanjiList[_currentQuestionIndex];
    List<String> options = [];

    switch (widget.quizType) {
      case QuizType.reading:
        _currentQuestion = '「${currentKanji.character}」の読み方は？';
        _correctAnswer = currentKanji.kunyomi.split('、')[0];
        options.add(_correctAnswer);
        
        // ダミー選択肢を追加
        final allKanji = _kanjiList.where((k) => k != currentKanji).toList();
        allKanji.shuffle();
        for (var k in allKanji.take(3)) {
          options.add(k.kunyomi.split('、')[0]);
        }
        break;

      case QuizType.meaning:
        _currentQuestion = '「${currentKanji.character}」の意味は？';
        _correctAnswer = currentKanji.meaning;
        options.add(_correctAnswer);
        
        final allKanji = _kanjiList.where((k) => k != currentKanji).toList();
        allKanji.shuffle();
        for (var k in allKanji.take(3)) {
          options.add(k.meaning);
        }
        break;

      case QuizType.character:
        _currentQuestion = '「${currentKanji.meaning}」を表す漢字は？';
        _correctAnswer = currentKanji.character;
        options.add(_correctAnswer);
        
        final allKanji = _kanjiList.where((k) => k != currentKanji).toList();
        allKanji.shuffle();
        for (var k in allKanji.take(3)) {
          options.add(k.character);
        }
        break;
    }

    options.shuffle();
    setState(() {
      _currentOptions = options;
      _hasAnswered = false;
      _selectedAnswerIndex = null;
    });
  }

  void _checkAnswer(int index) {
    if (_hasAnswered) return;

    setState(() {
      _hasAnswered = true;
      _selectedAnswerIndex = index;
      if (_currentOptions[index] == _correctAnswer) {
        _correctAnswers++;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        if (_currentQuestionIndex < _kanjiList.length - 1) {
          setState(() {
            _currentQuestionIndex++;
            _generateQuestion();
          });
        } else {
          _showResults();
        }
      }
    });
  }

  void _showResults() {
    final progressProvider =
        Provider.of<UserProgressProvider>(context, listen: false);
    final earnedPoints = _correctAnswers * 5;
    progressProvider.addPoints(earnedPoints);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('練習完了！'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.emoji_events,
              size: 64,
              color: Theme.of(context).colorScheme.secondary,
            ),
            const SizedBox(height: 16),
            Text(
              '正解数: $_correctAnswers / ${_kanjiList.length}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '+$earnedPoints ポイント',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('終了'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _currentQuestionIndex = 0;
                _correctAnswers = 0;
                _loadQuiz();
              });
            },
            child: const Text('もう一度'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_kanjiList.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('練習')),
        body: const Center(
          child: Text('この学年の漢字がありません'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('問題 ${_currentQuestionIndex + 1}/${_kanjiList.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _kanjiList.length,
            ),
            const SizedBox(height: 32),
            
            Text(
              _currentQuestion,
              style: theme.textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),

            ..._currentOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isCorrect = option == _correctAnswer;
              final isSelected = index == _selectedAnswerIndex;
              
              Color? backgroundColor;
              if (_hasAnswered) {
                if (isCorrect) {
                  backgroundColor = Colors.green.withValues(alpha: 0.2);
                } else if (isSelected) {
                  backgroundColor = Colors.red.withValues(alpha: 0.2);
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  onPressed: _hasAnswered ? null : () => _checkAnswer(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: backgroundColor ?? theme.colorScheme.surface,
                    foregroundColor: theme.colorScheme.onSurface,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    side: BorderSide(
                      color: _hasAnswered && isCorrect
                          ? Colors.green
                          : _hasAnswered && isSelected
                              ? Colors.red
                              : theme.colorScheme.outline,
                      width: 2,
                    ),
                  ),
                  child: Text(
                    option,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
