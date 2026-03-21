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
        data: (data) => Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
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
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('加载失败：$error')),
      ),
    );
  }
}
