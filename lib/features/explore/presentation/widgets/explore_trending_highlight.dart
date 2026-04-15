import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';
import 'kawn_elevated_surface.dart';

class ExploreTrendingHighlight extends StatelessWidget {
  const ExploreTrendingHighlight({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: KawnTokens.spaceMd),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack = constraints.maxWidth < 420;
          final body = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: KawnTokens.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Trending now',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: KawnTokens.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: KawnTokens.spaceSm),
              Text(
                '#KawnCreatorWeek',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Share your process, tools, and behind-the-scenes.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: KawnTokens.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: KawnTokens.spaceMd),
              Row(
                children: [
                  Icon(
                    Icons.local_fire_department_rounded,
                    size: 18,
                    color: KawnTokens.primary.withValues(alpha: 0.9),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '128k posts · 14k joining today',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: KawnTokens.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );

          final badge = SizedBox(
            width: stack ? double.infinity : 108,
            height: 108,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(KawnTokens.radiusMd),
                gradient: LinearGradient(
                  colors: [
                    KawnTokens.primary.withValues(alpha: 0.35),
                    KawnTokens.primary.withValues(alpha: 0.12),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 34,
                ),
              ),
            ),
          );

          return KawnElevatedSurface(
            radius: KawnTokens.radiusLg,
            padding: const EdgeInsets.all(KawnTokens.spaceMd),
            onTap: () {},
            child: stack
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      body,
                      const SizedBox(height: KawnTokens.spaceMd),
                      badge,
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: body),
                      const SizedBox(width: KawnTokens.spaceMd),
                      badge,
                    ],
                  ),
          );
        },
      ),
    );
  }
}
