import 'package:flutter/material.dart';

import '../theme/kawn_tokens.dart';

/// Responsive helpers shared across Kawn surfaces.
abstract final class KawnBreakpoints {
  static bool isCompact(double width) => width < 600;
  static bool isMedium(double width) => width >= 600 && width < 900;
  static bool isExpanded(double width) => width >= 900;

  static int gridCrossAxisCount(double width) {
    if (isCompact(width)) return 2;
    if (isMedium(width)) return 3;
    return 4;
  }

  /// Horizontally centers and caps width on large screens.
  static Widget contentWidthConstrained({required Widget child}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth.clamp(0.0, KawnTokens.maxContentWidth);
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxW),
            child: child,
          ),
        );
      },
    );
  }
}
