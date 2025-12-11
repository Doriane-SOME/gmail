import 'package:app_gmail/components/end_drawer_message.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 204, 88, 194),
        foregroundColor: Colors.white,
        title: const Text("App INGC2"),
        centerTitle: true,

        // Icône message qui ouvre le endDrawer
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.message),
            onPressed: () {
              // Ouvre le endDrawer (demi‑page à droite)
              Scaffold.of(context).openEndDrawer();
            },
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () => print("Recherche..."),
          ),
        ],
      ),

      // CORPS PRINCIPAL
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1ère image AVANT "Bienvenue"
            Image.asset(
              "assets/images/bit.jpg",
              height: 180,
              width: 180,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.home,
                      color: Color.fromARGB(255, 1, 6, 15), size: 24),
            ),

            const SizedBox(height: 20),

            // Texte de bienvenue
            const Text(
              "Bienvenue !",
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            const Text("Page d'accueil INGC2"),
            const Text(
              "Nous tenonss à remercier notre professeur pour ce cours que nous apprécions",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // 2ème image APRÈS les textes
            Image.asset(
              "assets/images/bitmo1.jpg",
              height: 180,
              width: 180,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.home,
                      color: Color.fromARGB(255, 1, 6, 15), size: 24),
            ),
          ],
        ),
      ),

      // BOUTON FLOTTANT
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, "/profil"),
        child: const Icon(Icons.person),
      ),

      // ICI on branche ton end_drawer_message
      endDrawer: const EndDrawerMessage(),
    );
  }
}
