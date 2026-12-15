import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../providers/bible_providers.dart';

class ReaderThemeSelector extends ConsumerWidget {
  const ReaderThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fontSize = ref.watch(readerFontSizeProvider);
    final themeMode = ref.watch(readerThemeModeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? PMCCColors.darkSurface : PMCCColors.cleanWhite,
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Reader Settings',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                    ),
              ),
              IconButton(
                icon: Icon(Icons.close_rounded, color: isDark ? PMCCColors.cleanWhite : PMCCColors.textPrimary),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Reading Theme Selector
          Text(
            'Reading Theme',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Light
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref.read(readerThemeModeProvider.notifier).state = 'light';
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: PMCCColors.cleanWhite,
                      borderRadius: BorderRadius.zero,
                      border: Border.all(
                        color: themeMode == 'light' ? PMCCColors.deepAubergine : PMCCColors.borderLight,
                        width: themeMode == 'light' ? 2.5 : 1.5,
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.wb_sunny_outlined, color: PMCCColors.deepAubergine, size: 20),
                        SizedBox(height: 4),
                        Text('Light', style: TextStyle(color: PMCCColors.deepAubergine, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Sepia
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref.read(readerThemeModeProvider.notifier).state = 'sepia';
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBF0D9),
                      borderRadius: BorderRadius.zero,
                      border: Border.all(
                        color: themeMode == 'sepia' ? const Color(0xFF5F4B32) : const Color(0xFFD4C4A8),
                        width: themeMode == 'sepia' ? 2.5 : 1.5,
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.book_outlined, color: Color(0xFF5F4B32), size: 20),
                        SizedBox(height: 4),
                        Text('Sepia', style: TextStyle(color: Color(0xFF5F4B32), fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Dark
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref.read(readerThemeModeProvider.notifier).state = 'dark';
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: PMCCColors.darkBackground,
                      borderRadius: BorderRadius.zero,
                      border: Border.all(
                        color: themeMode == 'dark' ? PMCCColors.warmGold : PMCCColors.softLavender,
                        width: themeMode == 'dark' ? 2.5 : 1.5,
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.nightlight_round, color: PMCCColors.warmGold, size: 20),
                        SizedBox(height: 4),
                        Text('Dark', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Font Size Slider
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Scripture Font Size',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
              ),
              Text(
                '${fontSize.toInt()} pt',
                style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('A', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
              Expanded(
                child: Slider(
                  value: fontSize,
                  min: 14.0,
                  max: 28.0,
                  divisions: 7,
                  activeColor: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                  onChanged: (value) {
                    ref.read(readerFontSizeProvider.notifier).state = value;
                  },
                ),
              ),
              Text('A', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
