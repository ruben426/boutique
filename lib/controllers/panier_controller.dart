import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ligne_panier.dart';
import '../models/product.dart';

/// Contrôleur GetX gérant le panier d'achats avec persistance locale.
class PanierController extends GetxController {
  static const _cle = 'panier_lignes';

  final lignes = <LignePanier>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initialiser();
  }

  Future<void> _initialiser() async {
    await _charger();
    ever(lignes, (_) => _sauvegarder());
  }

  Future<void> _charger() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cle);
      if (raw != null) {
        final List<dynamic> data = jsonDecode(raw) as List<dynamic>;
        lignes.assignAll(
          data.map((e) => LignePanier.fromJson(e as Map<String, dynamic>)),
        );
      }
    } catch (_) {
      // Ignore si SharedPreferences n'est pas disponible (ex: tests unitaires).
    }
  }

  Future<void> _sauvegarder() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(lignes.map((l) => l.toJson()).toList());
      await prefs.setString(_cle, encoded);
    } catch (_) {
      // Ignore en environnement sans canal plateforme.
    }
  }

  /// Nombre total d'articles dans le panier.
  int get nombre => lignes.fold<int>(0, (n, l) => n + l.quantite);

  /// Montant total du panier.
  double get total =>
      lignes.fold<double>(0, (s, l) => s + l.produit.price * l.quantite);

  /// Ajoute une unité du produit [p] au panier.
  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) {
      lignes.add(LignePanier(p, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  /// Retire une unité du produit [p] du panier, ou supprime la ligne à 0.
  void retirer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  /// Vide intégralement le panier.
  void vider() => lignes.clear();
}
