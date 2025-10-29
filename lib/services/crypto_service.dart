import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/crypto_data.dart';

/// Service responsable de communiquer avec l'API CoinGecko.
class CryptoService {
  const CryptoService();

  /// URL de base de l'API publique CoinGecko.
  static const String _baseUrl = 'api.coingecko.com';

  /// Récupère la liste des cryptos les plus populaires.
  ///
  /// - [currency] représente la devise de conversion (usd, eur, etc.).
  /// - [limit] permet de limiter le nombre de résultats.
  Future<List<CryptoData>> fetchCryptos({
    String currency = 'usd',
    int limit = 20,
  }) async {
    final uri = Uri.https(
      _baseUrl,
      '/api/v3/coins/markets',
      <String, String>{
        'vs_currency': currency,
        'order': 'market_cap_desc',
        'per_page': '$limit',
        'page': '1',
        'sparkline': 'false',
      },
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erreur serveur (${response.statusCode})');
    }

    final List<dynamic> data = json.decode(response.body) as List<dynamic>;
    return data
        .map((dynamic item) =>
            CryptoData.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
