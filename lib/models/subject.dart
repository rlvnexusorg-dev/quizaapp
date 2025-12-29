import 'package:cloud_firestore/cloud_firestore.dart';

class Subject {
  final String id;
  final String title;
  final String description;
  final String thumbnail;
  final bool isLocked;

  Subject({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.isLocked,
  });

  factory Subject.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Subject(
      id: snapshot.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      thumbnail: data['thumbnail'] ?? '',
      isLocked: data['isLocked'] ?? true,
    );
  }
}
