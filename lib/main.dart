import 'package:flutter/material.dart';
import 'screens/start_screen';
import 'utils/constants.dart';


void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppConstants.primary),
        scaffoldBackgroundColor: AppConstants.background,
      ),
      home: const StartScreen(),
    );
  }
}
