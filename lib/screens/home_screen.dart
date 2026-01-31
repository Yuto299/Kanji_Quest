import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_progress_provider.dart';
import '../services/user_progress_service.dart';
import 'learn_screen.dart';
import 'practice_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeUser();
  }

  Future<void> _initializeUser() async {
    final userProgressService = UserProgressService();
    
    // 簡易的なユーザーIDを生成（実際の認証は後で追加）
    String? userId = await userProgressService.getCurrentUserId();
    if (userId == null) {
      userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      await userProgressService.saveCurrentUserId(userId);
    }
    
    // ユーザー進捗をロード
    if (mounted) {
      await Provider.of<UserProgressProvider>(context, listen: false)
          .loadUserProgress(userId);
      setState(() {
        _isInitialized = true;
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final screens = [
      const HomeTabScreen(),
      const LearnScreen(),
      const PracticeScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: screens[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'ホーム',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: '学習',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: '練習',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'プロフィール',
          ),
        ],
      ),
    );
  }
}

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progressProvider = Provider.of<UserProgressProvider>(context);
    final progress = progressProvider.userProgress;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ヘッダー
            Text(
              'Kanji Quest',
              style: theme.textTheme.displayLarge,
            ),
            const SizedBox(height: 12),
            Text(
              '漢字を学んで冒険しよう！',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),

            // マスコットキャラクターカード
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/characters/robot_mascot.png',
                      width: 80,
                      height: 80,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.smart_toy,
                            size: 40,
                            color: theme.colorScheme.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'こんにちは！',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '一緒に漢字を学ぼう！',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 進捗サマリー
            Text(
              '今日の学習',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          context,
                          Icons.stars,
                          'レベル',
                          '${progress?.level ?? 1}',
                        ),
                        _buildStatItem(
                          context,
                          Icons.emoji_events,
                          'ポイント',
                          '${progress?.totalPoints ?? 0}',
                        ),
                        _buildStatItem(
                          context,
                          Icons.menu_book,
                          '学習済み',
                          '${progress?.learnedKanji.length ?? 0}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: ((progress?.totalPoints ?? 0) % 100) / 100,
                      backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.2),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '次のレベルまで ${100 - ((progress?.totalPoints ?? 0) % 100)} ポイント',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 学年別学習
            Text(
              '学年を選んで学習',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: [
                _buildGradeCard(context, 1, '小学1年生'),
                _buildGradeCard(context, 2, '小学2年生'),
                _buildGradeCard(context, 3, '小学3年生'),
                _buildGradeCard(context, 4, '小学4年生'),
                _buildGradeCard(context, 5, '小学5年生'),
                _buildGradeCard(context, 6, '小学6年生'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Icon(icon, size: 32, color: theme.colorScheme.primary),
        const SizedBox(height: 8),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildGradeCard(BuildContext context, int grade, String label) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LearnScreen(initialGrade: grade),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$grade年',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
