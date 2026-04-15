import 'dart:ui' show Color;

import '../domain/explore_models.dart';

/// Placeholder content for UI development; swap with repository / API.
abstract final class ExploreSeedData {
  static const topics = <ExploreTopic>[
    ExploreTopic(label: 'For you', postCount: 120400),
    ExploreTopic(label: 'Creators', postCount: 48200),
    ExploreTopic(label: 'Photography', postCount: 91000),
    ExploreTopic(label: 'Travel', postCount: 67300),
    ExploreTopic(label: 'Design', postCount: 28400),
    ExploreTopic(label: 'Music', postCount: 55100),
  ];

  static const people = <ExplorePerson>[
    ExplorePerson(
      name: 'Maya Chen',
      handle: '@mayacreates',
      avatarSeed: 'Maya',
      mutualFriends: 12,
    ),
    ExplorePerson(
      name: 'Leo Martins',
      handle: '@leoonfilm',
      avatarSeed: 'Leo',
      mutualFriends: 4,
    ),
    ExplorePerson(
      name: 'Sofia Ali',
      handle: '@sofiaframes',
      avatarSeed: 'Sofia',
      mutualFriends: 27,
    ),
    ExplorePerson(
      name: 'Noah Patel',
      handle: '@noahbeats',
      avatarSeed: 'Noah',
      mutualFriends: 8,
    ),
  ];

  static const List<ExploreGridItem> gridItems = [
    ExploreGridItem(
      title: 'Golden hour in Lisbon',
      subtitle: 'Travel · 2.4k likes',
      heroColor: Color(0x59FF7A1A),
      likes: 2400,
      isVideo: true,
    ),
    ExploreGridItem(
      title: 'Studio session BTS',
      subtitle: 'Music · 980 likes',
      heroColor: Color(0x596C63FF),
      likes: 980,
    ),
    ExploreGridItem(
      title: 'Minimal desk setup',
      subtitle: 'Design · 3.1k likes',
      heroColor: Color(0x4D2BB673),
      likes: 3100,
    ),
    ExploreGridItem(
      title: 'Street frames',
      subtitle: 'Photo · 1.2k likes',
      heroColor: Color(0x52E24A7B),
      likes: 1200,
      isVideo: true,
    ),
    ExploreGridItem(
      title: 'Ocean textures',
      subtitle: 'Nature · 4.5k likes',
      heroColor: Color(0x522F80ED),
      likes: 4500,
    ),
    ExploreGridItem(
      title: 'Night market',
      subtitle: 'Culture · 890 likes',
      heroColor: Color(0x73F2C94C),
      likes: 890,
    ),
  ];
}
