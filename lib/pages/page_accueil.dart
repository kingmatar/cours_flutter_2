import 'package:flutter/material.dart';

// Widget de la page d'accueil
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold = structure de base pour Material Design
    return Scaffold(
      // Drawer = menu latéral qui peut s'ouvrir depuis la gauche
      drawer: Drawer(
        child: ListView(
          children: [
            // En-tête du Drawer
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.amber),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Menu"), Text("Autres")],
              ),
            ),
            // Premier élément : Accueil
            ListTile(
              onTap: () {
                // print sert à afficher un message dans la console pour debug
                print("Navigation vers la page d'accueil");
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-accueil",
                  (predicate) => false,
                );
                // pushNamedAndRemoveUntil supprime l'historique pour éviter de revenir en arrière
              },
              tileColor: Colors.amber.shade800, // Couleur de fond
              leading: Icon(Icons.home), // Icône à gauche
              title: Text("Accueil"), // Texte du menu
              trailing: Icon(Icons.chevron_right), // Icône à droite
            ),
            Divider(thickness: 5, height: 0), // Séparateur
            // Deuxième élément : Contact
            ListTile(
              onTap: () {
                print("Navigation vers la page de contact");
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-contact",
                  (predicate) => false,
                );
              },
              tileColor: Colors.amber.shade800,
              leading: Icon(Icons.home),
              title: Text("Contact"),
              trailing: Icon(Icons.chevron_right),
            ),
            Divider(thickness: 5, height: 0),
            // Troisième élément : Profil
            ListTile(
              onTap: () {
                print("Navigation vers la page de profil");
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-profil",
                  (predicate) => false,
                );
              },
              tileColor: Colors.amber.shade800,
              leading: Icon(Icons.home),
              title: Text("Profil"),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
      // Barre d'application en haut de l'écran
      appBar: AppBar(
        actions: [
          Icon(Icons.person), // Icône statique
          IconButton(
            onPressed: () {
              print("Vous avez cliqué sur paramètre");
              Navigator.pushNamed(context, "/page-parametre");
              // Navigation vers la page paramètre
            },
            icon: Icon(Icons.settings, color: Colors.white),
          ),
        ],
        backgroundColor: Colors.pink, // Couleur de fond AppBar
        foregroundColor: Colors.white, // Couleur du texte et icônes
        centerTitle: true, // Centrer le titre
        title: Text("Accueil"),
      ),
      // Corps de la page
      body: Center(
        // Center = centre le contenu
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centrer verticalement
          children: [
            Text(
              "Premier texte",
              style: TextStyle(
                color: const Color.fromARGB(255, 1, 66, 3),
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),
            Text("Un autre texte"), // Texte simple
            Container(
              width: 100,
              height: 100,
              // Decoration = stylisation du container
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.all(Radius.circular(10)), // Bords arrondis
                border: Border.all(
                  width: 3,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
