import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';

class ExplorePinnedSearchDelegate extends SliverPersistentHeaderDelegate {
  ExplorePinnedSearchDelegate({
    required this.child,
    required this.backgroundColor,
  });

  final Widget child;
  final Color backgroundColor;

  static const double height = 64;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final divider = overlapsContent || shrinkOffset > 0;
    return Material(
      color: backgroundColor,
      elevation: divider ? 0.5 : 0,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: divider ? KawnTokens.borderSubtle : Colors.transparent,
            ),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          KawnTokens.spaceMd,
          KawnTokens.spaceSm,
          KawnTokens.spaceMd,
          KawnTokens.spaceSm,
        ),
        child: Align(alignment: Alignment.center, child: child),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant ExplorePinnedSearchDelegate oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.child != child;
  }
}
