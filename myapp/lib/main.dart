import 'package:flutter/material.dart';

// Point d'entrée principal de l'application
void main() => runApp(BizzCardApp());

// Widget principal de l'application
class BizzCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BizzCard', // Titre de l'application
      home: Scaffold(
        // Scaffold fournit la structure de base : AppBar + Body
        appBar: AppBar(
          title: Text('BizzCard'), // Titre dans la barre d'application
          backgroundColor: Colors.blueAccent, // Couleur de fond de l'AppBar
          actions: [ // Icônes à droite de l'AppBar
            Icon(Icons.phone),
            SizedBox(width: 10),
            Icon(Icons.email),
            SizedBox(width: 10),
          ],
        ),

        // Corps de la page : la carte de visite centrée
        body: Center(
          child: Card(
            margin: EdgeInsets.all(16), // Marge autour de la carte
            elevation: 10, // Ombre de la carte (effet d'élévation)
            child: Padding(
              padding: const EdgeInsets.all(20.0), // Rembourrage intérieur
              child: Column(
                mainAxisSize: MainAxisSize.min, // Prend le minimum d'espace vertical
                children: <Widget>[
                  // Image de profil circulaire
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/profile.jpg'), // Image locale
                  ),
                  SizedBox(height: 10), // Espace vertical

                  // Nom complet en gras et grand
                  Text(
                    'Marietou Koné',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Autres informations : âge, téléphone, e-mail
                  Text(
                    'Âge : 25',
                    style: TextStyle(fontSize: 20),
                  ),
                  Text(
                    '📞 +221 77 123 45 67',
                    style: TextStyle(fontSize: 20),
                  ),
                  Text(
                    '✉️ marietou@example.com',
                    style: TextStyle(fontSize: 20),
                  ),

                  SizedBox(height: 20), // Espace avant le QR code

                  // QR code (image statique)

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
