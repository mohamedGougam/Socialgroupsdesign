import 'package:flutter/material.dart';

import '../../../core/layout/kawn_breakpoints.dart';
import '../../../core/theme/kawn_tokens.dart';
import '../data/explore_seed_data.dart';
import 'widgets/explore_discover_tile.dart';
import 'widgets/explore_page_header.dart';
import 'widgets/explore_pinned_search_delegate.dart';
import 'widgets/explore_search_field.dart';
import 'widgets/explore_section_heading.dart';
import 'widgets/explore_suggested_people_row.dart';
import 'widgets/explore_topic_strip.dart';
import 'widgets/explore_trending_highlight.dart';

/// Discover surface for Kawn — search, topics, people, and a responsive grid.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _searchController;
  late final ScrollController _scrollController;

  int _selectedTopicIndex = 0;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: KawnTokens.background,
      body: KawnBreakpoints.contentWidthConstrained(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final crossAxisCount = KawnBreakpoints.gridCrossAxisCount(width);
            final gridItems = ExploreSeedData.gridItems;
            final filtered = _query.trim().isEmpty
                ? gridItems
                : gridItems
                    .where(
                      (e) =>
                          e.title.toLowerCase().contains(_query.toLowerCase()) ||
                          e.subtitle.toLowerCase().contains(_query.toLowerCase()),
                    )
                    .toList();

            final aspectRatio = KawnBreakpoints.isCompact(width) ? 0.68 : 0.74;

            return RefreshIndicator(
              color: KawnTokens.primary,
              edgeOffset: topInset + 8,
              onRefresh: _onRefresh,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: SizedBox(height: topInset + KawnTokens.spaceSm),
                  ),
                  const SliverToBoxAdapter(child: ExplorePageHeader()),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: ExplorePinnedSearchDelegate(
                      backgroundColor: KawnTokens.background,
                      child: ExploreSearchField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ExploreTopicStrip(
                      topics: ExploreSeedData.topics,
                      selectedIndex: _selectedTopicIndex,
                      onSelected: (i) => setState(() => _selectedTopicIndex = i),
                    ),
                  ),
                  const SliverToBoxAdapter(child: ExploreTrendingHighlight()),
                  SliverToBoxAdapter(
                    child: ExploreSectionHeading(
                      title: 'Suggested for you',
                      actionLabel: 'See all',
                      onAction: () {},
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ExploreSuggestedPeopleRow(
                      people: ExploreSeedData.people,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ExploreSectionHeading(
                      title: _query.trim().isEmpty ? 'Discover' : 'Results',
                      actionLabel: 'Filters',
                      onAction: () {},
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      KawnTokens.spaceMd,
                      0,
                      KawnTokens.spaceMd,
                      KawnTokens.spaceLg,
                    ),
                    sliver: filtered.isEmpty
                        ? SliverToBoxAdapter(
                            child: _EmptyResults(query: _query),
                          )
                        : SliverGrid(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: KawnTokens.spaceSm,
                              mainAxisSpacing: KawnTokens.spaceSm,
                              childAspectRatio: aspectRatio,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                return ExploreDiscoverTile(item: filtered[index]);
                              },
                              childCount: filtered.length,
                            ),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: KawnTokens.spaceXl),
      child: Column(
        children: [
          Icon(
            Icons.travel_explore_rounded,
            size: 40,
            color: KawnTokens.textSecondary.withValues(alpha: 0.85),
          ),
          const SizedBox(height: KawnTokens.spaceMd),
          Text(
            'No matches for “$query”',
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Try another keyword or browse topics above.',
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
