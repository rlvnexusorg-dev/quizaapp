
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/data_provider.dart';
import '../widgets/chapter_card.dart';
import '../screens/quiz_screen.dart';

class ChapterScreen extends StatelessWidget {
  const ChapterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chapters = Provider.of<DataProvider>(context).chapters;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapters'),
      ),
      body: ListView.builder(
        itemCount: chapters.length,
        itemBuilder: (ctx, i) => ChapterCard(
          chapter: chapters[i],
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const QuizScreen(),
              ),
            );
          },
        ),
      ),
    );
  }
}
