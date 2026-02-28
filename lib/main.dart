import 'package:flutter/material.dart';
import 'package:netco/pages/entree_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Netco',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(225, 17, 98, 20),
        ),
        useMaterial3: true,
      ),
      home: const MyEntreePage(title: 'Entree'),


    );
  }
}

