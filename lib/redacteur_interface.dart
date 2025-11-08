import 'package:flutter/material.dart';
import '../database/database_manager.dart';
import '../modele/redacteur.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();

  List<Redacteur> redacteurs = [];
  final dbManager = DatabaseManager.instance;

  @override
  void initState() {
    super.initState();
    _chargerRedacteurs();
  }

  Future<void> _chargerRedacteurs() async {
    final data = await dbManager.getAllRedacteurs();
    if (mounted) {
      setState(() {
        redacteurs = data;
      });
    }
  }

  Future<void> _ajouterRedacteur() async {
    if (_nomController.text.isEmpty ||
        _prenomController.text.isEmpty ||
        _emailController.text.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Veuillez remplir tous les champs")),
        );
      }
      return;
    }

    final redacteur = Redacteur(
      nom: _nomController.text,
      prenom: _prenomController.text,
      email: _emailController.text,
    );

    await dbManager.insertRedacteur(redacteur);

    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();

    if (!mounted) return;
    await _chargerRedacteurs();
  }

  void _modifierRedacteur(Redacteur r) {
    _nomController.text = r.nom;
    _prenomController.text = r.prenom;
    _emailController.text = r.email;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Modifier un rédacteur"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _prenomController,
              decoration: const InputDecoration(labelText: 'Prénom'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () async {
              final newR = Redacteur(
                id: r.id,
                nom: _nomController.text,
                prenom: _prenomController.text,
                email: _emailController.text,
              );

              await dbManager.updateRedacteur(newR);

              if (ctx.mounted) Navigator.pop(ctx);
              if (!mounted) return;

              await _chargerRedacteurs();

              _nomController.clear();
              _prenomController.clear();
              _emailController.clear();
            },
            child: const Text("Enregistrer"),
          ),
        ],
      ),
    );
  }

  void _supprimerRedacteur(int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirmation"),
        content: const Text("Supprimer ce rédacteur ?"),
        actions: [
          TextButton(
            onPressed: () {
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () async {
              await dbManager.deleteRedacteur(id);

              if (ctx.mounted) Navigator.pop(ctx);
              if (!mounted) return;

              await _chargerRedacteurs();
            },
            child: const Text("Supprimer"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des rédacteurs"),
        backgroundColor: Colors.pink,
        actions: const [Icon(Icons.search)],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _prenomController,
              decoration: const InputDecoration(labelText: 'Prénom'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Ajouter un Rédacteur"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: _ajouterRedacteur,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: redacteurs.length,
                itemBuilder: (context, index) {
                  final r = redacteurs[index];
                  return Card(
                    child: ListTile(
                      title: Text("${r.nom} ${r.prenom}"),
                      subtitle: Text(r.email),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () => _modifierRedacteur(r),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _supprimerRedacteur(r.id!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
