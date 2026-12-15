import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../shared/widgets/pmcc_image_mockup.dart';
import '../../../navigation/main_shell.dart';
import '../providers/home_providers.dart';

class SermonsCarousel extends ConsumerWidget {
  const SermonsCarousel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sermons = ref.watch(featuredSermonsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Sermons',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                      ),
                ),
                TextButton(
                  onPressed: () {
                    ref.read(activeTabProvider.notifier).state = 2; // Switch to Watch tab
                  },
                  child: Text(
                    'See All',
                    style: TextStyle(
                      color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 220,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: sermons.length,
              itemBuilder: (context, index) {
                final sermon = sermons[index];
                return GestureDetector(
                  onTap: () {
                    ref.read(activeTabProvider.notifier).state = 2;
                  },
                  child: Container(
                    width: 260,
                    margin: const EdgeInsets.only(right: 14),
                    decoration: BoxDecoration(
                      color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                      borderRadius: BorderRadius.zero,
                      border: Border.all(
                        color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Thumbnail Header Stack with PMCCImageMockup
                        Stack(
                          children: [
                            PMCCImageMockup(
                              imageUrl: sermon.thumbnailUrl,
                              height: 125,
                              width: double.infinity,
                              icon: Icons.video_library_rounded,
                              borderRadius: BorderRadius.zero,
                              overlayGradient: LinearGradient(
                                colors: [
                                  Colors.black.withValues(alpha: 0.2),
                                  PMCCColors.deepAubergine.withValues(alpha: 0.7),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),

                            // Play button overlay
                            Positioned.fill(
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: PMCCColors.royalMagenta.withValues(alpha: 0.9),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.3),
                                        blurRadius: 8,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow_rounded,
                                    color: PMCCColors.cleanWhite,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),

                            // Live / Category Tag
                            Positioned(
                              top: 10,
                              left: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: sermon.isLive ? PMCCColors.red : PMCCColors.deepAubergine.withValues(alpha: 0.85),
                                  borderRadius: BorderRadius.zero,
                                ),
                                child: Text(
                                  sermon.isLive ? 'LIVE' : sermon.category,
                                  style: const TextStyle(
                                    color: PMCCColors.cleanWhite,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            // Duration Tag
                            Positioned(
                              bottom: 10,
                              right: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.7),
                                  borderRadius: BorderRadius.zero,
                                ),
                                child: Text(
                                  sermon.duration,
                                  style: const TextStyle(
                                    color: PMCCColors.cleanWhite,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Info Details
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                sermon.speaker,
                                style: TextStyle(
                                  color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
