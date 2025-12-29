import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/subject.dart';
import '../models/chapter.dart';
import '../models/question.dart';

class DataProvider with ChangeNotifier {
  final List<Course> _courses = [];
  final List<Subject> _subjects = [];
  final List<Chapter> _chapters = [];
  final List<Question> _questions = [];

  List<Course> get courses => _courses;
  List<Subject> get subjects => _subjects;
  List<Chapter> get chapters => _chapters;
  List<Question> get questions => _questions;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> fetchCourses() async {
    try {
      final QuerySnapshot<Map<String, dynamic>> courseSnapshot = await _firestore.collection('courses').get();
      _courses.clear();
      _courses.addAll(courseSnapshot.docs.map((doc) => Course.fromFirestore(doc)).toList());
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching courses: $e');
    }
  }

  List<Course> searchCourses(String query) {
    return _courses
        .where((course) =>
            course.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
