import 'package:cloud_firestore/cloud_firestore.dart';

class Chapter {
  final String id;
  final String title;
  final int questionCount;

  Chapter({
    required this.id,
    required this.title,
    required this.questionCount,
  });

  factory Chapter.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Chapter(
      id: snapshot.id,
      title: data['title'] ?? '',
      questionCount: data['questionCount'] ?? 0,
    );
  }
}
