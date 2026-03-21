import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/core/widgets/highlighted_sentence.dart';
import 'package:vocab_review_app/core/widgets/primary_button.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';
import 'package:vocab_review_app/features/learning/presentation/providers/learning_session_provider.dart';
import 'package:vocab_review_app/features/vocabulary/presentation/widgets/word_detail_dialog.dart';

class LearnPage extends ConsumerStatefulWidget {
  const LearnPage({super.key});

  @override
  ConsumerState<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends ConsumerState<LearnPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() => ref.read(learningSessionProvider.notifier).start());
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(learningSessionProvider);
    final todayState = ref.watch(todayTaskProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('首次学习')),
      body: session.when(
        data: (state) {
          if (state.words.isEmpty) {
            return const Center(child: Text('今天没有可学习的新词。'));
          }
          if (state.completed) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('今日新词学习完成！', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      label: '返回今日任务',
                      onPressed: () => Navigator.pop(context),
                      icon: Icons.home,
                    ),
                  ],
                ),
              ),
            );
          }
          final word = state.currentWord;
          final showTranslation = todayState.value?.settings.showSentenceTranslation ?? true;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('进度 ${state.currentIndex + 1}/${state.words.length}', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HighlightedSentence(
                          sentence: word.primarySentence.englishSentence,
                          targetWord: word.word,
                          onWordTap: (value) => showDialog(
                            context: context,
                            builder: (_) => WordDetailDialog(word: word, tappedWord: value),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text('中文释义：${word.chineseMeaning}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        if (showTranslation) ...[
                          const SizedBox(height: 12),
                          Text('整句翻译：${word.primarySentence.chineseTranslation}'),
                        ],
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            IconButton(onPressed: () {}, icon: const Icon(Icons.volume_up)),
                            Text(word.phonetic ?? ''),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                PrimaryButton(label: '下一个', onPressed: () => ref.read(learningSessionProvider.notifier).next()),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('加载失败：$error')),
      ),
    );
  }
}
