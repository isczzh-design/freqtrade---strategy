import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/core/widgets/primary_button.dart';
import 'package:vocab_review_app/core/widgets/stat_card.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';
import 'package:vocab_review_app/features/learning/presentation/pages/learn_page.dart';
import 'package:vocab_review_app/features/review/presentation/pages/review_mode_a_page.dart';
import 'package:vocab_review_app/features/settings/presentation/pages/settings_page.dart';
import 'package:vocab_review_app/features/stats/presentation/pages/stats_page.dart';

class TodayTaskPage extends ConsumerWidget {
  const TodayTaskPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(todayTaskProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('复习优先背单词'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatsPage())),
            icon: const Icon(Icons.bar_chart),
          ),
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: state.when(
        data: (data) => RefreshIndicator(
          onRefresh: () async => ref.refresh(todayTaskProvider.future),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('今日任务', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  StatCard(title: '今日待复习', value: '${data.dueReviewCount}', color: Colors.red),
                  StatCard(title: '今日已完成复习', value: '${data.completedReviewCount}', color: Colors.green),
                  StatCard(title: '今日新学', value: '${data.todayLearnedCount}'),
                  StatCard(title: '总记忆单词数', value: '${data.totalMemorizedCount}'),
                ],
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: data.dueReviewCount > 0 ? '开始复习（优先）' : '查看复习结果',
                icon: Icons.rule,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewModeAPage())),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: data.canStartLearning ? '开始学习新词' : '请先完成今日复习',
                icon: Icons.school,
                onPressed: data.canStartLearning ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LearnPage())) : null,
              ),
              const SizedBox(height: 24),
              Card(
                child: ListTile(
                  title: const Text('当前词库'),
                  subtitle: Text(data.settings.selectedSourceCode == 'ielts' ? '雅思词库' : '托福词库'),
                  trailing: Text('每日 ${data.settings.dailyNewWordCount} 词'),
                ),
              ),
              const Card(
                child: ListTile(
                  title: const Text('复习规则'),
                  subtitle: const Text('学习后按第2/4/7/15/30天复习，且每轮必须通过英译中 + 中填英。'),
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('加载失败：$error')),
      ),
    );
  }
}
