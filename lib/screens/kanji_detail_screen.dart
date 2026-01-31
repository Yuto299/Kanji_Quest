import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kanji_model.dart';
import '../providers/user_progress_provider.dart';

class KanjiDetailScreen extends StatelessWidget {
  final KanjiModel kanji;

  const KanjiDetailScreen({super.key, required this.kanji});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progressProvider = Provider.of<UserProgressProvider>(context);
    final hasLearned = progressProvider.hasLearnedKanji(kanji.character);

    return Scaffold(
      appBar: AppBar(
        title: Text(kanji.character),
        actions: [
          if (!hasLearned)
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: () {
                _markAsLearned(context);
              },
              tooltip: '学習済みにする',
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 大きな漢字表示
              Center(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      kanji.character,
                      style: TextStyle(
                        fontSize: 120,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // 学習済みバッジ
              if (hasLearned)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        '学習済み',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),

              // 意味
              _buildInfoCard(
                context,
                '意味',
                kanji.meaning,
                Icons.lightbulb_outline,
              ),
              const SizedBox(height: 16),

              // 音読み
              _buildInfoCard(
                context,
                '音読み',
                kanji.onyomi,
                Icons.volume_up,
              ),
              const SizedBox(height: 16),

              // 訓読み
              _buildInfoCard(
                context,
                '訓読み',
                kanji.kunyomi,
                Icons.volume_up,
              ),
              const SizedBox(height: 16),

              // 画数
              _buildInfoCard(
                context,
                '画数',
                '${kanji.strokeCount}画',
                Icons.draw,
              ),
              const SizedBox(height: 16),

              // 学年
              _buildInfoCard(
                context,
                '学年',
                '小学${kanji.grade}年生',
                Icons.school,
              ),
              const SizedBox(height: 24),

              // 例文
              Text(
                '使い方の例',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              ...kanji.examples.map((example) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.label,
                              color: theme.colorScheme.tertiary,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              example,
                              style: theme.textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )),
              const SizedBox(height: 32),

              // 学習済みボタン
              if (!hasLearned)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _markAsLearned(context);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('学習済みにする'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _markAsLearned(BuildContext context) {
    final progressProvider =
        Provider.of<UserProgressProvider>(context, listen: false);
    
    progressProvider.addLearnedKanji(kanji.character);
    progressProvider.addPoints(10);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('学習済みにしました！ +10ポイント'),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
