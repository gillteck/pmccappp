import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import 'providers/devotion_providers.dart';

class DevotionsScreen extends ConsumerWidget {
  const DevotionsScreen({super.key});

  void _shareDevotion(BuildContext context, String title, String scripture, String text) {
    final shareText = '''
PMCC 4th Watch Daily Devotional
$title

Scripture: $scripture

$text

Author: Apostle Daniel Emaasit Osuret
Shared via PMCC 4th Watch App
''';
    try {
      Share.share(shareText);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Devotional copied to clipboard!')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDevotionDateProvider);
    final devotion = ref.watch(currentDevotionProvider);
    final allDevotions = ref.watch(devotionsListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final dates = List.generate(
      7,
      (index) => DateTime.now().subtract(Duration(days: index)),
    );

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Daily Devotional', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
          actions: [
            IconButton(
              icon: const Icon(Icons.share_rounded, color: PMCCColors.cleanWhite),
              tooltip: 'Share Devotional',
              onPressed: () => _shareDevotion(
                context,
                devotion.title,
                '${devotion.scriptureRef}: "${devotion.scriptureText}"',
                devotion.content,
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Devotional Hero Banner Header with PMCCImageMockup
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.zero,
                  boxShadow: [
                    BoxShadow(
                      color: PMCCColors.deepAubergine.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.zero,
                  child: Stack(
                    children: [
                      const PMCCImageMockup(
                        height: 140,
                        width: double.infinity,
                        icon: Icons.menu_book_rounded,
                        borderRadius: BorderRadius.zero,
                        overlayGradient: LinearGradient(
                          colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: PMCCColors.warmGold.withValues(alpha: 0.25),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.menu_book_rounded,
                                color: PMCCColors.warmGold,
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'DAILY BREAD & SPIRITUAL MANNA',
                                    style: TextStyle(
                                      color: PMCCColors.warmGold,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    devotion.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: PMCCTypography.inspirational(
                                      fontSize: 16,
                                      color: PMCCColors.cleanWhite,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'By ${devotion.author}',
                                    style: const TextStyle(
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
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Date Picker Row
              Container(
                height: 80,
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: dates.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final d = dates[index];
                    final isSelected = d.year == selectedDate.year &&
                        d.month == selectedDate.month &&
                        d.day == selectedDate.day;

                    final weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
                    final weekdayStr = weekdays[d.weekday - 1];

                    return InkWell(
                      onTap: () {
                        ref.read(selectedDevotionDateProvider.notifier).state = d;
                      },
                      borderRadius: BorderRadius.zero,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 58,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                              : (isDark ? PMCCColors.darkCard : PMCCColors.paleLavender),
                          borderRadius: BorderRadius.zero,
                          border: Border.all(
                            color: isSelected
                                ? PMCCColors.warmGold
                                : (isDark ? PMCCColors.borderDark : PMCCColors.borderLight),
                            width: isSelected ? 2 : 1.5,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              weekdayStr,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? PMCCColors.warmGold
                                    : (isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${d.day}',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? PMCCColors.cleanWhite
                                    : (isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Main Devotional Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xEE240A3C) : const Color(0xF0FFFFFF),
                  borderRadius: BorderRadius.zero,
                  border: Border.all(
                    color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                    width: 1.5,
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
                    // Author Profile Badge
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 20,
                          backgroundColor: PMCCColors.deepAubergine,
                          child: Icon(
                            Icons.person_rounded,
                            color: PMCCColors.warmGold,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                devotion.author,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                                ),
                              ),
                              Text(
                                'Apostolic Messenger & Watchman',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isDark
                                      ? PMCCColors.textDarkMuted
                                      : PMCCColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Title
                    Text(
                      devotion.title,
                      style: PMCCTypography.inspirational(
                        fontSize: 22,
                        color: isDark
                            ? PMCCColors.textDarkPrimary
                            : PMCCColors.deepAubergine,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Scripture Reference & Text Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: isDark
                            ? PMCCColors.darkBackground
                            : PMCCColors.softLavender.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.zero,
                        border: Border.all(
                          color: isDark ? PMCCColors.borderDark : PMCCColors.borderLightEmphasis,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            devotion.scriptureRef,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '"${devotion.scriptureText}"',
                            style: PMCCTypography.scripture(
                              fontSize: 15,
                              color: isDark
                                  ? PMCCColors.textDarkPrimary
                                  : PMCCColors.textBody,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Main Reflection Body (Lora Typography)
                    Text(
                      devotion.content,
                      style: PMCCTypography.scripture(
                        fontSize: 15.5,
                        height: 1.65,
                        color: isDark
                            ? PMCCColors.textDarkPrimary
                            : PMCCColors.textBody,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Closing Prayer Box
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: PMCCColors.warmGold.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.zero,
                        border: Border.all(
                          color: PMCCColors.warmGold,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.volunteer_activism_rounded,
                                size: 18,
                                color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'CLOSING PRAYER',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            devotion.closingPrayer,
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              height: 1.5,
                              color: isDark
                                  ? PMCCColors.textDarkPrimary
                                  : PMCCColors.textBody,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Previous Devotions Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Previous Devotions',
                  style: PMCCTypography.inspirational(
                    fontSize: 18,
                    color: isDark
                        ? PMCCColors.textDarkPrimary
                        : PMCCColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: allDevotions.length,
                itemBuilder: (context, index) {
                  final d = allDevotions[index];
                  return ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark
                            ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                            : PMCCColors.royalMagenta.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.book_outlined,
                        color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      d.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      '${d.scriptureRef} • ${d.date.day}/${d.date.month}/${d.date.year}',
                      style: TextStyle(fontSize: 12, color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                    ),
                    trailing: Icon(Icons.chevron_right_rounded, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                    onTap: () {
                      ref.read(selectedDevotionDateProvider.notifier).state = d.date;
                    },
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
