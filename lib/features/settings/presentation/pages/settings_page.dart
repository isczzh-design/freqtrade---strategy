import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/features/settings/presentation/providers/settings_provider.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  int? _dailyCount;
  String? _sourceCode;
  bool? _showTranslation;
  String? _pronunciationType;

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: settings.when(
        data: (data) {
          _dailyCount ??= data.dailyNewWordCount;
          _sourceCode ??= data.selectedSourceCode;
          _showTranslation ??= data.showSentenceTranslation;
          _pronunciationType ??= data.pronunciationType;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              DropdownButtonFormField<int>(
                initialValue: _dailyCount,
                decoration: const InputDecoration(labelText: '每日新学数量'),
                items: const [5, 10, 15, 20]
                    .map((e) => DropdownMenuItem<int>(value: e, child: Text('$e 个')))
                    .toList(),
                onChanged: (value) => setState(() => _dailyCount = value),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _sourceCode,
                decoration: const InputDecoration(labelText: '词库选择'),
                items: const [
                  DropdownMenuItem(value: 'ielts', child: Text('雅思')),
                  DropdownMenuItem(value: 'toefl', child: Text('托福')),
                ],
                onChanged: (value) => setState(() => _sourceCode = value),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                value: _showTranslation ?? true,
                onChanged: (value) => setState(() => _showTranslation = value),
                title: const Text('学习页显示整句翻译'),
              ),
              DropdownButtonFormField<String>(
                initialValue: _pronunciationType,
                decoration: const InputDecoration(labelText: '发音设置'),
                items: const [
                  DropdownMenuItem(value: 'us', child: Text('美音')),
                ],
                onChanged: (value) => setState(() => _pronunciationType = value),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () async {
                  await ref.read(settingsControllerProvider).save(
                        data.copyWith(
                          dailyNewWordCount: _dailyCount,
                          selectedSourceCode: _sourceCode,
                          showSentenceTranslation: _showTranslation,
                          pronunciationType: _pronunciationType,
                        ),
                      );
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('设置已保存')),
                  );
                },
                child: const Text('保存设置'),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('加载失败：$error')),
      ),
    );
  }
}
