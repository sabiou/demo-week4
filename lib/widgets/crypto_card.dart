import 'package:flutter/material.dart';

import '../models/crypto_data.dart';

/// Carte au style moderne pour afficher une crypto dans la liste.
class CryptoCard extends StatelessWidget {
  const CryptoCard({
    super.key,
    required this.crypto,
    required this.onTap,
  });

  final CryptoData crypto;
  final VoidCallback onTap;

  Color _variationColor() {
    if (crypto.variation24h > 0) return Colors.green;
    if (crypto.variation24h < 0) return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Hero(
                tag: crypto.nom,
                child: CircleAvatar(
                  radius: 28,
                  backgroundColor:
                      theme.colorScheme.surfaceContainerHighest,
                  backgroundImage: crypto.imageUrl.isNotEmpty
                      ? NetworkImage(crypto.imageUrl)
                      : null,
                  child: crypto.imageUrl.isEmpty
                      ? Icon(
                          Icons.currency_bitcoin,
                          size: 28,
                          color: theme.colorScheme.onSurfaceVariant,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      crypto.nom,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      crypto.symbole,
                      style: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${crypto.prixActuel.toStringAsFixed(2)} \$',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${crypto.variation24h.toStringAsFixed(2)} %',
                      style: TextStyle(
                        color: _variationColor(),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
