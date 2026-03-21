import 'package:flutter/material.dart';
import 'package:vocab_review_app/features/home/presentation/pages/today_task_page.dart';

class VocabularyReviewApp extends StatelessWidget {
  const VocabularyReviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Review First Vocab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        appBarTheme: const AppBarTheme(centerTitle: true),
        useMaterial3: true,
      ),
      home: const TodayTaskPage(),
    );
  }
}
