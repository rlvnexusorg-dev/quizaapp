
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../providers/data_provider.dart';
import '../models/course.dart';

class MyProgressScreen extends StatelessWidget {
  const MyProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataProvider = Provider.of<DataProvider>(context);
    final courses = dataProvider.courses;
    final completedCourses = courses.where((course) => course.progress == 1.0).toList();
    final overallProgress = courses.isNotEmpty ? courses.map((c) => c.progress).reduce((a, b) => a + b) / courses.length : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Progress'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Overall Progress',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            Center(
              child: CircularPercentIndicator(
                radius: 120.0,
                lineWidth: 13.0,
                animation: true,
                percent: overallProgress,
                center: Text(
                  '${(overallProgress * 100).toStringAsFixed(1)}%',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                footer: Text(
                  'You are doing great!',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'Completed Courses (${completedCourses.length})',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: completedCourses.length,
              itemBuilder: (context, index) {
                final course = completedCourses[index];
                return Card(
                  child: ListTile(
                    leading: Image.asset(course.thumbnail, width: 50, height: 50, fit: BoxFit.cover),
                    title: Text(course.title, style: Theme.of(context).textTheme.titleMedium),
                    trailing: const Icon(Icons.check_circle, color: Colors.green),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
