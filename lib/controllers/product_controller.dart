import 'package:get/get.dart';
import '../models/product.dart';
import '../services/product_api.dart';

/// Contrôleur GetX gérant le chargement et la liste des produits.
class ProductController extends GetxController {
  ProductController(this._api);

  final ProductApi _api;

  final produits = <Product>[].obs;
  final chargement = false.obs;
  final erreur = RxnString();

  @override
  void onInit() {
    super.onInit();
    rafraichir();
  }

  /// Charge ou rafraîchit la liste des produits depuis l'API.
  Future<void> rafraichir() async {
    chargement.value = true;
    erreur.value = null;
    try {
      produits.assignAll(await _api.fetchAll());
    } catch (e) {
      erreur.value = 'Impossible de charger les produits';
    } finally {
      chargement.value = false;
    }
  }
}
