import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import 'providers/prayer_providers.dart';
import 'widgets/prayer_card.dart';
import 'widgets/submit_prayer_sheet.dart';

class PrayerScreen extends ConsumerWidget {
  const PrayerScreen({super.key});

  void _openSubmitSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      builder: (context) => const SubmitPrayerSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedPrayerCategoryProvider);
    final filteredRequests = ref.watch(filteredPrayerRequestsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final categories = [
      'All',
      'Healing',
      'Deliverance',
      'Breakthrough',
      'Family',
      'Ministry',
      'General',
    ];

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Prayer Wall', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
          centerTitle: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.add_circle_outline_rounded, color: PMCCColors.cleanWhite),
              tooltip: 'Submit Prayer Request',
              onPressed: () => _openSubmitSheet(context),
            ),
          ],
        ),
        body: Column(
          children: [
            // Peaceful Prayer Header Banner
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.zero,
                border: Border.all(color: PMCCColors.softLavender, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: PMCCColors.deepAubergine.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: PMCCColors.warmGold.withValues(alpha: 0.25),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.volunteer_activism_rounded,
                      color: PMCCColors.warmGold,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bear Ye One Another\'s Burdens',
                          style: PMCCTypography.inspirational(
                            fontSize: 16,
                            color: PMCCColors.cleanWhite,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Galatians 6:2 - Join hands in intercession',
                          style: TextStyle(
                            color: PMCCColors.softLavender,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Search Input Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
              child: TextField(
                onChanged: (val) {
                  ref.read(prayerSearchQueryProvider.notifier).state = val;
                },
                style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Search prayer requests by name or topic...',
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
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? PMCCColors.cleanWhite
                          : (isDark
                              ? PMCCColors.textDarkPrimary
                              : PMCCColors.textPrimary),
                    ),
                    onSelected: (val) {
                      ref.read(selectedPrayerCategoryProvider.notifier).state =
                          category;
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Prayer Requests Feed
            Expanded(
              child: filteredRequests.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_rounded,
                            size: 48,
                            color: isDark
                                ? PMCCColors.textDarkMuted
                                : PMCCColors.textSecondary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No prayer requests in "$selectedCategory"',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark
                                  ? PMCCColors.textDarkMuted
                                  : PMCCColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: () => _openSubmitSheet(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                              side: BorderSide(
                                color: isDark ? PMCCColors.softLavender : PMCCColors.deepAubergine,
                                width: 1.5,
                              ),
                              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                            ),
                            icon: Icon(
                              Icons.add_rounded,
                              color: isDark ? PMCCColors.softLavender : PMCCColors.deepAubergine,
                            ),
                            label: Text(
                              'Be the First to Ask for Prayer',
                              style: TextStyle(
                                color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: filteredRequests.length,
                      itemBuilder: (context, index) {
                        final req = filteredRequests[index];
                        return PrayerCard(
                          request: req,
                          onPrayedToggle: () {
                            ref
                                .read(prayerRequestsProvider.notifier)
                                .togglePrayed(req.id);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _openSubmitSheet(context),
          backgroundColor: PMCCColors.warmGold,
          foregroundColor: PMCCColors.deepAubergine,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          icon: const Icon(Icons.add_rounded, color: PMCCColors.deepAubergine),
          label: const Text(
            'Ask for Prayer',
            style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.deepAubergine),
          ),
        ),
      ),
    );
  }
}
