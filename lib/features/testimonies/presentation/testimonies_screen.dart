import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import 'providers/testimony_providers.dart';
import 'widgets/testimony_card.dart';
import 'widgets/testimony_detail_sheet.dart';

class TestimoniesScreen extends ConsumerWidget {
  const TestimoniesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featuredTestimony = ref.watch(featuredTestimonyProvider);
    final selectedCategory = ref.watch(selectedTestimonyCategoryProvider);
    final filteredTestimonies = ref.watch(filteredTestimoniesProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final categories = [
      'All',
      'Healing',
      'Financial',
      'Family',
      'Deliverance',
    ];

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Miracle Testimonies', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Featured Testimony Hero Banner with PMCCImageMockup
              if (featuredTestimony != null)
                Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.zero,
                    border: Border.all(color: PMCCColors.softLavender, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: PMCCColors.deepAubergine.withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.zero,
                    child: Stack(
                      children: [
                        const PMCCImageMockup(
                          height: 220,
                          width: double.infinity,
                          icon: Icons.auto_awesome_rounded,
                          borderRadius: BorderRadius.zero,
                          overlayGradient: LinearGradient(
                            colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(22.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: const BoxDecoration(
                                      color: PMCCColors.warmGold,
                                      borderRadius: BorderRadius.zero,
                                    ),
                                    child: const Text(
                                      'FEATURED TESTIMONY',
                                      style: TextStyle(
                                        color: PMCCColors.deepAubergine,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(
                                    Icons.auto_awesome_rounded,
                                    color: PMCCColors.warmGold,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                featuredTestimony.title,
                                style: PMCCTypography.inspirational(
                                  fontSize: 20,
                                  color: PMCCColors.cleanWhite,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '"${featuredTestimony.story}"',
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: PMCCColors.softLavender,
                                  fontSize: 13.5,
                                  fontStyle: FontStyle.italic,
                                  height: 1.45,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${featuredTestimony.author} • ${featuredTestimony.location}',
                                    style: const TextStyle(
                                      color: PMCCColors.warmGold,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.zero,
                                        ),
                                        builder: (context) => TestimonyDetailSheet(
                                          testimony: featuredTestimony,
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: PMCCColors.warmGold,
                                      foregroundColor: PMCCColors.deepAubergine,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.zero,
                                      ),
                                    ),
                                    child: const Text(
                                      'Read Story',
                                      style: TextStyle(
                                          fontSize: 12, fontWeight: FontWeight.bold, color: PMCCColors.deepAubergine),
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

              const SizedBox(height: 8),

              // Search Input Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                child: TextField(
                  onChanged: (val) {
                    ref.read(testimonySearchQueryProvider.notifier).state = val;
                  },
                  style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Search testimonies by miracle, author, or city...',
                    hintStyle: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                    prefixIcon: Icon(Icons.search_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta, size: 20),
                    filled: true,
                    fillColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    isDense: true,
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(
                        color: PMCCColors.borderLight,
                        width: 1.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(
                        color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(
                        color: isDark ? PMCCColors.borderDarkEmphasis : PMCCColors.royalMagenta,
                        width: 2.0,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Categories Filter Chips
              SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = selectedCategory == category;
                    return FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      selectedColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                      checkmarkColor: PMCCColors.cleanWhite,
                      backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.paleLavender,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      side: BorderSide(
                        color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                        width: 1.5,
                      ),
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected
                            ? PMCCColors.cleanWhite
                            : (isDark
                                ? PMCCColors.textDarkPrimary
                                : PMCCColors.textPrimary),
                      ),
                      onSelected: (val) {
                        ref
                            .read(selectedTestimonyCategoryProvider.notifier)
                            .state = category;
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Testimony List
              filteredTestimonies.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Center(
                        child: Text(
                          'No testimonies in this category yet.',
                          style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredTestimonies.length,
                      itemBuilder: (context, index) {
                        return TestimonyCard(
                          testimony: filteredTestimonies[index],
                        );
                      },
                    ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}
