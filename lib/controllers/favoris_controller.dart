import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Contrôleur GetX gérant les produits favoris avec persistance locale.
class FavorisController extends GetxController {
  static const _cle = 'favoris_ids';

  final ids = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _initialiser();
  }

  Future<void> _initialiser() async {
    await _charger();
    ever(ids, (_) => _sauvegarder());
  }

  Future<void> _charger() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_cle);
      if (saved != null) {
        ids.addAll(saved.map(int.parse));
      }
    } catch (_) {
      // Ignore si SharedPreferences n'est pas disponible (ex: tests unitaires).
    }
  }

  Future<void> _sauvegarder() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_cle, ids.map((id) => id.toString()).toList());
    } catch (_) {
      // Ignore en environnement sans canal plateforme.
    }
  }

  /// Indique si le produit [id] est dans les favoris.
  bool estFavori(int id) => ids.contains(id);

  /// Nombre total de favoris.
  int get nombre => ids.length;

  /// Ajoute ou retire le produit [id] des favoris.
  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id);
  }
}
