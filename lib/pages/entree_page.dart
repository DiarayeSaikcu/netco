import 'package:flutter/material.dart';
import 'dart:async';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter/services.dart';
import 'comptp_page.dart'; 
import '../admin/admin_login_page.dart';

class MyEntreePage extends StatefulWidget {
  const MyEntreePage({super.key, required this.title});
  final String title;

  @override
  State<MyEntreePage> createState() => _MyEntreePageState();
}

// Correction : le nom de la classe State doit correspondre à MyEntreePage
class _MyEntreePageState extends State<MyEntreePage> {
  final PageController _controller = PageController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Barre de statut transparente
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    // Timer pour changer automatiquement la page toutes les 3 secondes
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_controller.hasClients) return;

      int currentPage = _controller.page?.round() ?? 0;
      int nextPage = currentPage + 1;

      if (nextPage >= 3) {
        timer.cancel();
        goToNextPage();
        return;
      }

      _controller.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  // Fonction pour aller à MyComptpPage
  void goToNextPage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const MyComptpPage(),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onLongPress: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminLoginPage()),
              );
            },
            child: Image.asset('assets/images/lo.png'),
          ),
        ),
      ),
      body: Stack(
        children: [
          // PageView avec images
          PageView(
            controller: _controller,
            children: const [
              Image(
                  image: AssetImage('assets/smooth/sm1.png'),
                  fit: BoxFit.cover),
              Image(
                  image: AssetImage('assets/smooth/sm2.png'),
                  fit: BoxFit.cover),
              Image(
                  image: AssetImage('assets/smooth/sm3.png'),
                  fit: BoxFit.cover),
            ],
          ),
          // Contenu superposé
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Bienvenue dans NETCO',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(223, 36, 37, 36)),
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Ensemble pour un environnement plus propre et plus sain.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16, color: Color.fromARGB(223, 36, 37, 36)),
                  ),
                ),
                const SizedBox(height: 20),
                SmoothPageIndicator(
                  controller: _controller,
                  count: 3,
                  effect: const WormEffect(
                    dotColor: Color.fromARGB(223, 36, 37, 36),
                    activeDotColor: Color.fromARGB(223, 36, 37, 36),
                    dotHeight: 10,
                    dotWidth: 10,
                  ),
                ),
                const SizedBox(height: 30),
                // Bouton Continuer
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(223, 21, 114, 21),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        debugPrint("Bouton Continuer appuyé");
                        goToNextPage();
                      },
                      child: const Text(
                        'Continuer',
                        style: TextStyle(
                            fontSize: 18,
                            color: Color.fromARGB(223, 36, 37, 36)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}