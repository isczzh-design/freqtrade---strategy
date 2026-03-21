import 'package:flutter/material.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

class WordDetailDialog extends StatelessWidget {
  const WordDetailDialog({super.key, required this.word, required this.tappedWord});

  final Word word;
  final String tappedWord;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(tappedWord),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('目标词：${word.word}'),
          if (word.phonetic != null) Text('音标：${word.phonetic}'),
          const SizedBox(height: 8),
          Text('中文释义：${word.chineseMeaning}'),
          const SizedBox(height: 8),
          Text('例句：${word.primarySentence.englishSentence}'),
          const SizedBox(height: 4),
          Text('例句翻译：${word.primarySentence.chineseTranslation}'),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('关闭')),
      ],
    );
  }
}
