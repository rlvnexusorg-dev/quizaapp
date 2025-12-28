
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/data_provider.dart';
import '../widgets/subject_card.dart';
import '../screens/chapter_screen.dart';

class SubjectScreen extends StatelessWidget {
  const SubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = Provider.of<DataProvider>(context).subjects;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subjects'),
      ),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (ctx, i) => SubjectCard(
          subject: subjects[i],
          onTap: () {
            if (!subjects[i].isLocked) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ChapterScreen(),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
