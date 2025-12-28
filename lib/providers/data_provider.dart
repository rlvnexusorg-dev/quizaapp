
import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/subject.dart';
import '../models/chapter.dart';
import '../models/question.dart';

class DataProvider with ChangeNotifier {
  final List<Course> _courses = [
    Course(
        id: 'c1',
        title: 'Mathematics',
        description: 'Learn the basics of mathematics.',
        thumbnail: 'assets/images/math_thumbnail.png',
        progress: 0.5,
        subjects: []),
    Course(
        id: 'c2',
        title: 'Science',
        description: 'Explore the world of science.',
        thumbnail: 'assets/images/science_thumbnail.png',
        progress: 0.8,
        subjects: []),
  ];

  final List<Subject> _subjects = [
    Subject(
      id: 's1',
      title: 'Algebra',
      description: 'Learn about algebraic expressions.',
      thumbnail: 'assets/images/algebra_thumbnail.png',
      isLocked: false,
    ),
    Subject(
      id: 's2',
      title: 'Geometry',
      description: 'Discover the world of shapes.',
      thumbnail: 'assets/images/geometry_thumbnail.png',
      isLocked: true,
    ),
  ];

  final List<Chapter> _chapters = [
    Chapter(id: 'ch1', title: 'Introduction to Algebra', questionCount: 10),
    Chapter(id: 'ch2', title: 'Equations and Inequalities', questionCount: 15),
  ];

  final List<Question> _questions = [
    Question(
      id: 'q1',
      question: 'What is 2 + 2?',
      options: ['3', '4', '5', '6'],
      correctAnswer: '4',
    ),
    Question(
      id: 'q2',
      question: 'What is the capital of France?',
      options: ['London', 'Paris', 'Berlin', 'Madrid'],
      correctAnswer: 'Paris',
    ),
  ];

  List<Course> get courses => _courses;
  List<Subject> get subjects => _subjects;
  List<Chapter> get chapters => _chapters;
  List<Question> get questions => _questions;

  List<Course> searchCourses(String query) {
    return _courses
        .where((course) =>
            course.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
