import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import 'providers/event_providers.dart';
import 'widgets/event_card.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final upcomingEvents = ref.watch(upcomingEventsListProvider);
    final pastEvents = ref.watch(pastEventsListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final featuredEvent = upcomingEvents.isNotEmpty ? upcomingEvents.first : null;

    return DefaultTabController(
      length: 2,
      child: PMCCAppBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: const Color(0xEE240A3C),
            title: const Text('Events & Calendar', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
            bottom: const TabBar(
              indicatorColor: PMCCColors.warmGold,
              labelColor: PMCCColors.warmGold,
              unselectedLabelColor: PMCCColors.softLavender,
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              tabs: [
                Tab(text: 'Upcoming Events'),
                Tab(text: 'Past Events'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              // Tab 1: Upcoming Events
              upcomingEvents.isEmpty
                  ? const Center(child: Text('No upcoming events scheduled.'))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Large Featured Upcoming Event Hero Banner with PMCCImageMockup
                          if (featuredEvent != null) ...[
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                                  PMCCImageMockup(
                                    imageUrl: featuredEvent.posterUrl,
                                    aspectRatio: 16 / 9,
                                    width: double.infinity,
                                    title: featuredEvent.title,
                                    subtitle: featuredEvent.location,
                                    category: 'FEATURED EVENT',
                                    icon: Icons.event_available_rounded,
                                    borderRadius: BorderRadius.zero,
                                    overlayGradient: const LinearGradient(
                                      colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                              decoration: const BoxDecoration(
                                                color: PMCCColors.warmGold,
                                                borderRadius: BorderRadius.zero,
                                              ),
                                              child: const Text(
                                                'FEATURED UPCOMING EVENT',
                                                style: TextStyle(
                                                  color: PMCCColors.deepAubergine,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w900,
                                                ),
                                              ),
                                            ),
                                            const Spacer(),
                                            Icon(Icons.event_available_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                                          ],
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          featuredEvent.title,
                                          style: PMCCTypography.inspirational(
                                            fontSize: 20,
                                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Icon(Icons.calendar_month_rounded, size: 16, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                                            const SizedBox(width: 6),
                                            Text(
                                              '${featuredEvent.date.day}/${featuredEvent.date.month}/${featuredEvent.date.year} • ${featuredEvent.time}',
                                              style: TextStyle(
                                                color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Icon(Icons.location_on_rounded, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                                            const SizedBox(width: 6),
                                            Expanded(
                                              child: Text(
                                                featuredEvent.location,
                                                style: TextStyle(
                                                  color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton.icon(
                                            onPressed: () {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('"${featuredEvent.title}" saved to your calendar!'),
                                                  backgroundColor: PMCCColors.deepAubergine,
                                                ),
                                              );
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: PMCCColors.warmGold,
                                              foregroundColor: PMCCColors.deepAubergine,
                                              padding: const EdgeInsets.symmetric(vertical: 14),
                                              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                            ),
                                            icon: const Icon(Icons.add_alert_rounded, size: 18, color: PMCCColors.deepAubergine),
                                            label: const Text('Add to Calendar & Set Reminder', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.deepAubergine)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text(
                                'All Scheduled Events',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],

                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: upcomingEvents.length,
                            itemBuilder: (context, index) {
                              return EventCard(event: upcomingEvents[index]);
                            },
                          ),
                        ],
                      ),
                    ),

              // Tab 2: Past Events
              pastEvents.isEmpty
                  ? const Center(child: Text('No past events recorded.'))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      itemCount: pastEvents.length,
                      itemBuilder: (context, index) {
                        return EventCard(event: pastEvents[index]);
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
