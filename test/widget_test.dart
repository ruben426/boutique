import 'package:boutique/controllers/favoris_controller.dart';
import 'package:boutique/widgets/ecran_erreur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FavorisController bascule un favori et met à jour le compteur', () {
    final favoris = FavorisController();
    expect(favoris.nombre, 0);

    favoris.basculer(1);
    expect(favoris.estFavori(1), isTrue);
    expect(favoris.nombre, 1);

    favoris.basculer(1);
    expect(favoris.estFavori(1), isFalse);
    expect(favoris.nombre, 0);
  });

  testWidgets('EcranErreur affiche le message et déclenche onRetry', (
    WidgetTester tester,
  ) async {
    var relance = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EcranErreur(
            message: 'Impossible de charger les produits',
            onRetry: () => relance = true,
          ),
        ),
      ),
    );

    expect(find.text('Impossible de charger les produits'), findsOneWidget);
    await tester.tap(find.text('Réessayer'));
    expect(relance, isTrue);
  });
}
