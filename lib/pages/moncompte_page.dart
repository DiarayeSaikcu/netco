import 'package:flutter/material.dart';
class MyMoncomptePage extends StatefulWidget {
  const MyMoncomptePage({super.key, required this.title});

  final String title;

  @override
  State<MyMoncomptePage> createState() => _MyMoncompteState();
}

class _MyMoncompteState extends State<MyMoncomptePage> {
  @override
  Widget build(BuildContext context) {
    return _formScaffold(
      title: widget.title,
      fields: [
        TextFormField(
          decoration: const InputDecoration(
            labelText: "Nom",
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        TextFormField(
          decoration: const InputDecoration(
            labelText: "Email",
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}

Scaffold _formScaffold({
  required String title,
  required List<Widget> fields,
}) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ...fields,
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                // Action du bouton
              },
              child: const Text("Enregistrer",style: TextStyle(
                            color: Color.fromARGB(255, 242, 244, 242),
                            fontSize: 16),),
            ),
          ],
        ),
      ),
    ),
  );
}
