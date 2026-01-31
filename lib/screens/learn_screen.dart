import 'package:flutter/material.dart';
import '../services/kanji_service.dart';
import '../models/kanji_model.dart';
import 'kanji_detail_screen.dart';

class LearnScreen extends StatefulWidget {
  final int? initialGrade;

  const LearnScreen({super.key, this.initialGrade});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final KanjiService _kanjiService = KanjiService();
  List<KanjiModel> _kanjiList = [];
  bool _isLoading = true;
  int _selectedGrade = 1;

  @override
  void initState() {
    super.initState();
    _selectedGrade = widget.initialGrade ?? 1;
    _loadKanji();
  }

  Future<void> _loadKanji() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final kanji = await _kanjiService.getKanjiByGrade(_selectedGrade);
      setState(() {
        _kanjiList = kanji;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _changeGrade(int grade) {
    setState(() {
      _selectedGrade = grade;
    });
    _loadKanji();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('漢字を学ぶ'),
      ),
      body: Column(
        children: [
          // 学年選択タブ
          Container(
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Row(
                children: List.generate(6, (index) {
                  final grade = index + 1;
                  final isSelected = grade == _selectedGrade;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text('$grade年生'),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          _changeGrade(grade);
                        }
                      },
                      selectedColor: theme.colorScheme.primary,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : theme.colorScheme.onSurface,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          // 漢字リスト
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _kanjiList.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.menu_book,
                              size: 64,
                              color: theme.colorScheme.primary.withValues(alpha: 0.3),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '漢字が見つかりませんでした',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(20),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1,
                        ),
                        itemCount: _kanjiList.length,
                        itemBuilder: (context, index) {
                          final kanji = _kanjiList[index];
                          return _buildKanjiCard(context, kanji);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildKanjiCard(BuildContext context, KanjiModel kanji) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => KanjiDetailScreen(kanji: kanji),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Center(
          child: Text(
            kanji.character,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
