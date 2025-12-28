
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/screens/course_details_screen.dart';
import 'package:myapp/screens/get_premium_screen.dart';
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/my_progress_screen.dart';
import 'package:myapp/screens/profile_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/course_details/:id',
      builder: (context, state) => CourseDetailsScreen(courseId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/my_progress',
      builder: (context, state) => const MyProgressScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/get_premium',
      builder: (context, state) => const GetPremiumScreen(),
    ),
  ],
);
