import 'package:flutter/material.dart';

import '../../../../core/theme/kawn_tokens.dart';

/// White surface with tokenized radius and soft shadow.
class KawnElevatedSurface extends StatelessWidget {
  const KawnElevatedSurface({
    super.key,
    required this.child,
    this.padding,
    this.radius = KawnTokens.radiusMd,
    this.border,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final BoxBorder? border;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      color: KawnTokens.card,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: KawnTokens.cardShadow(context),
      border: border,
    );

    final content = Padding(
      padding: padding ?? EdgeInsets.zero,
      child: child,
    );

    if (onTap == null) {
      return DecoratedBox(decoration: decoration, child: content);
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: Ink(
          decoration: decoration,
          child: content,
        ),
      ),
    );
  }
}
