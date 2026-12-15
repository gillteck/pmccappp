import 'package:flutter/material.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../domain/models/prayer_request_model.dart';

class PrayerCard extends StatelessWidget {
  final PrayerRequestModel request;
  final VoidCallback onPrayedToggle;

  const PrayerCard({
    super.key,
    required this.request,
    required this.onPrayedToggle,
  });

  String _formatTimeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${diff.inDays}d ago';
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Healing':
        return PMCCColors.red;
      case 'Deliverance':
        return PMCCColors.royalMagenta;
      case 'Breakthrough':
        return PMCCColors.warmGold;
      case 'Family':
        return PMCCColors.royalMagenta;
      case 'Ministry':
        return PMCCColors.deepAubergine;
      default:
        return PMCCColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categoryColor = _getCategoryColor(request.category);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: isDark
              ? PMCCColors.royalMagenta.withValues(alpha: 0.25)
              : PMCCColors.softLavender,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: categoryColor == PMCCColors.warmGold
                    ? PMCCColors.warmGold.withValues(alpha: 0.25)
                    : categoryColor.withValues(alpha: 0.15),
                child: Icon(
                  request.isAnonymous
                      ? Icons.person_off_rounded
                      : Icons.person_rounded,
                  size: 20,
                  color: categoryColor == PMCCColors.warmGold ? PMCCColors.deepAubergine : categoryColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.isAnonymous
                          ? 'Anonymous Watchman'
                          : request.authorName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isDark
                            ? PMCCColors.textDarkPrimary
                            : PMCCColors.textPrimary,
                      ),
                    ),
                    Text(
                      _formatTimeAgo(request.createdAt),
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: categoryColor == PMCCColors.warmGold
                      ? PMCCColors.warmGold.withValues(alpha: 0.25)
                      : categoryColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.zero,
                ),
                child: Text(
                  request.category.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: categoryColor == PMCCColors.warmGold ? PMCCColors.deepAubergine : categoryColor,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Request Body
          Text(
            request.requestText,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.5,
              color: isDark
                  ? PMCCColors.textDarkSecondary
                  : PMCCColors.textBody,
            ),
          ),
          const SizedBox(height: 18),

          // Bottom Prayed Button & Counter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${request.prayedCount} saints interceded',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isDark
                      ? PMCCColors.textDarkMuted
                      : PMCCColors.textSecondary,
                ),
              ),
              InkWell(
                onTap: onPrayedToggle,
                borderRadius: BorderRadius.zero,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: request.hasUserPrayed
                        ? PMCCColors.royalMagenta
                        : PMCCColors.royalMagenta.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.zero,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        request.hasUserPrayed
                            ? Icons.volunteer_activism_rounded
                            : Icons.volunteer_activism_outlined,
                        size: 16,
                        color: request.hasUserPrayed
                            ? PMCCColors.cleanWhite
                            : PMCCColors.royalMagenta,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        request.hasUserPrayed ? 'I Prayed' : 'Pray',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: request.hasUserPrayed
                              ? PMCCColors.cleanWhite
                              : PMCCColors.royalMagenta,
                        ),
                      ),
                    ],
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
