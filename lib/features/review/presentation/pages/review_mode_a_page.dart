import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/core/constants/review_constants.dart';
import 'package:vocab_review_app/core/widgets/highlighted_sentence.dart';
import 'package:vocab_review_app/core/widgets/primary_button.dart';
import 'package:vocab_review_app/features/review/presentation/providers/review_session_provider.dart';
import 'package:vocab_review_app/features/vocabulary/presentation/widgets/word_detail_dialog.dart';

class ReviewModeAPage extends ConsumerStatefulWidget {
  const ReviewModeAPage({super.key});

  @override
  ConsumerState<ReviewModeAPage> createState() => _ReviewModeAPageState();
}

class _ReviewModeAPageState extends ConsumerState<ReviewModeAPage> {
  final _controller = TextEditingController();
  String? _message;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() => ref.read(reviewSessionProvider.notifier).start());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final notifier = ref.read(reviewSessionProvider.notifier);
    final result = await notifier.submitAnswer(_controller.text);
    setState(() {
      _message = result.correct ? '回答正确' : '回答错误，请重试';
      if (result.correct) _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(reviewSessionProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('复习任务')),
      body: session.when(
        data: (state) {
          if (state.queue.isEmpty) {
            return const Center(child: Text('今天没有待复习任务。'));
          }
          if (state.completed) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('今日复习已全部完成！', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    PrimaryButton(label: '返回首页', onPressed: () => Navigator.pop(context), icon: Icons.home),
                  ],
                ),
              ),
            );
          }
          final item = state.currentItem;
          final isModeA = state.currentMode == ReviewConstants.modeA;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('单词 ${state.currentIndex + 1}/${state.queue.length} · 模式${state.currentMode}'),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isModeA) ...[
                          HighlightedSentence(
                            sentence: item.word.primarySentence.englishSentence,
                            targetWord: item.word.word,
                            onWordTap: (value) => showDialog(
                              context: context,
                              builder: (_) => WordDetailDialog(word: item.word, tappedWord: value),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text('请输入目标单词中文意思'),
                        ] else ...[
                          Text('中文意思：${item.word.chineseMeaning}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),
                          HighlightedSentence(
                            sentence: item.word.primarySentence.englishSentence,
                            targetWord: item.word.word,
                            hiddenWord: true,
                            onWordTap: (value) => showDialog(
                              context: context,
                              builder: (_) => WordDetailDialog(word: item.word, tappedWord: value),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text('请填写正确英文单词'),
                        ],
                        if (state.showHint) ...[
                          const SizedBox(height: 16),
                          Text('提示：${item.word.primarySentence.chineseTranslation}', style: const TextStyle(color: Colors.orange)),
                        ],
                        const SizedBox(height: 16),
                        TextField(
                          controller: _controller,
                          decoration: const InputDecoration(border: OutlineInputBorder(), hintText: '请输入答案'),
                        ),
                        if (_message != null) ...[
                          const SizedBox(height: 12),
                          Text(_message!, style: TextStyle(color: _message == '回答正确' ? Colors.green : Colors.red)),
                        ],
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => ref.read(reviewSessionProvider.notifier).toggleHint(),
                              icon: const Icon(Icons.lightbulb),
                              label: const Text('提示'),
                            ),
                            const SizedBox(width: 12),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.volume_up)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                PrimaryButton(label: isModeA ? '提交并进入模式B' : '提交并下一个', onPressed: _submit),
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
