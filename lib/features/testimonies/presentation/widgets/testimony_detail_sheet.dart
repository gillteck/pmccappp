import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../core/theme/pmcc_theme.dart';
import '../../domain/models/testimony_model.dart';

class TestimonyDetailSheet extends StatelessWidget {
  final TestimonyModel testimony;

  const TestimonyDetailSheet({
    super.key,
    required this.testimony,
  });

  void _shareTestimony(BuildContext context) {
    final shareText = '''
Miracle Testimony - PMCC 4th Watch
${testimony.title}

Testimony by: ${testimony.author} (${testimony.location})

"${testimony.story}"

To God be the glory!
Shared via PMCC 4th Watch Mobile App
''';
    try {
      Share.share(shareText);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Testimony copied to clipboard!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark ? PMCCColors.darkSurface : PMCCColors.cleanWhite,
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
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
                        : PMCCColors.warmGold.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.zero,
                  ),
                  child: Text(
                    testimony.category.toUpperCase(),
                    style: TextStyle(
                      color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.share_rounded, color: isDark ? PMCCColors.cleanWhite : PMCCColors.textPrimary),
                  onPressed: () => _shareTestimony(context),
                ),
                IconButton(
                  icon: Icon(Icons.close_rounded, color: isDark ? PMCCColors.cleanWhite : PMCCColors.textPrimary),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              testimony.title,
              style: PMCCTypography.inspirational(
                fontSize: 22,
                color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.person_rounded, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                const SizedBox(width: 6),
                Text(
                  testimony.author,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                ),
                const SizedBox(width: 8),
                Text(
                  '• ${testimony.location}',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                  ),
                ),
              ],
            ),
            const Divider(height: 32, thickness: 1.5),
            Text(
              testimony.story,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textBody,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _shareTestimony(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                  foregroundColor: PMCCColors.cleanWhite,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                icon: const Icon(Icons.share_rounded, size: 18, color: PMCCColors.cleanWhite),
                label: const Text('Share Miracle Testimony', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
