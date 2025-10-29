import 'package:flutter/material.dart';

import '../models/crypto_data.dart';
import '../services/crypto_service.dart';
import '../widgets/crypto_card.dart';
import 'crypto_detail_page.dart';

/// Page principale qui affiche la liste des crypto-monnaies.
class CryptoListPage extends StatefulWidget {
  const CryptoListPage({
    super.key,
    CryptoService? service,
  }) : service = service ?? const CryptoService();

  /// Service utilisé pour récupérer les données.
  final CryptoService service;

  @override
  State<CryptoListPage> createState() => _CryptoListPageState();
}

class _CryptoListPageState extends State<CryptoListPage> {
  late Future<List<CryptoData>> _futureCryptos;

  @override
  void initState() {
    super.initState();
    _futureCryptos = widget.service.fetchCryptos();
  }

  /// Relance un appel réseau en cas d'erreur.
  void _reloadData() {
    setState(() {
      _futureCryptos = widget.service.fetchCryptos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cryptos populaires'),
      ),
      body: FutureBuilder<List<CryptoData>>(
        future: _futureCryptos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return _ErrorView(onRetry: _reloadData);
          }

          final cryptos = snapshot.data ?? <CryptoData>[];
          if (cryptos.isEmpty) {
            return const Center(
              child: Text('Aucune donnée disponible.'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            itemCount: cryptos.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final crypto = cryptos[index];
              return CryptoCard(
                crypto: crypto,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => CryptoDetailPage(crypto: crypto),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
/// Vue d'erreur simple pour guider l'utilisateur.
class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Impossible de charger les données.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Réessayer'),
          ),
        ],
      ),
    );
  }
}
