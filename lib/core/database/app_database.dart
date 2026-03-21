import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'vocab_review.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE vocabulary_sources (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            code TEXT NOT NULL UNIQUE,
            type TEXT NOT NULL,
            base_url TEXT,
            is_enabled INTEGER NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE words (
            id TEXT PRIMARY KEY,
            word TEXT NOT NULL,
            chinese_meaning TEXT NOT NULL,
            phonetic TEXT,
            audio_url TEXT,
            category TEXT NOT NULL,
            difficulty INTEGER,
            source_id TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE example_sentences (
            id TEXT PRIMARY KEY,
            word_id TEXT NOT NULL,
            english_sentence TEXT NOT NULL,
            chinese_translation TEXT NOT NULL,
            target_word TEXT NOT NULL,
            sort_order INTEGER NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE settings (
            id INTEGER PRIMARY KEY,
            daily_new_word_count INTEGER NOT NULL,
            selected_source_code TEXT NOT NULL,
            pronunciation_type TEXT NOT NULL,
            show_sentence_translation INTEGER NOT NULL,
            review_first_required INTEGER NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE review_plans (
            id TEXT PRIMARY KEY,
            word_id TEXT NOT NULL,
            stage INTEGER NOT NULL,
            due_date TEXT NOT NULL,
            status TEXT NOT NULL,
            mode_a_completed INTEGER NOT NULL,
            mode_b_completed INTEGER NOT NULL,
            hint_used_count INTEGER NOT NULL,
            completed_at TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE review_records (
            id TEXT PRIMARY KEY,
            word_id TEXT NOT NULL,
            review_plan_id TEXT,
            mode TEXT NOT NULL,
            user_answer TEXT,
            correct_answer TEXT NOT NULL,
            is_correct INTEGER NOT NULL,
            hint_used INTEGER NOT NULL,
            reviewed_at TEXT NOT NULL,
            duration_ms INTEGER
          )
        ''');
        await db.execute('''
          CREATE TABLE word_progress (
            word_id TEXT PRIMARY KEY,
            first_learned_at TEXT,
            last_reviewed_at TEXT,
            current_stage INTEGER NOT NULL,
            total_review_count INTEGER NOT NULL,
            total_correct_count INTEGER NOT NULL,
            total_wrong_count INTEGER NOT NULL,
            total_hint_used_count INTEGER NOT NULL,
            mastery_status TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE daily_stats (
            date TEXT PRIMARY KEY,
            review_due_count INTEGER NOT NULL,
            review_completed_count INTEGER NOT NULL,
            new_learned_count INTEGER NOT NULL,
            total_answered_count INTEGER NOT NULL,
            total_correct_count INTEGER NOT NULL,
            total_wrong_count INTEGER NOT NULL,
            total_hint_used_count INTEGER NOT NULL,
            study_duration_ms INTEGER NOT NULL,
            streak_days INTEGER NOT NULL
          )
        ''');
        await db.insert('settings', {
          'id': 1,
          'daily_new_word_count': 10,
          'selected_source_code': 'ielts',
          'pronunciation_type': 'us',
          'show_sentence_translation': 1,
          'review_first_required': 1,
        });
        await db.insert('vocabulary_sources', {
          'id': 'source_ielts',
          'name': 'IELTS',
          'code': 'ielts',
          'type': 'mock',
          'base_url': null,
          'is_enabled': 1,
        });
        await db.insert('vocabulary_sources', {
          'id': 'source_toefl',
          'name': 'TOEFL',
          'code': 'toefl',
          'type': 'mock',
          'base_url': null,
          'is_enabled': 1,
        });
      },
    );
  }
}
