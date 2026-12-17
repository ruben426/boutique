import 'product.dart';

/// Ligne immuable représentant un produit et sa quantité dans le panier.
class LignePanier {
  const LignePanier(this.produit, this.quantite);

  final Product produit;
  final int quantite;

  /// Retourne une nouvelle ligne avec la quantité mise à jour.
  LignePanier avec(int q) => LignePanier(produit, q);

  /// Sérialise cette ligne en Map JSON pour la persistance locale.
  Map<String, dynamic> toJson() => {
        'produit': produit.toJson(),
        'quantite': quantite,
      };

  /// Reconstruit une [LignePanier] depuis un objet JSON.
  factory LignePanier.fromJson(Map<String, dynamic> j) => LignePanier(
        Product.fromJson(j['produit'] as Map<String, dynamic>),
        j['quantite'] as int,
      );
}
