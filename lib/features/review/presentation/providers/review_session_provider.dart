import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:vocab_review_app/core/constants/review_constants.dart';
import 'package:vocab_review_app/core/utils/answer_normalizer.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';
import 'package:vocab_review_app/features/review/data/models/word_progress_model.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_queue_item.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_record.dart';

class ReviewSessionState {
  const ReviewSessionState({
    required this.queue,
    this.currentIndex = 0,
    this.currentMode = ReviewConstants.modeA,
    this.showHint = false,
    this.wrongAttempts = 0,
    this.completed = false,
  });

  final List<ReviewQueueItem> queue;
  final int currentIndex;
  final String currentMode;
  final bool showHint;
  final int wrongAttempts;
  final bool completed;

  ReviewQueueItem get currentItem => queue[currentIndex];

  ReviewSessionState copyWith({
    int? currentIndex,
    String? currentMode,
    bool? showHint,
    int? wrongAttempts,
    bool? completed,
  }) {
    return ReviewSessionState(
      queue: queue,
      currentIndex: currentIndex ?? this.currentIndex,
      currentMode: currentMode ?? this.currentMode,
      showHint: showHint ?? this.showHint,
      wrongAttempts: wrongAttempts ?? this.wrongAttempts,
      completed: completed ?? this.completed,
    );
  }
}

final reviewSessionProvider = StateNotifierProvider.autoDispose<ReviewSessionNotifier, AsyncValue<ReviewSessionState>>((ref) {
  return ReviewSessionNotifier(ref, ref.read(uuidProvider));
});

class ReviewResult {
  const ReviewResult({required this.correct, required this.finishedWord});
  final bool correct;
  final bool finishedWord;
}

class ReviewSessionNotifier extends StateNotifier<AsyncValue<ReviewSessionState>> {
  ReviewSessionNotifier(this.ref, this.uuid) : super(const AsyncValue.loading());

  final Ref ref;
  final Uuid uuid;

  Future<void> start() async {
    final todayState = await ref.read(todayTaskProvider.future);
    state = AsyncValue.data(ReviewSessionState(queue: todayState.reviewQueue));
  }

  void toggleHint() {
    final current = state.value;
    if (current == null) return;
    state = AsyncValue.data(current.copyWith(showHint: true));
  }

  Future<ReviewResult> submitAnswer(String answer) async {
    final current = state.value;
    if (current == null) return const ReviewResult(correct: false, finishedWord: false);
    final item = current.currentItem;
    final reviewRepo = ref.read(reviewRepositoryProvider);
    final scheduler = ref.read(schedulerProvider);
    final mode = current.currentMode;
    final correct = mode == ReviewConstants.modeA
        ? AnswerNormalizer.matchesChineseMeaning(input: answer, expected: item.word.chineseMeaning)
        : AnswerNormalizer.normalizeEnglish(answer) == AnswerNormalizer.normalizeEnglish(item.word.word);
    final now = DateTime.now();
    final record = ReviewRecord(
      id: uuid.v4(),
      wordId: item.word.id,
      reviewPlanId: item.plan.id,
      mode: mode,
      userAnswer: answer,
      correctAnswer: mode == ReviewConstants.modeA ? item.word.chineseMeaning : item.word.word,
      isCorrect: correct,
      hintUsed: current.showHint,
      reviewedAt: now.toIso8601String(),
    );
    await reviewRepo.saveRecord(record);
    final existing = await reviewRepo.getProgress(item.word.id) ?? WordProgressModel(wordId: item.word.id, masteryStatus: 'reviewing');
    if (!correct) {
      await reviewRepo.upsertProgress(WordProgressModel(
        wordId: existing.wordId,
        firstLearnedAt: existing.firstLearnedAt,
        lastReviewedAt: now.toIso8601String(),
        currentStage: existing.currentStage,
        totalReviewCount: existing.totalReviewCount + 1,
        totalCorrectCount: existing.totalCorrectCount,
        totalWrongCount: existing.totalWrongCount + 1,
        totalHintUsedCount: existing.totalHintUsedCount + (current.showHint ? 1 : 0),
        masteryStatus: 'reviewing',
      ));
      state = AsyncValue.data(current.copyWith(wrongAttempts: current.wrongAttempts + 1));
      return const ReviewResult(correct: false, finishedWord: false);
    }
    final updatedPlan = scheduler.updateModeCompletion(item.plan, mode: mode, hintUsed: current.showHint, now: now);
    await reviewRepo.updatePlan(updatedPlan);
    await reviewRepo.upsertProgress(WordProgressModel(
      wordId: existing.wordId,
      firstLearnedAt: existing.firstLearnedAt,
      lastReviewedAt: now.toIso8601String(),
      currentStage: updatedPlan.isRoundCompleted ? updatedPlan.stage : existing.currentStage,
      totalReviewCount: existing.totalReviewCount + 1,
      totalCorrectCount: existing.totalCorrectCount + 1,
      totalWrongCount: existing.totalWrongCount,
      totalHintUsedCount: existing.totalHintUsedCount + (current.showHint ? 1 : 0),
      masteryStatus: updatedPlan.isRoundCompleted && updatedPlan.stage >= 5 ? 'mastered' : 'reviewing',
    ));

    if (mode == ReviewConstants.modeA) {
      state = AsyncValue.data(current.copyWith(currentMode: ReviewConstants.modeB, showHint: false, wrongAttempts: 0));
      return const ReviewResult(correct: true, finishedWord: false);
    }

    if (current.currentIndex >= current.queue.length - 1) {
      state = AsyncValue.data(current.copyWith(completed: true, showHint: false, wrongAttempts: 0));
    } else {
      state = AsyncValue.data(current.copyWith(
        currentIndex: current.currentIndex + 1,
        currentMode: ReviewConstants.modeA,
        showHint: false,
        wrongAttempts: 0,
      ));
    }
    ref.invalidate(todayTaskProvider);
    return const ReviewResult(correct: true, finishedWord: true);
  }
}
