import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../core/theme/pmcc_theme.dart';
import '../../../navigation/main_shell.dart';

class OfflineBibleCard extends ConsumerWidget {
  const OfflineBibleCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xEE240A3C) : const Color(0xF0FFFFFF),
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: Colors.transparent,
          width: 0,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      Icons.menu_book_rounded,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'OFFLINE HOLY BIBLE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark
                      ? PMCCColors.royalMagenta.withValues(alpha: 0.4)
                      : PMCCColors.royalMagenta.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.zero,
                ),
                child: Text(
                  '66 BOOKS OF SCRIPTURE',
                  style: TextStyle(
                    color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '"Thy word is a lamp unto my feet, and a light unto my path."',
            style: PMCCTypography.scripture(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: isDark ? PMCCColors.textOnDark : PMCCColors.textBody,
            ),
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '— Psalm 119:105 (KJV)',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Complete Old & New Testaments',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(activeTabProvider.notifier).state = 1; // Switch to Bible tab
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                  foregroundColor: PMCCColors.cleanWhite,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                icon: const Icon(Icons.chrome_reader_mode_rounded, size: 16, color: PMCCColors.cleanWhite),
                label: const Text(
                  'Open Reader',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
