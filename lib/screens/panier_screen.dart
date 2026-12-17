import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/panier_controller.dart';

/// Écran affichant le contenu du panier, les quantités, le total et le bouton Commander.
class PanierScreen extends StatelessWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Get.find<PanierController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier')),
      body: Obx(
        () => p.lignes.isEmpty
            ? const Center(child: Text('Votre panier est vide'))
            : ListView(
                children: [
                  for (final l in p.lignes)
                    ListTile(
                      title: Text(l.produit.title, maxLines: 1),
                      subtitle: Text(
                        '${l.quantite} × ${l.produit.price.toStringAsFixed(2)} \$',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => p.retirer(l.produit),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => p.ajouter(l.produit),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
      ),
      bottomNavigationBar: Obx(
        () => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total : ${p.total.toStringAsFixed(2)} \$',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                FilledButton.icon(
                  onPressed: p.lignes.isEmpty
                      ? null
                      : () {
                          p.vider();
                          Get.snackbar('Commande', 'Commande validée !');
                        },
                  icon: const Icon(Icons.check),
                  label: const Text('Commander'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
