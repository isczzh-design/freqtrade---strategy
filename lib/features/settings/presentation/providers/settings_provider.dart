import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';
import 'package:vocab_review_app/features/settings/domain/entities/app_settings.dart';

final settingsProvider = FutureProvider<AppSettings>((ref) {
  return ref.watch(settingsRepositoryProvider).getSettings();
});

final settingsControllerProvider = Provider((ref) => SettingsController(ref));

class SettingsController {
  SettingsController(this.ref);
  final Ref ref;

  Future<void> save(AppSettings settings) async {
    await ref.read(settingsRepositoryProvider).updateSettings(settings);
    ref.invalidate(settingsProvider);
    ref.invalidate(todayTaskProvider);
  }
}
