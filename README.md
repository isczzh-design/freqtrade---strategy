# Review First Vocab

一个以“复习优先”为核心的 Flutter 背单词 App，面向雅思 / 托福备考用户。

## 技术栈

- Flutter
- Dart
- Riverpod
- SQLite (`sqflite`)
- Android APK 构建

## 已实现功能

- 今日任务首页：展示今日待复习、已完成复习、今日新学、总记忆单词数。
- 复习优先机制：当天有到期复习时，必须先完成复习再开始新词学习。
- 首次学习页：展示英文句子、目标词高亮、中文释义、句子翻译、发音按钮占位。
- 复习模式 A：英译中。
- 复习模式 B：中填英。
- 固定记忆曲线调度：第 2 / 4 / 7 / 15 / 30 天复习。
- SQLite 持久化：设置、复习计划、复习记录、单词进度、日统计。
- 设置页：每日新学数量、词库切换、是否显示句子翻译。
- 统计页：今日与累计核心数据。
- Mock 词库：雅思 / 托福样例词库，可替换为真实 API。

## 项目结构

```text
lib/
├── app/
├── core/
├── features/
│   ├── home/
│   ├── learning/
│   ├── review/
│   ├── settings/
│   ├── stats/
│   └── vocabulary/
└── mock_data/
```

## 运行说明

### 1. 安装 Flutter
确保本机已安装 Flutter 3.22+ 与 Android Studio / Android SDK。

### 2. 拉取依赖

```bash
flutter pub get
```

### 3. 运行 App

```bash
flutter run
```

如果连接的是 Android 设备或模拟器，将直接启动 App。

## 构建说明

### 调试构建

```bash
flutter build apk --debug
```

### Release APK

```bash
flutter build apk --release
```

生成文件通常位于：

```text
build/app/outputs/flutter-apk/app-release.apk
```

## APK 打包步骤

1. 安装 Flutter 和 Android SDK。
2. 在项目根目录执行 `flutter pub get`。
3. 确保 `flutter doctor` 全部通过。
4. 执行 `flutter build apk --release`。
5. 到 `build/app/outputs/flutter-apk/` 目录获取 APK。

## 说明

当前环境中未预装 Flutter SDK，因此本仓库代码已按 Flutter 工程结构组织，但需要在安装 Flutter 的机器上执行 `flutter pub get`、`flutter test` 与 `flutter build apk`。
