import 'package:cloud_firestore/cloud_firestore.dart';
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

  factory Course.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Course(
      id: snapshot.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      thumbnail: data['thumbnail'] ?? '',
      progress: (data['progress'] ?? 0.0).toDouble(),
      subjects: [], // You might need to fetch subjects separately
    );
  }
}
