import 'package:flutter/material.dart';
import 'package:movies/core/Utils/app_strings.dart';
import 'core/services/services_locator.dart';
import 'movies/persentation/screens/test_screen.dart';

void main() {
  ServicesLocator.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1C1C1E),
      ),
      home: const TestScreen(),
    );
  }
}


