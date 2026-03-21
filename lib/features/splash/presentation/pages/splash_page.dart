import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/bootstrap/app_bootstrap.dart';
import 'package:vocab_review_app/features/home/presentation/pages/today_task_page.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';

final appBootstrapProvider = Provider((ref) => AppBootstrap(
      settingsRepository: ref.watch(settingsRepositoryProvider),
      vocabularyRepository: ref.watch(vocabularyRepositoryProvider),
    ));

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  Object? _error;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() async {
      try {
        await ref.read(appBootstrapProvider).initialize();
        if (!mounted) return;
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const TodayTaskPage()));
      } catch (error) {
        if (!mounted) return;
        setState(() => _error = error);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.menu_book_rounded, size: 72, color: Colors.indigo),
              const SizedBox(height: 16),
              const Text('Review First Vocab', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(_error == null ? '正在初始化词库、数据库与今日任务…' : '初始化失败：$_error'),
              const SizedBox(height: 24),
              if (_error == null)
                const CircularProgressIndicator()
              else
                FilledButton(
                  onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const SplashPage())),
                  child: const Text('重试'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
