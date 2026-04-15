import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';
import '../../domain/explore_models.dart';
import 'kawn_elevated_surface.dart';

class ExploreSuggestedPeopleRow extends StatelessWidget {
  const ExploreSuggestedPeopleRow({
    super.key,
    required this.people,
  });

  final List<ExplorePerson> people;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 168,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: KawnTokens.spaceMd),
        scrollDirection: Axis.horizontal,
        itemCount: people.length,
        separatorBuilder: (_, __) => const SizedBox(width: KawnTokens.spaceSm),
        itemBuilder: (context, index) {
          final person = people[index];
          return SizedBox(
            width: 156,
            child: KawnElevatedSurface(
              radius: KawnTokens.radiusLg,
              padding: const EdgeInsets.all(KawnTokens.spaceMd),
              onTap: () {},
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Avatar(seed: person.avatarSeed),
                      const Spacer(),
                      Icon(
                        Icons.person_add_alt_1_rounded,
                        size: 18,
                        color: KawnTokens.primary.withValues(alpha: 0.95),
                      ),
                    ],
                  ),
                  const SizedBox(height: KawnTokens.spaceSm),
                  Text(
                    person.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(fontSize: 15),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    person.handle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${person.mutualFriends} mutual friends',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: KawnTokens.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.seed});

  final String seed;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: KawnTokens.primary.withValues(alpha: 0.16),
      child: Text(
        seed.isNotEmpty ? seed.substring(0, 1).toUpperCase() : '?',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: KawnTokens.primary,
              fontWeight: FontWeight.w800,
            ),
      ),
    );
  }
}
