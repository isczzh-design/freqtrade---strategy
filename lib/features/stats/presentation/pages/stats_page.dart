import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/core/widgets/stat_card.dart';
import 'package:vocab_review_app/features/stats/presentation/providers/stats_provider.dart';

class StatsPage extends ConsumerWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('统计')),
      body: stats.when(
        data: (data) {
          final progressList = data['wordProgressList'] as List<Map<String, Object?>>;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  StatCard(title: '今日待复习', value: '${data['dueReviewCount']}'),
                  StatCard(title: '今日已完成复习', value: '${data['completedReviewCount']}'),
                  StatCard(title: '今日新学', value: '${data['newLearnedCount']}'),
                  StatCard(title: '总记忆单词数', value: '${data['totalMemorizedCount']}'),
                  StatCard(title: '整体正确率', value: '${((data['dailyAccuracy'] as double) * 100).toStringAsFixed(1)}%'),
                  StatCard(title: '累计错误次数', value: '${data['totalWrongCount']}', color: Colors.deepOrange),
                  StatCard(title: '累计提示次数', value: '${data['totalHintUsedCount']}', color: Colors.orange),
                  StatCard(title: '累计作答数', value: '${data['totalAnsweredCount']}'),
                ],
              ),
              const SizedBox(height: 24),
              Text('单词掌握详情', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              ...progressList.map(
                (item) => Card(
                  child: ListTile(
                    title: Text(item['word_id'] as String),
                    subtitle: Text(
                      '阶段 ${item['current_stage']} · 错误 ${item['total_wrong_count']} · 正确 ${item['total_correct_count']} · 提示 ${item['total_hint_used_count']}',
                    ),
                    trailing: Text(item['mastery_status'] as String),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('加载失败：$error')),
      ),
    );
  }
}
