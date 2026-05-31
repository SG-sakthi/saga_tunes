import 'package:flutter/material.dart';
import 'package:sagatunes/pages/home_page.dart';
import 'package:sagatunes/theme/app_theme.dart';

void main() {
  runApp(const SagaApp());
}

class SagaApp extends StatelessWidget {
  const SagaApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home:const HomePage(),
    );
  }
}

