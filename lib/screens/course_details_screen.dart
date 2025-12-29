import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../providers/data_provider.dart';
import '../widgets/subject_card.dart';

class CourseDetailsScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailsScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    final Course course = Provider.of<DataProvider>(context)
        .courses
        .firstWhere((course) => course.id == courseId);

    return Scaffold(
      appBar: AppBar(
        title: Text(course.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              course.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            Text(course.description),
            const SizedBox(height: 20),
            Text(
              'Subjects',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: course.subjects.length,
                itemBuilder: (context, index) {
                  final subject = course.subjects[index];
                  return SubjectCard(
                    subject: subject,
                    onTap: () {
                      debugPrint('Tapped on subject: ${subject.title}');
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
