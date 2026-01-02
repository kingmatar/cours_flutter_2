import 'package:app_flutter_1/pages/page_accueil.dart';
import 'package:app_flutter_1/pages/page_contact.dart';
import 'package:app_flutter_1/pages/page_parametre.dart';
import 'package:app_flutter_1/pages/page_profil.dart';
import 'package:flutter/material.dart';

// Fonction principale : point d'entrée de l'application Flutter
void main() {
  runApp(MonApplication());
  // runApp prend en argument le widget racine de l'application
  // Ici, c'est notre classe MonApplication qui va gérer toute l'app
}

// Widget racine de l'application
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp = widget qui fournit toutes les fonctionnalités Material Design
    return MaterialApp(
      title: "M1 SSIM", // Titre de l'application
      home: PageAccueil(), // Page affichée par défaut au lancement
      routes: {
        // Définition des routes nommées pour naviguer facilement entre les pages
        "/page-accueil": (context) => PageAccueil(),
        "/page-contact": (context) => PageContact(),
        "/page-profil": (context) => PageProfil(),
        "/page-parametre": (context) => PageParametre(),
      },
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),
      // Gestion des routes inconnues : si l'utilisateur tente une route inexistante
    );
  }
}
