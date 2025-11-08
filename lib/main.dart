import 'dart:io';
import 'package:flutter/material.dart';
import 'redacteur_interface.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔹 Initialisation SQLite pour Desktop uniquement
  if (!Platform.isAndroid && !Platform.isIOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  runApp(const MonAppli());
}

// ---------------- APPLICATION PRINCIPALE ----------------
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
    );
  }
}

// ---------------- PAGE D’ACCUEIL ----------------
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    const Color roseFuchsia = Color(0xFFE91E63);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: roseFuchsia,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image principale
            Image.asset(
              'assets/images/magazineInfo.jpeg',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const PartieTitre(),
            const PartieTexte(),
            const PartieIcone(),
            const PartieRubrique(),
            const SizedBox(height: 30),

            // 🔹 Bouton centré et élégant
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RedacteurInterface(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: roseFuchsia,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30, // largeur du bouton
                      vertical: 14, // hauteur du bouton
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    shadowColor: Colors.pinkAccent,
                    elevation: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.people, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Rédacteurs',
                          overflow: TextOverflow.ellipsis, // évite overflow
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ---------------- PARTIE TITRE ----------------
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bienvenue au Magazine Infos",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Votre magazine numérique, votre source d’inspiration",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- PARTIE TEXTE ----------------
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: const Text(
        "Magazine Infos est bien plus qu’un simple magazine d’informations. "
        "C’est votre passerelle vers le monde, une source inestimable de connaissances "
        "et d’actualités soigneusement sélectionnées pour vous éclairer sur les enjeux "
        "mondiaux, la culture, la science, la mode et même le divertissement (les jeux).",
        textAlign: TextAlign.justify,
        style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
      ),
    );
  }
}

// ---------------- PARTIE ICONE ----------------
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _IconeItem(icone: Icons.phone, texte: "TEL"),
          _IconeItem(icone: Icons.email, texte: "MAIL"),
          _IconeItem(icone: Icons.share, texte: "PARTAGE"),
        ],
      ),
    );
  }
}

class _IconeItem extends StatelessWidget {
  final IconData icone;
  final String texte;

  const _IconeItem({required this.icone, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icone, color: Colors.pink),
        const SizedBox(height: 5),
        Text(
          texte,
          style: const TextStyle(
            color: Colors.pink,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// ---------------- PARTIE RUBRIQUE ----------------
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/mode.jpeg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/presse.jpeg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
