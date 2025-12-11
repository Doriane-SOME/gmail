
// IMPORTS

import 'package:flutter/material.dart';        // Widgets Flutter
import 'pages/page_accueil.dart';             // Page d'accueil
import 'pages/page_profil.dart';              // Page profil
import 'pages/page_parametres.dart';          // Page paramètres


// FONCTION PRINCIPALE

void main() {                                 
  runApp(const MonApplication());             // Pour le lancement de l'app
}


class MonApplication extends StatelessWidget { 
  const MonApplication({super.key});          // Constructeur

  @override                                  
  Widget build(BuildContext context) {        // Ceci permet de construire la page
    return MaterialApp(                      
      title: "Application INGC2 de la STAR",                     // Nom barre titre
      home: const PageAccueil(),              // Page par défaut
      routes: {                               // Routes navigation
        "/accueil": (context) => const PageAccueil(),     // Route accueil
        "/profil": (context) => const PageProfil(),       // Route profil
        "/parametres": (context) => const PageParametres(), // Route params
      },
    );
  }
}
