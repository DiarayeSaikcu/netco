import 'package:flutter/material.dart';

class MyAccueilPage extends StatelessWidget {
  const MyAccueilPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: const Center(
        child: Text(
          'Page d’accueil',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
