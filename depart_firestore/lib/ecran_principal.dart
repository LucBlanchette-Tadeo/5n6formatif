import 'dart:io';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EcranPrincipal extends StatefulWidget {
  const EcranPrincipal({super.key});

  @override
  State<EcranPrincipal> createState() => _EcranPrincipalState();
}

class _EcranPrincipalState extends State<EcranPrincipal> {
  String _message = 'Aucun test effectué.';
  XFile? _image;

  final TextEditingController _nombreController = TextEditingController();
  // Les deux méthodes suivantes servent seulement à vérifier que les
  // émulateurs répondent. À remplacer par ce qui est demandé dans l'énoncé.

  Future<void> _testerFirestore() async {
    await _tester('Firestore', () async {
      final doc = await FirebaseFirestore.instance.collection('trash').add({
        'heure': DateTime.now().toIso8601String(),
      });
      return 'document ${doc.path}';
    });
  }

  Future<void> _testerStorage() async {
    await _tester('Storage', () async {
      final nom = DateTime.now().millisecondsSinceEpoch;
      final ref = FirebaseStorage.instance.ref('trash/$nom.txt');
      await ref.putString('Bonjour Storage');
      return 'fichier ${ref.fullPath}';
    });
  }

  Future<void> _tester(String service, Future<String> Function() test) async {
    _afficher('$service : en cours...');
    try {
      // Sans émulateur, Firebase réessaie en silence : on limite l'attente.
      final resultat = await test().timeout(const Duration(seconds: 10));
      _afficher('$service OK : $resultat');
    } catch (e) {
      _afficher('$service ERREUR (les émulateurs sont-ils démarrés ?) : $e');
    }
  }

  void _afficher(String message) {
    if (!mounted) return;
    setState(() {
      _message = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Final formatif'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(flex: 4, child: Container(color: Colors.red)),
                  Expanded(flex: 2, child: Container(color: Colors.orange)),
                  Expanded(flex: 1, child: Container(color: Colors.yellow)),
                  Expanded(flex: 1, child: Container(color: Colors.pink)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nombreController,
              decoration: InputDecoration(
                labelText: 'Nombre entier',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final nombre = int.tryParse(_nombreController.text);
                if (nombre == null) return;
                FirebaseFirestore.instance.collection('nombres').add({
                  'valeur': nombre,
                });
              },
              child: const Text("Ajouter"),
            ),
            const SizedBox(height: 8),
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.blue,
                      child: Center(child: Text("2 fois plus haut")),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Center(
                            child: ElevatedButton(
                              onPressed: () {},
                              child: Text('Bouton'),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            color: Colors.green,
                            child: Center(child: Text("marge : 16")),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final image = await ImagePicker().pickImage(
            source: ImageSource.gallery,
          );
          if (image == null) return;
          setState(() {
            _image = image;
          });
          await FirebaseStorage.instance
              .ref('Blanchette-Tadeo Luc')
              .putFile(File(image.path));
        },
        child: const Text("+"),
      ),
      drawer: Drawer(
        child: Center(
          child: _image == null
              ? Text("image ici")
              : Image.file(File(_image!.path)),
        ),
      ),
    );
  }
}
