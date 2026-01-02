import 'package:flutter/material.dart';

// Page des paramètres
class PageParametre extends StatelessWidget {
  const PageParametre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold fournit appBar et body
      appBar: AppBar(
        title: Text("Paramètre"),
      ),
      body: Center(
        // Centrer le contenu
        child: Text(
          "Contenu de page",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
