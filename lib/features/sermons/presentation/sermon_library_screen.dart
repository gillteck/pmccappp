import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import '../domain/models/sermon_model.dart';
import 'providers/sermon_providers.dart';
import 'sermon_detail_screen.dart';

class SermonLibraryScreen extends ConsumerStatefulWidget {
  const SermonLibraryScreen({super.key});

  @override
  ConsumerState<SermonLibraryScreen> createState() => _SermonLibraryScreenState();
}

class _SermonLibraryScreenState extends ConsumerState<SermonLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = [
    'All',
    'Deliverance',
    'Faith',
    'Healing',
    'Prayer',
    'Leadership',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToDetail(BuildContext context, Sermon sermon) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SermonDetailScreen(sermon: sermon),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedCategory = ref.watch(selectedSermonCategoryProvider);
    final filteredSermons = ref.watch(filteredSermonsProvider);
    final featuredSermon = ref.watch(featuredSermonProvider);

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Row(
            children: [
              Icon(Icons.video_library_rounded, color: PMCCColors.warmGold),
              SizedBox(width: 8),
              Text('Sermon Library', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Search Input Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) {
                    ref.read(sermonSearchQueryProvider.notifier).state = val;
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by title, pastor, or topic...',
                    prefixIcon: const Icon(Icons.search_rounded, color: PMCCColors.royalMagenta),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              ref.read(sermonSearchQueryProvider.notifier).state = '';
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: isDark ? PMCCColors.darkSurface : PMCCColors.cleanWhite,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(
                        color: isDark
                            ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                            : PMCCColors.softLavender,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),

              // 2. Category Filter Chips
              SizedBox(
                height: 44,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    final isSelected = selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            ref.read(selectedSermonCategoryProvider.notifier).state = cat;
                          }
                        },
                        selectedColor: PMCCColors.deepAubergine,
                        backgroundColor:
                            isDark ? PMCCColors.darkCard : PMCCColors.paleLavender,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? PMCCColors.cleanWhite
                              : (isDark
                                  ? PMCCColors.textDarkPrimary
                                  : PMCCColors.textPrimary),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                          side: BorderSide(
                            color: isSelected
                                ? PMCCColors.deepAubergine
                                : (isDark
                                    ? PMCCColors.royalMagenta.withValues(alpha: 0.2)
                                    : PMCCColors.softLavender),
                            width: 1.5,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // 3. Featured Sermon Hero Card (Shown if Category is 'All' and Search is empty)
              if (selectedCategory == 'All' &&
                  ref.watch(sermonSearchQueryProvider).isEmpty &&
                  featuredSermon != null) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: InkWell(
                    onTap: () => _navigateToDetail(context, featuredSermon),
                    borderRadius: BorderRadius.zero,
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                        borderRadius: BorderRadius.zero,
                        border: Border.all(
                          color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              PMCCImageMockup(
                                imageUrl: featuredSermon.thumbnailUrl,
                                aspectRatio: 16 / 9,
                                width: double.infinity,
                                icon: Icons.video_library_rounded,
                                borderRadius: BorderRadius.zero,
                                overlayGradient: LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    PMCCColors.deepAubergine.withValues(alpha: 0.8),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: const BoxDecoration(
                                  color: PMCCColors.warmGold,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.play_arrow_rounded,
                                  color: PMCCColors.deepAubergine,
                                  size: 36,
                                ),
                              ),
                              Positioned(
                                top: 12,
                                left: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: const BoxDecoration(
                                    color: PMCCColors.royalMagenta,
                                    borderRadius: BorderRadius.zero,
                                  ),
                                  child: const Text(
                                    'FEATURED SERMON',
                                    style: TextStyle(
                                      color: PMCCColors.cleanWhite,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 12,
                                right: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.75),
                                    borderRadius: BorderRadius.zero,
                                  ),
                                  child: Text(
                                    featuredSermon.duration,
                                    style: const TextStyle(
                                      color: PMCCColors.cleanWhite,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  featuredSermon.series,
                                  style: const TextStyle(
                                    color: PMCCColors.royalMagenta,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  featuredSermon.title,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                                      ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.person_rounded,
                                        size: 16, color: PMCCColors.royalMagenta),
                                    const SizedBox(width: 4),
                                    Text(
                                      featuredSermon.pastor,
                                      style: TextStyle(
                                        color: isDark
                                            ? PMCCColors.textDarkSecondary
                                            : PMCCColors.textSecondary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '${featuredSermon.viewCount} views',
                                      style: TextStyle(
                                        color: isDark
                                            ? PMCCColors.textDarkMuted
                                            : PMCCColors.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // 4. Sermon List Header & Items
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Sermon Archive (${filteredSermons.length})',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                      ),
                ),
              ),
              const SizedBox(height: 14),

              filteredSermons.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            Icon(Icons.search_off_rounded,
                                size: 48, color: PMCCColors.softLavender),
                            SizedBox(height: 8),
                            Text(
                              'No sermons found matching your criteria.',
                              style: TextStyle(color: PMCCColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filteredSermons.length,
                      itemBuilder: (context, index) {
                        final sermon = filteredSermons[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                            borderRadius: BorderRadius.zero,
                            border: Border.all(
                              color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.2 : 0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: InkWell(
                            onTap: () => _navigateToDetail(context, sermon),
                            borderRadius: BorderRadius.zero,
                            child: Row(
                              children: [
                                // Thumbnail using PMCCImageMockup
                                Stack(
                                  alignment: Alignment.bottomRight,
                                  children: [
                                    PMCCImageMockup(
                                      imageUrl: sermon.thumbnailUrl,
                                      width: 120,
                                      height: 90,
                                      icon: Icons.play_circle_fill_rounded,
                                      borderRadius: BorderRadius.zero,
                                    ),
                                    Container(
                                      margin: const EdgeInsets.all(4),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: 0.8),
                                        borderRadius: BorderRadius.zero,
                                      ),
                                      child: Text(
                                        sermon.duration,
                                        style: const TextStyle(
                                          color: PMCCColors.cleanWhite,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 12),
                                // Details
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 4),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: PMCCColors.royalMagenta.withValues(alpha: 0.12),
                                            borderRadius: BorderRadius.zero,
                                          ),
                                          child: Text(
                                            sermon.category,
                                            style: const TextStyle(
                                              color: PMCCColors.royalMagenta,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          sermon.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                            height: 1.25,
                                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${sermon.pastor} • ${sermon.date}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: isDark
                                                ? PMCCColors.textDarkMuted
                                                : PMCCColors.textSecondary,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: PMCCColors.softLavender,
                                ),
                                const SizedBox(width: 8),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}
