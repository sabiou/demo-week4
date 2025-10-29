// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week_4/models/crypto_data.dart';
import 'package:week_4/pages/crypto_list_page.dart';
import 'package:week_4/services/crypto_service.dart';

void main() {
  testWidgets('La liste affiche les cryptos renvoyées par le service',
      (tester) async {
    final fakeService = _FakeCryptoService();

    await tester.pumpWidget(
      MaterialApp(
        home: CryptoListPage(service: fakeService),
      ),
    );

    // Avance le FutureBuilder jusqu'à obtenir les données.
    await tester.pumpAndSettle();

    expect(find.text('Bitcoin'), findsOneWidget);
    expect(find.textContaining('30000.00'), findsOneWidget);
  });
}

class _FakeCryptoService extends CryptoService {
  @override
  Future<List<CryptoData>> fetchCryptos({
    String currency = 'usd',
    int limit = 20,
  }) async {
    return [
      CryptoData(
        nom: 'Bitcoin',
        symbole: 'BTC',
        prixActuel: 30000,
        variation24h: 1.2,
        plusHaut24h: 31000,
        plusBas24h: 29000,
        marketCap: 5e11,
        imageUrl: '',
      ),
    ];
  }
}
