import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../prayer/presentation/providers/prayer_providers.dart';
import '../providers/home_providers.dart';

class EventsAndTestimoniesSection extends ConsumerStatefulWidget {
  const EventsAndTestimoniesSection({super.key});

  @override
  ConsumerState<EventsAndTestimoniesSection> createState() => _EventsAndTestimoniesSectionState();
}

class _EventsAndTestimoniesSectionState extends ConsumerState<EventsAndTestimoniesSection> {
  int _selectedTabIndex = 0; // 0 for Events, 1 for Testimonies, 2 for Prayer Wall

  @override
  Widget build(BuildContext context) {
    final events = ref.watch(upcomingEventsProvider);
    final testimonies = ref.watch(miracleTestimoniesProvider);
    final prayerRequests = ref.watch(prayerRequestsProvider);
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
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header Tag
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark
                      ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                      : PMCCColors.royalMagenta.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.zero,
                ),
                child: Icon(
                  Icons.groups_rounded,
                  color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OUR COMMUNITY',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                    ),
                  ),
                  Text(
                    'Fellowship, Testimonies & Prayer Intercession',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 3-Segmented Tab Selector
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isDark ? PMCCColors.darkSurface : PMCCColors.paleLavender,
              borderRadius: BorderRadius.zero,
              border: Border.all(
                color: Colors.transparent,
                width: 0,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 0),
                    borderRadius: BorderRadius.zero,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: _selectedTabIndex == 0
                            ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                            : Colors.transparent,
                        borderRadius: BorderRadius.zero,
                      ),
                      child: Text(
                        'Upcoming Events',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _selectedTabIndex == 0
                              ? PMCCColors.cleanWhite
                              : (isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 1),
                    borderRadius: BorderRadius.zero,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: _selectedTabIndex == 1
                            ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                            : Colors.transparent,
                        borderRadius: BorderRadius.zero,
                      ),
                      child: Text(
                        'Miracle Testimonies',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _selectedTabIndex == 1
                              ? PMCCColors.cleanWhite
                              : (isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 2),
                    borderRadius: BorderRadius.zero,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: _selectedTabIndex == 2
                            ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                            : Colors.transparent,
                        borderRadius: BorderRadius.zero,
                      ),
                      child: Text(
                        'Prayer Wall',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _selectedTabIndex == 2
                              ? PMCCColors.cleanWhite
                              : (isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Tab Content Display
          if (_selectedTabIndex == 0)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: events.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final event = events[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? PMCCColors.darkBackground : PMCCColors.softLavender.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.zero,
                    border: Border.all(
                      color: Colors.transparent,
                      width: 0,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Date Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: const BoxDecoration(
                          color: PMCCColors.deepAubergine,
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Column(
                          children: [
                            Text(
                              event.date.day.toString(),
                              style: const TextStyle(
                                color: PMCCColors.cleanWhite,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'DAY',
                              style: TextStyle(
                                color: PMCCColors.warmGold,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.access_time_rounded, size: 14, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                                const SizedBox(width: 4),
                                Text(
                                  event.time,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Icon(Icons.location_on_outlined, size: 14, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    event.location,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            )
          else if (_selectedTabIndex == 1)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: testimonies.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = testimonies[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? PMCCColors.darkBackground : PMCCColors.softLavender.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.zero,
                    border: Border.all(
                      color: Colors.transparent,
                      width: 0,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item.author,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            item.location,
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '"${item.story}"',
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textBody,
                        ),
                      ),
                    ],
                  ),
                );
              },
            )
          else
            // Prayer Wall Tab with Interactive "I Prayed" Button
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: prayerRequests.take(3).length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final pr = prayerRequests[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? PMCCColors.darkBackground : PMCCColors.softLavender.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.zero,
                    border: Border.all(
                      color: pr.hasUserPrayed
                          ? PMCCColors.royalMagenta
                          : Colors.transparent,
                      width: 1.0,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            pr.authorName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                              fontSize: 13,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                                  : PMCCColors.royalMagenta.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.zero,
                            ),
                            child: Text(
                              pr.category,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        pr.requestText,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.35,
                          color: isDark ? PMCCColors.textOnDark : PMCCColors.textBody,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ref.read(prayerRequestsProvider.notifier).togglePrayed(pr.id);
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: pr.hasUserPrayed
                                ? PMCCColors.royalMagenta
                                : Colors.transparent,
                            foregroundColor: pr.hasUserPrayed
                                ? PMCCColors.cleanWhite
                                : (isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                            side: BorderSide(
                              color: pr.hasUserPrayed
                                  ? PMCCColors.royalMagenta
                                  : PMCCColors.royalMagenta.withValues(alpha: 0.3),
                              width: 1.5,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ),
                          icon: Icon(
                            pr.hasUserPrayed ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                            size: 16,
                            color: pr.hasUserPrayed
                                ? PMCCColors.cleanWhite
                                : (isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                          ),
                          label: Text(
                            pr.hasUserPrayed
                                ? 'Prayed (${pr.prayedCount})'
                                : 'I Prayed (${pr.prayedCount})',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: pr.hasUserPrayed
                                  ? PMCCColors.cleanWhite
                                  : (isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
