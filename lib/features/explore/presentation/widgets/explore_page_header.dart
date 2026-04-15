import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';

class ExplorePageHeader extends StatelessWidget {
  const ExplorePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        KawnTokens.spaceMd,
        KawnTokens.spaceSm,
        KawnTokens.spaceMd,
        KawnTokens.spaceXs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Explore', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Discover people, moments, and communities.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: KawnTokens.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: KawnTokens.card,
              foregroundColor: KawnTokens.textPrimary,
            ),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: KawnTokens.primary,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.qr_code_scanner_rounded),
          ),
        ],
      ),
    );
  }
}
