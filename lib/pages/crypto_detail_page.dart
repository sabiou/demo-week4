import 'package:flutter/material.dart';

import '../models/crypto_data.dart';

/// Page de détails avec transition Hero sur l'image.
class CryptoDetailPage extends StatelessWidget {
  const CryptoDetailPage({super.key, required this.crypto});

  final CryptoData crypto;

  String _formatLargeNumber(double value) {
    if (value >= 1e12) return '${(value / 1e12).toStringAsFixed(2)} T';
    if (value >= 1e9) return '${(value / 1e9).toStringAsFixed(2)} B';
    if (value >= 1e6) return '${(value / 1e6).toStringAsFixed(2)} M';
    if (value >= 1e3) return '${(value / 1e3).toStringAsFixed(2)} K';
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(crypto.nom),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: crypto.nom,
              child: CircleAvatar(
                radius: 70,
                backgroundColor:
                    theme.colorScheme.surfaceContainerHighest,
                backgroundImage: crypto.imageUrl.isNotEmpty
                    ? NetworkImage(crypto.imageUrl)
                    : null,
                child: crypto.imageUrl.isEmpty
                    ? Icon(
                        Icons.currency_bitcoin,
                        size: 64,
                        color: theme.colorScheme.onSurfaceVariant,
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              crypto.symbole,
              style: theme.textTheme.titleMedium?.copyWith(
                letterSpacing: 4,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${crypto.prixActuel.toStringAsFixed(2)} \$',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 24),
            _DetailCard(
              title: 'Variation 24h',
              value: '${crypto.variation24h.toStringAsFixed(2)} %',
              valueColor: crypto.variation24h > 0
                  ? Colors.green
                  : crypto.variation24h < 0
                      ? Colors.red
                      : theme.colorScheme.onSurface,
            ),
            const SizedBox(height: 16),
            _DetailCard(
              title: 'Plus haut 24h',
              value: '${crypto.plusHaut24h.toStringAsFixed(2)} \$',
            ),
            const SizedBox(height: 16),
            _DetailCard(
              title: 'Plus bas 24h',
              value: '${crypto.plusBas24h.toStringAsFixed(2)} \$',
            ),
            const SizedBox(height: 16),
            _DetailCard(
              title: 'Capitalisation',
              value: '${_formatLargeNumber(crypto.marketCap)} \$',
            ),
          ],
        ),
      ),
    );
  }
}

/// Petite carte réutilisable pour afficher une information clé.
class _DetailCard extends StatelessWidget {
  const _DetailCard({
    required this.title,
    required this.value,
    this.valueColor,
  });

  final String title;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? theme.colorScheme.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
