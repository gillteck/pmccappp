import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/pmcc_colors.dart';
import '../../features/radio/presentation/providers/radio_providers.dart';
import '../../features/radio/presentation/web_radio_screen.dart';

class MiniPlayerWidget extends ConsumerWidget {
  const MiniPlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final radioState = ref.watch(radioStateProvider);
    final isDismissed = ref.watch(isMiniPlayerDismissedProvider);

    // If dismissed or never played/active, hide mini player
    if (isDismissed) {
      return const SizedBox.shrink();
    }

    final program = radioState.currentProgram;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: PMCCColors.deepAubergine,
        borderRadius: BorderRadius.zero,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.transparent,
          width: 0,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.zero,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WebRadioScreen()),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Radio Thumbnail with animated ring
                Stack(
                  alignment: Alignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: PMCCColors.royalMagenta,
                      child: Icon(
                        Icons.radio_rounded,
                        color: PMCCColors.warmGold,
                        size: 20,
                      ),
                    ),
                    if (radioState.isPlaying)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: PMCCColors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),
                // Program Info Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        program.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: PMCCColors.cleanWhite,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        radioState.isPlaying
                            ? 'LIVE • ${program.presenter}'
                            : 'Paused • Tap to resume',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: radioState.isPlaying
                              ? PMCCColors.warmGold
                              : PMCCColors.softLavender,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                // Controls: Play/Pause Button
                IconButton(
                  icon: Icon(
                    radioState.isPlaying
                        ? Icons.pause_circle_filled_rounded
                        : Icons.play_circle_fill_rounded,
                    color: PMCCColors.warmGold,
                    size: 32,
                  ),
                  onPressed: () {
                    ref.read(radioStateProvider.notifier).togglePlayPause();
                  },
                ),
                // Close button
                IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: PMCCColors.softLavender,
                    size: 18,
                  ),
                  onPressed: () {
                    ref.read(isMiniPlayerDismissedProvider.notifier).state = true;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
