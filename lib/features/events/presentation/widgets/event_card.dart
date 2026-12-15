import 'package:flutter/material.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../shared/widgets/pmcc_image_mockup.dart';
import '../../domain/models/event_model.dart';

class EventCard extends StatelessWidget {
  final EventModel event;

  const EventCard({
    super.key,
    required this.event,
  });

  String _getMonthAbbr(int month) {
    const months = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
    ];
    return months[month - 1];
  }

  void _addToCalendar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${event.title}" added to your device calendar reminders!'),
        backgroundColor: PMCCColors.deepAubergine,
        action: SnackBarAction(
          label: 'OK',
          textColor: PMCCColors.warmGold,
          onPressed: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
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
            color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Event Poster Image Mockup if available
          if (event.posterUrl.isNotEmpty)
            PMCCImageMockup(
              imageUrl: event.posterUrl,
              height: 120,
              width: double.infinity,
              title: event.title,
              category: event.category,
              icon: Icons.event_rounded,
              borderRadius: BorderRadius.zero,
            ),

          // Event Header Row with Date Badge
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date Badge
                Container(
                  width: 58,
                  height: 62,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.zero,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _getMonthAbbr(event.date.month),
                        style: const TextStyle(
                          color: PMCCColors.warmGold,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                      Text(
                        '${event.date.day}',
                        style: const TextStyle(
                          color: PMCCColors.cleanWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),

                // Title & Category
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isDark
                              ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                              : PMCCColors.royalMagenta.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Text(
                          event.category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        event.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? PMCCColors.textDarkPrimary
                              : PMCCColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Details Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.access_time_rounded,
                        size: 16, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                    const SizedBox(width: 8),
                    Text(
                      event.time,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark
                            ? PMCCColors.textDarkSecondary
                            : PMCCColors.textBody,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.location_on_rounded,
                        size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        event.location,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? PMCCColors.textDarkSecondary
                              : PMCCColors.textBody,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  event.description,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: isDark
                        ? PMCCColors.textDarkMuted
                        : PMCCColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Action Button
          if (!event.isPast)
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 18, bottom: 18),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _addToCalendar(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: isDark ? PMCCColors.softLavender : PMCCColors.borderLightEmphasis,
                      width: 1.5,
                    ),
                    foregroundColor: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  icon: Icon(
                    Icons.calendar_today_rounded,
                    size: 16,
                    color: isDark ? PMCCColors.softLavender : PMCCColors.deepAubergine,
                  ),
                  label: Text(
                    'Add to Calendar',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
