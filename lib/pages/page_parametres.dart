import 'package:flutter/material.dart';

class PageParametres extends StatelessWidget {
  const PageParametres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres"),
        backgroundColor: const Color.fromARGB(255, 62, 172, 189),
      ),
      // Liste défilante
      body: ListView(
        padding: const EdgeInsets.all(16),        // Marge 16px
        children: [
          // Ligne 1 : Notifications
          ListTile(
            leading: const Icon(Icons.notifications), // Icône gauche
            title: const Text("Notifications"),       // Titre
            trailing: Switch(                       
              value: true,                          // Activé
              onChanged: (v) {},                    // Action (vide)
            ),
          ),
          // Ligne 2 : Mode sombre
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text("Mode sombre"),
            trailing: Switch(
              value: false,                         // Désactivé
              onChanged: (v) {},
            ),
          ),
          // Ligne 3 : Langue
          
          
        ],
      ),
    );
  }
}
