import 'package:flutter/material.dart';

import 'core/theme/kawn_theme.dart';
import 'features/explore/presentation/explore_screen.dart';

void main() {
  runApp(const KawnApp());
}

class KawnApp extends StatelessWidget {
  const KawnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kawn',
      theme: KawnTheme.light,
      home: const ExploreScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
