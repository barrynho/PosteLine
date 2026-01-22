import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const ConcoursApp());
}

class ConcoursApp extends StatelessWidget {
  const ConcoursApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Concours Nationaux',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey.shade100,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),

      // 👉 PAGE D’ACCUEIL AU LANCEMENT
      home: HomePage(),
    );
  }
}