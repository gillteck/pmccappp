import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../providers/home_providers.dart';

class ServiceScheduleCard extends ConsumerWidget {
  const ServiceScheduleCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schedules = ref.watch(serviceSchedulesProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xEE240A3C) : const Color(0xF0FFFFFF),
        borderRadius: BorderRadius.zero,
        border: Border.all(
          color: isDark
              ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
              : PMCCColors.softLavender,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: PMCCColors.deepAubergine.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.zero,
                ),
                child: const Icon(
                  Icons.access_time_filled_rounded,
                  color: PMCCColors.deepAubergine,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Church Service Schedule',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                          ),
                    ),
                    Text(
                      'PMCC 4th Watch Official Worship Times',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 1.5),
          const SizedBox(height: 14),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: schedules.length,
            separatorBuilder: (context, index) => const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Divider(height: 1, thickness: 1.5),
            ),
            itemBuilder: (context, index) {
              final schedule = schedules[index];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: schedule.isNext ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                schedule.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: isDark
                                      ? PMCCColors.textDarkPrimary
                                      : PMCCColors.textPrimary,
                                ),
                              ),
                            ),
                            if (schedule.isNext)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: PMCCColors.warmGold.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.zero,
                                ),
                                child: const Text(
                                  'NEXT',
                                  style: TextStyle(
                                    color: PMCCColors.deepAubergine,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          schedule.dayTime,
                          style: const TextStyle(
                            color: PMCCColors.royalMagenta,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          schedule.description,
                          style: TextStyle(
                            color: isDark
                                ? PMCCColors.textSubtleDark
                                : PMCCColors.textBody,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
