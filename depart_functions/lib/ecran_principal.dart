import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';

class EcranPrincipal extends StatefulWidget {
  const EcranPrincipal({super.key});

  @override
  State<EcranPrincipal> createState() => _EcranPrincipalState();
}

int? _resultat;

class _EcranPrincipalState extends State<EcranPrincipal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Cloud Functions'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            ElevatedButton(
              onPressed: () async {
                final reponse = await FirebaseFunctions.instance
                    .httpsCallable('doubler')
                    .call<int>({'nombre': 2234344});
                setState(() {
                  _resultat = reponse.data;
                });
              },
              child: const Text('Doubler'),
            ),
            const SizedBox(height: 16),
            Text('Résultat : $_resultat'),
          ],
        ),
      ),
    );
  }
}
