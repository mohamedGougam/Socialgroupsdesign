import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';
import 'kawn_elevated_surface.dart';

class ExploreSearchField extends StatelessWidget {
  const ExploreSearchField({
    super.key,
    required this.controller,
    this.onChanged,
    this.hintText = 'Search Kawn',
  });

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return KawnElevatedSurface(
      radius: KawnTokens.radiusLg,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      border: Border.all(color: KawnTokens.borderSubtle),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: theme.textTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: KawnTokens.textSecondary,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          isDense: true,
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: KawnTokens.textSecondary,
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              if (value.text.isEmpty) return const SizedBox.shrink();
              return IconButton(
                tooltip: 'Clear',
                onPressed: () {
                  controller.clear();
                  onChanged?.call('');
                },
                icon: const Icon(
                  Icons.close_rounded,
                  color: KawnTokens.textSecondary,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
