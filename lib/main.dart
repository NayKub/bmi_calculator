// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BmiApp());
}

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF2C4AC7),
        primaryColor: const Color(0xFF2C4AC7),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white, fontFamily: 'Sans', fontWeight: FontWeight.w300),
          bodyMedium: TextStyle(color: Colors.white, fontFamily: 'Sans', fontWeight: FontWeight.w300),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}