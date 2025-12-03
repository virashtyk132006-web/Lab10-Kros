// lib/main.dart

import 'package:flutter/material.dart';
// Імпорт FirstScreen.dart, щоб отримати доступ до FirstScreen
import 'package:lab10/Widgets/FirstScreen.dart';
// Примітка: 'lab10' - це назва Вашого проекту

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const FirstScreen(),
    );
  }
}