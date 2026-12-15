import 'package:flutter/material.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../core/theme/pmcc_theme.dart';
import '../../../../shared/widgets/pmcc_logo_widget.dart';

class AboutChurchSheet extends StatelessWidget {
  const AboutChurchSheet({super.key});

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
                const PMCCLogoWidget(size: 48, showBackgroundAura: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PMCC 4th Watch',
                        style: PMCCTypography.inspirational(
                          fontSize: 20,
                          color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                        ),
                      ),
                      Text(
                        'Pentecostal Missionary Church of Christ',
                        style: TextStyle(fontSize: 12, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close_rounded, color: isDark ? PMCCColors.cleanWhite : PMCCColors.textPrimary),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(height: 32, thickness: 1.5),
            Text(
              'Apostolic Leadership & Vision',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              'Founded under divine commission, PMCC 4th Watch is led by Apostle Arsenio T. Ferriol and Apostle Daniel Emaasit Osuret, carrying the gospel of Jesus Christ across nations in the midnight hour before His return.',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Our Core Mission',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              '• Preach the pure Word of God without compromise.\n'
              '• Gather and prepare the saints for the glorious Second Coming.\n'
              '• Demonstrate the miracle power of the Holy Spirit in healing and deliverance.\n'
              '• Establish strong, vibrant worship communities globally.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isDark ? PMCCColors.darkBackground : PMCCColors.paleLavender,
                borderRadius: BorderRadius.zero,
                border: Border.all(
                  color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contact & Support',
                    style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                  ),
                  const SizedBox(height: 6),
                  Text('Email: info@pmcc4thwatch.org', style: TextStyle(fontSize: 12, color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody)),
                  Text('Phone: +256 700 000 000 / +63 2 8000 0000', style: TextStyle(fontSize: 12, color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody)),
                  Text('Website: www.pmcc4thwatch.org', style: TextStyle(fontSize: 12, color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody)),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
