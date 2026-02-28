import 'package:flutter/material.dart';
import 'entreprise_page.dart';
import 'menagee_page.dart';

class MyComptpPage extends StatefulWidget {
  const MyComptpPage({super.key});

  @override
  State<MyComptpPage> createState() => _MyComptpPageState();
}

class _MyComptpPageState extends State<MyComptpPage> {
  String? selectedType;

  Widget buildAccountType(String image, String label, double gridWidth) {
    final bool isSelected = selectedType == label;
    final double size = gridWidth * 0.6; // taille responsive de l'icône

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = label;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: isSelected ? Colors.green.shade100 : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? Colors.green : Colors.transparent,
                width: 2,
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.account_circle, size: 40, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12))
        ],
      ),
    );
  }

  void goNext() {
    if (selectedType == null) return;

    Widget page;

    switch (selectedType) {
      case "Entreprise":
        page = const EntreprisePage();
        break;
      case "Ménage":
        page = const MenageePage();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double gridWidth = (screenWidth - 55) / 2; // largeur d’une cellule + marges

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text("Mon Compte"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Contenu scrollable
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Logo responsive
                    Image.asset(
                      "assets/images/lo.png",
                      height: screenWidth * 0.2,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.eco, size: 60, color: Colors.green),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "Choisissez votre type de compte :",
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 20),

                    // GridView responsive
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      children: [
                        buildAccountType("assets/images/officelo.png", "Entreprise", gridWidth),
                        buildAccountType("assets/images/houselo.png", "Ménage", gridWidth),
                      ],
                    ),
                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),

            // Boutons fixes en bas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: selectedType == null ? null : goNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 18, 75, 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Continuer",
                        style: TextStyle(
                            color: Color.fromARGB(255, 242, 244, 242),
                            fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: const [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("Ou"),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 45,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1877F2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        print("Connexion Facebook");
                      },
                      icon: const Icon(Icons.facebook, color: Colors.white),
                      label: const Text(
                        "Connexion avec Facebook",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 45,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        print("Connexion Google");
                      },
                      icon: Image.asset(
                        "assets/images/google.png",
                        height: 18,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.error, size: 18),
                      ),
                      label: const Text(
                        "Se connecter avec Google",
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}