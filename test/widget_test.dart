import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:conours/main.dart';

void main() {
  testWidgets('L’application démarre sur la page Accueil',
      (WidgetTester tester) async {

    // Lance l’application
    await tester.pumpWidget(const ConcoursApp());

    // Vérifie que le titre de l’AppBar est présent
    expect(find.text('Concours Nationaux'), findsOneWidget);

    // Vérifie la présence d’au moins un concours
    expect(find.text('Concours ENA 2026'), findsOneWidget);
  });
}