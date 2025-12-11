//importation du package material de flutter pour utiliser les widgets materiels

import 'package:app_gmail/components/end_drawer_perso.dart';
import 'package:flutter/material.dart';

//creation de la page Profil qui etend StatelessWidget dont les widgets sont immuables
class PageProfil extends StatelessWidget {
  const PageProfil({super.key});
  //lorsque dans le widjet si tout est constant on peut mettre const avant le widget
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //drawer permet definir un menu deroulant
      endDrawer: EndDrawerPerso(),

      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 157, 85, 179),
        title: const Text("Profil"),
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [Text("La page est conçue pour regrouper "
           "les  différentes informations de l'utilisateur")],
        ),
     ),
  );
}
}