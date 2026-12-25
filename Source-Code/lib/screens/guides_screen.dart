import 'package:material_ui/material_ui.dart';
import '../data/disasters_data.dart';
import '../models/disaster_guide.dart';
import '../state/app_state.dart';
import '../widgets/disaster_card.dart';
import 'disaster_detail_screen.dart';

class GuidesScreen extends StatefulWidget {
  const GuidesScreen({super.key});

  @override
  State<GuidesScreen> createState() => _GuidesScreenState();
}

class _GuidesScreenState extends State<GuidesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  DisasterCategory? _selectedCategory;
  bool _bookmarkedOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);

    final filtered = kDisasterGuides.where((guide) {
      if (_selectedCategory != null && guide.category != _selectedCategory) {
        return false;
      }
      if (_bookmarkedOnly && !state.isBookmarked(guide.id)) {
        return false;
      }
      if (_query.isNotEmpty) {
        final q = _query.toLowerCase();
        return guide.title.toLowerCase().contains(q) ||
            guide.subtitle.toLowerCase().contains(q) ||
            guide.overview.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value.trim()),
            decoration: InputDecoration(
              hintText: 'Search disasters (earthquake, flood, fire)...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null && !_bookmarkedOnly,
                  onSelected: (_) => setState(() {
                    _selectedCategory = null;
                    _bookmarkedOnly = false;
                  }),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  avatar: Icon(
                    Icons.bookmark_rounded,
                    size: 16,
                    color: _bookmarkedOnly
                        ? Colors.white
                        : theme.colorScheme.primary,
                  ),
                  label: const Text('Saved'),
                  selected: _bookmarkedOnly,
                  onSelected: (val) => setState(() => _bookmarkedOnly = val),
                ),
              ),
              for (final cat in DisasterCategory.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat.label),
                    selected: _selectedCategory == cat,
                    onSelected: (val) => setState(() {
                      _selectedCategory = val ? cat : null;
                    }),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No matching guides found',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Try clearing your search or category filters.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth >= 620) {
                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent: 132,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final guide = filtered[index];
                          return DisasterCard(
                            guide: guide,
                            completedSteps: state.completedStepsForGuide(guide),
                            isBookmarked: state.isBookmarked(guide.id),
                            onToggleBookmark: () =>
                                state.toggleBookmark(guide.id),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DisasterDetailScreen(guide: guide),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final guide = filtered[index];
                        return DisasterCard(
                          guide: guide,
                          completedSteps: state.completedStepsForGuide(guide),
                          isBookmarked: state.isBookmarked(guide.id),
                          onToggleBookmark: () =>
                              state.toggleBookmark(guide.id),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    DisasterDetailScreen(guide: guide),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
