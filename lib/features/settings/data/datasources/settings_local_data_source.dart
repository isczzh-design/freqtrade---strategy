import 'package:vocab_review_app/core/database/app_database.dart';
import 'package:vocab_review_app/features/settings/data/models/app_settings_model.dart';

class SettingsLocalDataSource {
  Future<AppSettingsModel> getSettings() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('settings', where: 'id = 1', limit: 1);
    return AppSettingsModel.fromMap(rows.first);
  }

  Future<void> updateSettings(AppSettingsModel settings) async {
    final db = await AppDatabase.instance.database;
    await db.update('settings', settings.toMap(), where: 'id = 1');
  }
}
