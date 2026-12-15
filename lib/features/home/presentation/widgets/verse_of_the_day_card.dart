import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../core/theme/pmcc_theme.dart';
import '../providers/home_providers.dart';

class VerseOfTheDayCard extends ConsumerWidget {
  const VerseOfTheDayCard({super.key});

  void _copyToClipboard(BuildContext context, VerseOfTheDay vod) {
    final textToCopy = '"${vod.text}" - ${vod.reference} (${vod.translation})';
    Clipboard.setData(ClipboardData(text: textToCopy));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Verse copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _shareVerse(VerseOfTheDay vod) {
    final textToShare = '"${vod.text}" - ${vod.reference} (${vod.translation})\nPMCC 4th Watch Mobile App';
    Share.share(textToShare);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vod = ref.watch(verseOfTheDayProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [PMCCColors.darkSurface, PMCCColors.darkCard]
              : [PMCCColors.softLavender.withValues(alpha: 0.7), PMCCColors.cleanWhite],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: isDark ? PMCCColors.softLavender : PMCCColors.borderLight,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.warmGold.withValues(alpha: 0.15),
            blurRadius: 12,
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
                  const Icon(
                    Icons.format_quote_rounded,
                    color: PMCCColors.warmGold,
                    size: 28,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'VERSE OF THE DAY',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.content_copy_rounded, size: 20),
                    tooltip: 'Copy Verse',
                    color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary,
                    onPressed: () => _copyToClipboard(context, vod),
                  ),
                  IconButton(
                    icon: const Icon(Icons.share_rounded, size: 20),
                    tooltip: 'Share Verse',
                    color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary,
                    onPressed: () => _shareVerse(vod),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '"${vod.text}"',
            style: PMCCTypography.scripture(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: isDark ? PMCCColors.textOnDark : PMCCColors.textBody,
            ),
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '— ${vod.reference} (${vod.translation})',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
