import 'package:flutter/material.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../domain/models/testimony_model.dart';
import 'testimony_detail_sheet.dart';

class TestimonyCard extends StatelessWidget {
  final TestimonyModel testimony;

  const TestimonyCard({
    super.key,
    required this.testimony,
  });

  void _openDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      builder: (context) => TestimonyDetailSheet(testimony: testimony),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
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
          Row(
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
                  testimony.category.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${testimony.date.day}/${testimony.date.month}/${testimony.date.year}',
                style: TextStyle(
                  fontSize: 11,
                  color: isDark
                      ? PMCCColors.textDarkMuted
                      : PMCCColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            testimony.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? PMCCColors.textDarkPrimary
                  : PMCCColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            testimony.story,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.5,
              color: isDark
                  ? PMCCColors.textDarkSecondary
                  : PMCCColors.textBody,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.person_outline_rounded,
                      size: 14, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                  const SizedBox(width: 4),
                  Text(
                    testimony.author,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                    ),
                  ),
                ],
              ),
              TextButton.icon(
                onPressed: () => _openDetail(context),
                style: TextButton.styleFrom(shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero)),
                icon: Icon(Icons.auto_stories_rounded, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                label: Text(
                  'Read Full',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
