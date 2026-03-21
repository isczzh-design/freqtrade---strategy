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
- 启动初始化页：启动时自动初始化数据库并将 mock 词库写入本地 SQLite 缓存。

## 项目结构

```text
android/
lib/
├── bootstrap/
├── app/
├── core/
├── features/
│   ├── splash/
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
确保本机已安装 Flutter 3.22+、Android Studio、Android SDK，并且 `flutter doctor` 无红色错误。

### 2. 拉取依赖

```bash
flutter pub get
```

### 3. 运行 App

```bash
flutter run
```

如果连接的是 Android 设备或模拟器，将直接启动 App。首次启动会进入 Splash 初始化页，并将雅思 / 托福 mock 词库写入 SQLite。

### 4. 运行测试

```bash
flutter test
```

### 5. 静态检查

```bash
flutter analyze
```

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

## 没有本地 Flutter 环境怎么办

如果你本地没有 Flutter / Android SDK，可以直接使用仓库内置的 GitHub Actions 工作流：

1. 把仓库推到 GitHub。
2. 进入 **Actions** 页面。
3. 选择 **Android APK CI**。
4. 点击 **Run workflow** 手动触发，或者向 `main` / `master` / `work` 分支推送代码。
5. 等待工作流完成后，在本次运行的 **Artifacts** 中下载 `review-first-vocab-apk`。

该工作流会自动执行：

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

对应工作流文件：

```text
.github/workflows/android-apk.yml
```

## 说明

当前仓库已经补齐为更接近标准 Flutter App 的目录结构，但如果你的执行环境没有 Flutter SDK / Android SDK，仍然需要在本地开发机上执行 `flutter pub get`、`flutter analyze`、`flutter test` 与 `flutter build apk --release` 完成最终验证。
