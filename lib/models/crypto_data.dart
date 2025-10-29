/// Modèle simple pour représenter une crypto-monnaie.
class CryptoData {
  /// Nom complet de la crypto.
  final String nom;

  /// Symbole abrégé (ex: BTC).
  final String symbole;

  /// Prix actuel dans la devise choisie.
  final double prixActuel;

  /// Variation en pourcentage sur 24h.
  final double variation24h;

  /// Plus haut enregistré sur 24h.
  final double plusHaut24h;

  /// Plus bas enregistré sur 24h.
  final double plusBas24h;

  /// Capitalisation boursière actuelle.
  final double marketCap;

  /// URL vers l'icône de la crypto.
  final String imageUrl;

  CryptoData({
    required this.nom,
    required this.symbole,
    required this.prixActuel,
    required this.variation24h,
    required this.plusHaut24h,
    required this.plusBas24h,
    required this.marketCap,
    required this.imageUrl,
  });

  /// Fabrique un objet `CryptoData` à partir de la réponse JSON de l'API.
  factory CryptoData.fromJson(Map<String, dynamic> json) {
    return CryptoData(
      nom: json['name'] as String? ?? 'Nom inconnu',
      symbole: (json['symbol'] as String? ?? '').toUpperCase(),
      prixActuel: (json['current_price'] as num?)?.toDouble() ?? 0,
      variation24h:
          (json['price_change_percentage_24h'] as num?)?.toDouble() ?? 0,
      plusHaut24h: (json['high_24h'] as num?)?.toDouble() ?? 0,
      plusBas24h: (json['low_24h'] as num?)?.toDouble() ?? 0,
      marketCap: (json['market_cap'] as num?)?.toDouble() ?? 0,
      imageUrl: json['image'] as String? ?? '',
    );
  }
}
