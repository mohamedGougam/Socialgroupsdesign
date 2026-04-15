import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';

@immutable
class ExploreTopic {
  const ExploreTopic({required this.label, required this.postCount});

  final String label;
  final int postCount;
}

@immutable
class ExplorePerson {
  const ExplorePerson({
    required this.name,
    required this.handle,
    required this.avatarSeed,
    this.mutualFriends = 0,
  });

  final String name;
  final String handle;
  final String avatarSeed;
  final int mutualFriends;
}

@immutable
class ExploreGridItem {
  const ExploreGridItem({
    required this.title,
    required this.subtitle,
    required this.heroColor,
    required this.likes,
    this.isVideo = false,
  });

  final String title;
  final String subtitle;
  final Color heroColor;
  final int likes;
  final bool isVideo;
}
