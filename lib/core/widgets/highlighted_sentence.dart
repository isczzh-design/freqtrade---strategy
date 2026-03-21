import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HighlightedSentence extends StatelessWidget {
  const HighlightedSentence({
    super.key,
    required this.sentence,
    required this.targetWord,
    this.hiddenWord = false,
    this.onWordTap,
  });

  final String sentence;
  final String targetWord;
  final bool hiddenWord;
  final ValueChanged<String>? onWordTap;

  @override
  Widget build(BuildContext context) {
    final words = sentence.split(' ');
    return Wrap(
      spacing: 4,
      runSpacing: 6,
      children: words.map((word) {
        final pureWord = word.replaceAll(RegExp(r'[^A-Za-z]'), '');
        final isTarget = pureWord.toLowerCase() == targetWord.toLowerCase();
        final display = hiddenWord && isTarget ? '____' : word;
        return RichText(
          text: TextSpan(
            text: display,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: isTarget ? Colors.red : Colors.black87,
                  fontWeight: isTarget ? FontWeight.w700 : FontWeight.w400,
                ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                if (onWordTap != null) onWordTap!(pureWord.isEmpty ? word : pureWord);
              },
          ),
        );
      }).toList(),
    );
  }
}
