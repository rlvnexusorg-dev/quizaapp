import './subject.dart';

class Course {
  final String id;
  final String title;
  final String description;
  final String thumbnail;
  final double progress;
  final List<Subject> subjects;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.progress,
    required this.subjects,
  });
}
