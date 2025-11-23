import 'package:flutter/material.dart';
import 'package:frontend/home_page.dart'; // Importe votre nouvelle page

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartMelon',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false, // Cache la bannière "Debug"
      home: const HomePage(), // Définit HomePage comme page de démarrage !
    );
  }
}
