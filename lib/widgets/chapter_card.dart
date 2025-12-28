
import 'package:flutter/material.dart';
import '../models/chapter.dart';

class ChapterCard extends StatelessWidget {
  final Chapter chapter;
  final VoidCallback onTap;

  const ChapterCard({super.key, required this.chapter, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        title: Text(chapter.title),
        subtitle: Text('${chapter.questionCount} questions'),
        onTap: onTap,
      ),
    );
  }
}
