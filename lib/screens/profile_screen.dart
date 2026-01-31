import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_progress_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progressProvider = Provider.of<UserProgressProvider>(context);
    final progress = progressProvider.userProgress;

    return Scaffold(
      appBar: AppBar(
        title: const Text('プロフィール'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // プロフィールカード
            Card(
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.2),
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '学習者',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'レベル ${progress?.level ?? 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 統計情報
            Text(
              '学習統計',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    _buildStatRow(
                      context,
                      Icons.emoji_events,
                      '総ポイント',
                      '${progress?.totalPoints ?? 0}',
                    ),
                    const Divider(height: 24),
                    _buildStatRow(
                      context,
                      Icons.menu_book,
                      '学習済み漢字',
                      '${progress?.learnedKanji.length ?? 0}',
                    ),
                    const Divider(height: 24),
                    _buildStatRow(
                      context,
                      Icons.calendar_today,
                      '最終学習日',
                      _formatDate(progress?.lastStudyDate),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 学年別進捗
            Text(
              '学年別進捗',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            ...List.generate(6, (index) {
              final grade = index + 1;
              final learnedCount = progress?.gradeProgress[grade] ?? 0;
              return _buildGradeProgressCard(
                context,
                grade,
                learnedCount,
              );
            }),
            const SizedBox(height: 32),

            // バッジ
            Text(
              '獲得バッジ',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: progress?.earnedBadges.isEmpty ?? true
                    ? Column(
                        children: [
                          Icon(
                            Icons.military_tech,
                            size: 48,
                            color: theme.colorScheme.primary.withValues(alpha: 0.3),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'まだバッジがありません',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      )
                    : Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: progress!.earnedBadges
                            .map((badge) => Chip(
                                  label: Text(badge),
                                  avatar: const Icon(Icons.military_tech, size: 20),
                                ))
                            .toList(),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyLarge,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildGradeProgressCard(
    BuildContext context,
    int grade,
    int learnedCount,
  ) {
    final theme = Theme.of(context);
    // 各学年の総漢字数（実際のデータに基づく）
    final totalKanji = grade == 1 ? 20 : grade == 2 ? 20 : 15;
    final progress = totalKanji > 0 ? learnedCount / totalKanji : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '小学$grade年生',
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  '$learnedCount / $totalKanji',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '未学習';
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) {
      return '今日';
    } else if (diff.inDays == 1) {
      return '昨日';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}日前';
    } else {
      return '${date.year}/${date.month}/${date.day}';
    }
  }
}
