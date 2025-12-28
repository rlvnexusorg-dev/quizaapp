
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import './providers/data_provider.dart';
import './router.dart';
import './theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => DataProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Educational App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Or make this dynamic
      routerConfig: router,
    );
  }
}
