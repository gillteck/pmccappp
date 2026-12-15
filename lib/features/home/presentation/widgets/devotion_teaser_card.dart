import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../core/theme/pmcc_theme.dart';
import '../../domain/models/devotion_model.dart';
import '../providers/home_providers.dart';

class DevotionTeaserCard extends ConsumerWidget {
  const DevotionTeaserCard({super.key});

  void _openDevotionDetail(BuildContext context, DevotionModel devotion) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              color: isDark ? PMCCColors.darkSurface : PMCCColors.cleanWhite,
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isDark
                                ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                                : PMCCColors.deepAubergine.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.zero,
                          ),
                          child: Text(
                            'DAILY DEVOTIONAL',
                            style: TextStyle(
                              color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: Icon(Icons.close_rounded, color: isDark ? PMCCColors.cleanWhite : PMCCColors.textPrimary),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      devotion.title,
                      style: PMCCTypography.inspirational(
                        fontSize: 22,
                        color: isDark ? PMCCColors.textOnDark : PMCCColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'By ${devotion.author}',
                      style: TextStyle(
                        color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: isDark ? PMCCColors.darkCard : PMCCColors.softLavender.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.zero,
                        border: Border.all(
                          color: Colors.transparent,
                          width: 0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            devotion.scriptureRef,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '"${devotion.scriptureText}"',
                            style: PMCCTypography.scripture(
                              fontSize: 15,
                              color: isDark ? PMCCColors.textOnDark : PMCCColors.textBody,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      devotion.content,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: isDark ? PMCCColors.textOnDark : PMCCColors.textBody,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final devotion = ref.watch(todayDevotionProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: Colors.transparent,
          width: 0,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark
                      ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                      : PMCCColors.deepAubergine.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.zero,
                ),
                child: Icon(
                  Icons.auto_stories_rounded,
                  color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TODAY\'S DEVOTION',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                    ),
                  ),
                  Text(
                    devotion.author,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            devotion.title,
            style: PMCCTypography.inspirational(
              fontSize: 18,
              color: isDark ? PMCCColors.textOnDark : PMCCColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '"${devotion.scriptureText}"',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: PMCCTypography.scripture(
              fontSize: 14,
              color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textBody,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                devotion.scriptureRef,
                style: TextStyle(
                  color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _openDevotionDetail(context, devotion),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  side: const BorderSide(
                    color: Colors.transparent,
                    width: 0,
                  ),
                  foregroundColor: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                icon: Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: isDark ? PMCCColors.softLavender : PMCCColors.deepAubergine,
                ),
                label: Text(
                  'Read Devotion',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
