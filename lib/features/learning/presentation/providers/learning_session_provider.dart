import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/core/utils/date_utils.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';
import 'package:vocab_review_app/features/review/data/models/word_progress_model.dart';
import 'package:vocab_review_app/features/review/domain/usecases/generate_review_plans_usecase.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

class LearningSessionState {
  const LearningSessionState({
    required this.words,
    this.currentIndex = 0,
    this.completed = false,
  });

  final List<Word> words;
  final int currentIndex;
  final bool completed;

  Word get currentWord => words[currentIndex];

  LearningSessionState copyWith({int? currentIndex, bool? completed, List<Word>? words}) {
    return LearningSessionState(
      words: words ?? this.words,
      currentIndex: currentIndex ?? this.currentIndex,
      completed: completed ?? this.completed,
    );
  }
}

final learningSessionProvider = StateNotifierProvider.autoDispose<LearningSessionNotifier, AsyncValue<LearningSessionState>>((ref) {
  return LearningSessionNotifier(ref);
});

class LearningSessionNotifier extends StateNotifier<AsyncValue<LearningSessionState>> {
  LearningSessionNotifier(this.ref) : super(const AsyncValue.loading());

  final Ref ref;

  Future<void> start() async {
    final todayState = await ref.read(todayTaskProvider.future);
    final target = todayState.settings.dailyNewWordCount;
    final reviewRepo = ref.read(reviewRepositoryProvider);
    final toLearn = <Word>[];
    for (final word in todayState.wordsCache) {
      final progress = await reviewRepo.getProgress(word.id);
      if (progress == null || progress.firstLearnedAt == null) {
        toLearn.add(word);
      }
      if (toLearn.length >= target) break;
    }
    state = AsyncValue.data(LearningSessionState(words: toLearn));
  }

  Future<void> next() async {
    final current = state.value;
    if (current == null) return;
    final reviewRepo = ref.read(reviewRepositoryProvider);
    final generatePlans = GenerateReviewPlansUseCase(ref.read(schedulerProvider));
    final now = DateTime.now();
    final word = current.currentWord;
    final existing = await reviewRepo.getProgress(word.id);
    if (existing == null || existing.firstLearnedAt == null) {
      await reviewRepo.upsertProgress(WordProgressModel(
        wordId: word.id,
        firstLearnedAt: now.toIso8601String(),
        lastReviewedAt: now.toIso8601String(),
        masteryStatus: 'learning',
      ));
      final plans = generatePlans(wordId: word.id, learnedAt: AppDateUtils.dateOnly(now));
      await reviewRepo.savePlans(plans);
    }
    if (current.currentIndex >= current.words.length - 1) {
      state = AsyncValue.data(current.copyWith(completed: true));
      ref.invalidate(todayTaskProvider);
      return;
    }
    state = AsyncValue.data(current.copyWith(currentIndex: current.currentIndex + 1));
  }
}
