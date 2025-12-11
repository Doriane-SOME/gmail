import 'package:flutter/material.dart';

class EndDrawerPerso extends StatelessWidget {
  const EndDrawerPerso({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // En-tête corrigé avec Container au lieu de DrawerHeader
          SizedBox(
            height: 80,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                 
                    Text(
                      "Menu",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Premier ListTile - Accueil (MODIFIÉ avec image à gauche)
          ListTile(
            tileColor: const Color.fromARGB(255, 195, 192, 230),
            leading: Image.asset(
              "assets/images/logo.jpg",
              height: 80,
              width: 80,
              errorBuilder: (context, error, stackTrace) => 
                  Icon(Icons.home, color: Color.fromARGB(255, 1, 6, 15), size: 24),
            ),
            title: const Text(
              "Accueil",
              style: TextStyle(color: Color.fromARGB(255, 1, 6, 15)),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(context, '/acceuil');
            },
          ),
          
          // Espace entre les éléments
          const SizedBox(height: 5),
          
          // Deuxième ListTile - Paramètres
          ListTile(
            tileColor: const Color.fromARGB(255, 195, 192, 230),
            title: Text(
              "Paramètres",
              style: TextStyle(color: Colors.blue),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(context, '/parametres');
            },
          ),
        ],
      ),
    );
  }
}
