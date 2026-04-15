import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';
import '../../domain/explore_models.dart';

class ExploreTopicStrip extends StatelessWidget {
  const ExploreTopicStrip({
    super.key,
    required this.topics,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<ExploreTopic> topics;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: KawnTokens.spaceMd),
        scrollDirection: Axis.horizontal,
        itemCount: topics.length,
        separatorBuilder: (_, __) => const SizedBox(width: KawnTokens.spaceSm),
        itemBuilder: (context, index) {
          final topic = topics[index];
          final selected = index == selectedIndex;

          return ChoiceChip(
            label: Text(topic.label),
            selected: selected,
            onSelected: (_) => onSelected(index),
            showCheckmark: false,
            labelStyle: theme.textTheme.labelLarge?.copyWith(
              color: selected ? KawnTokens.primary : KawnTokens.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            avatar: selected
                ? null
                : Icon(
                    Icons.tag_rounded,
                    size: 18,
                    color: KawnTokens.textSecondary.withValues(alpha: 0.9),
                  ),
            selectedColor: KawnTokens.primary.withValues(alpha: 0.14),
            backgroundColor: KawnTokens.card,
            shape: StadiumBorder(
              side: BorderSide(
                color: selected
                    ? KawnTokens.primary.withValues(alpha: 0.35)
                    : KawnTokens.borderSubtle,
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4),
          );
        },
      ),
    );
  }
}
