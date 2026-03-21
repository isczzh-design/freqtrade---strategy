import 'package:sqflite/sqflite.dart';
import 'package:vocab_review_app/core/database/app_database.dart';
import 'package:vocab_review_app/features/review/data/models/review_plan_model.dart';
import 'package:vocab_review_app/features/review/data/models/review_record_model.dart';
import 'package:vocab_review_app/features/review/data/models/word_progress_model.dart';

class ReviewLocalDataSource {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<void> savePlans(List<ReviewPlanModel> plans) async {
    final db = await _db;
    final batch = db.batch();
    for (final plan in plans) {
      batch.insert('review_plans', plan.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<List<ReviewPlanModel>> getPendingPlansDueOnOrBefore(String date) async {
    final db = await _db;
    final rows = await db.query(
      'review_plans',
      where: 'status = ? AND due_date <= ?',
      whereArgs: ['pending', date],
      orderBy: 'due_date ASC, stage ASC',
    );
    return rows.map(ReviewPlanModel.fromMap).toList();
  }

  Future<void> updatePlan(ReviewPlanModel plan) async {
    final db = await _db;
    await db.update('review_plans', plan.toMap(), where: 'id = ?', whereArgs: [plan.id]);
  }

  Future<void> saveRecord(ReviewRecordModel record) async {
    final db = await _db;
    await db.insert('review_records', record.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<WordProgressModel?> getProgress(String wordId) async {
    final db = await _db;
    final rows = await db.query('word_progress', where: 'word_id = ?', whereArgs: [wordId], limit: 1);
    if (rows.isEmpty) return null;
    return WordProgressModel.fromMap(rows.first);
  }

  Future<void> upsertProgress(WordProgressModel progress) async {
    final db = await _db;
    await db.insert('word_progress', progress.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<int> getCompletedReviewCount(String date) async {
    final db = await _db;
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS cnt FROM review_plans WHERE status = ? AND completed_at IS NOT NULL AND substr(completed_at,1,10)= ?',
      ['completed', date],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTotalMemorizedWordCount() async {
    final db = await _db;
    final result = await db.rawQuery('SELECT COUNT(*) AS cnt FROM word_progress WHERE first_learned_at IS NOT NULL');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTodayLearnedCount(String date) async {
    final db = await _db;
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS cnt FROM word_progress WHERE first_learned_at IS NOT NULL AND substr(first_learned_at,1,10)= ?',
      [date],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<List<Map<String, Object?>>> getWordProgressList() async {
    final db = await _db;
    return db.query('word_progress', orderBy: 'last_reviewed_at DESC');
  }

  Future<int> getTotalCorrectCount() async {
    final db = await _db;
    final result = await db.rawQuery('SELECT SUM(total_correct_count) AS cnt FROM word_progress');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTotalWrongCount() async {
    final db = await _db;
    final result = await db.rawQuery('SELECT SUM(total_wrong_count) AS cnt FROM word_progress');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTotalHintUsedCount() async {
    final db = await _db;
    final result = await db.rawQuery('SELECT SUM(total_hint_used_count) AS cnt FROM word_progress');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
