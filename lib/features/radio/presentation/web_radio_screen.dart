import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import 'providers/radio_providers.dart';

class WebRadioScreen extends ConsumerStatefulWidget {
  const WebRadioScreen({super.key});

  @override
  ConsumerState<WebRadioScreen> createState() => _WebRadioScreenState();
}

class _WebRadioScreenState extends ConsumerState<WebRadioScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _visualizerController;

  @override
  void initState() {
    super.initState();
    _visualizerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    _visualizerController.dispose();
    super.dispose();
  }

  void _showSleepTimerModal(BuildContext context, WidgetRef ref) {
    final currentState = ref.read(radioStateProvider);
    showModalBottomSheet(
      context: context,
      backgroundColor: PMCCColors.deepAubergine,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
        side: BorderSide(color: PMCCColors.softLavender, width: 1.5),
      ),
      builder: (context) {
        final currentTimer = currentState.sleepTimerMinutes;
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: PMCCColors.softLavender.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.zero,
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(Icons.bedtime_rounded, color: PMCCColors.warmGold),
                  SizedBox(width: 8),
                  Text(
                    'Sleep Timer',
                    style: TextStyle(
                      color: PMCCColors.cleanWhite,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Automatically stop web radio playback after specified duration.',
                  style: TextStyle(color: PMCCColors.softLavender, fontSize: 13),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _timerChip(context, ref, 'Turn Off', null, currentTimer == null),
                  _timerChip(context, ref, '15 Minutes', 15, currentTimer == 15),
                  _timerChip(context, ref, '30 Minutes', 30, currentTimer == 30),
                  _timerChip(context, ref, '60 Minutes', 60, currentTimer == 60),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  Widget _timerChip(
    BuildContext context,
    WidgetRef ref,
    String label,
    int? minutes,
    bool isSelected,
  ) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: PMCCColors.warmGold,
      backgroundColor: PMCCColors.royalMagenta.withValues(alpha: 0.5),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      side: const BorderSide(color: PMCCColors.softLavender, width: 1.5),
      labelStyle: TextStyle(
        color: isSelected ? PMCCColors.deepAubergine : PMCCColors.cleanWhite,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
      ),
      onSelected: (selected) {
        if (selected) {
          ref.read(radioStateProvider.notifier).setSleepTimer(minutes);
          Navigator.pop(context);
        }
      },
    );
  }

  String _formatTimerCountdown(int totalSeconds) {
    final mins = totalSeconds ~/ 60;
    final secs = totalSeconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final radioState = ref.watch(radioStateProvider);
    final weeklySchedule = ref.watch(weeklyScheduleProvider);
    final currentProgram = radioState.currentProgram;

    if (radioState.isPlaying) {
      if (!_visualizerController.isAnimating) {
        _visualizerController.repeat(reverse: true);
      }
    } else {
      if (_visualizerController.isAnimating) {
        _visualizerController.stop();
      }
    }

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: PMCCColors.cleanWhite),
            onPressed: () => Navigator.maybePop(context),
          ),
          title: const Text(
            'PMCC Web Radio',
            style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.bedtime_rounded,
                color: radioState.sleepTimerMinutes != null
                    ? PMCCColors.warmGold
                    : PMCCColors.cleanWhite,
              ),
              tooltip: 'Sleep Timer',
              onPressed: () => _showSleepTimerModal(context, ref),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            child: Column(
              children: [
                // 1. Current Live Program Info Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.zero,
                    border: Border.all(color: PMCCColors.softLavender, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: const BoxDecoration(
                              color: PMCCColors.red,
                              borderRadius: BorderRadius.zero,
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.sensors_rounded, color: PMCCColors.cleanWhite, size: 14),
                                SizedBox(width: 4),
                                Text(
                                  '24/7 LIVE',
                                  style: TextStyle(
                                    color: PMCCColors.cleanWhite,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (radioState.sleepTimerMinutes != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: PMCCColors.warmGold.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.zero,
                                border: Border.all(color: PMCCColors.warmGold, width: 1),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.timer_outlined,
                                      color: PMCCColors.warmGold, size: 14),
                                  const SizedBox(width: 4),
                                  Text(
                                    _formatTimerCountdown(radioState.remainingSleepTimerSeconds),
                                    style: const TextStyle(
                                      color: PMCCColors.warmGold,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      // Custom Radio Artwork using PMCCImageMockup
                      const PMCCImageMockup(
                        width: 110,
                        height: 110,
                        title: 'Voice of Truth',
                        category: '24/7 Radio',
                        icon: Icons.radio_rounded,
                        borderRadius: BorderRadius.zero,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        currentProgram.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: PMCCColors.cleanWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        currentProgram.presenter,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: PMCCColors.softLavender,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        currentProgram.timeSlot,
                        style: const TextStyle(
                          color: PMCCColors.warmGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // 2. 24-Bar Animated Audio Visualizer Waves
                AnimatedBuilder(
                  animation: _visualizerController,
                  builder: (context, child) {
                    final isPlaying = radioState.isPlaying;
                    return SizedBox(
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(24, (index) {
                          final animVal = isPlaying
                              ? (math.sin((_visualizerController.value * math.pi * 2) + (index * 0.4)).abs())
                              : 0.15;
                          final barHeight = 8.0 + (animVal * 36.0);
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2.5),
                            width: 4,
                            height: barHeight,
                            decoration: const BoxDecoration(
                              color: PMCCColors.warmGold,
                              borderRadius: BorderRadius.zero,
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 28),

                // 3. Play / Pause Control Button
                GestureDetector(
                  onTap: () {
                    ref.read(radioStateProvider.notifier).togglePlayPause();
                  },
                  child: Container(
                    height: 84,
                    width: 84,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.zero,
                      gradient: const LinearGradient(
                        colors: [PMCCColors.warmGold, PMCCColors.royalMagenta],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: PMCCColors.royalMagenta.withValues(alpha: 0.4),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: radioState.isBuffering
                          ? const CircularProgressIndicator(color: PMCCColors.deepAubergine)
                          : Icon(
                              radioState.isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              size: 48,
                              color: PMCCColors.cleanWhite,
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // 4. Volume Control Slider
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: PMCCColors.deepAubergine.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.zero,
                    border: Border.all(color: PMCCColors.softLavender.withValues(alpha: 0.5), width: 1.0),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        radioState.volume == 0
                            ? Icons.volume_off_rounded
                            : Icons.volume_down_rounded,
                        color: PMCCColors.softLavender,
                      ),
                      Expanded(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: PMCCColors.warmGold,
                            inactiveTrackColor: PMCCColors.royalMagenta.withValues(alpha: 0.5),
                            thumbColor: PMCCColors.warmGold,
                            overlayColor: PMCCColors.warmGold.withValues(alpha: 0.2),
                          ),
                          child: Slider(
                            value: radioState.volume,
                            min: 0.0,
                            max: 1.0,
                            onChanged: (val) {
                              ref.read(radioStateProvider.notifier).setVolume(val);
                            },
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.volume_up_rounded,
                        color: PMCCColors.softLavender,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // 5. Weekly Programme Schedule Header & List
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Weekly Programme Schedule',
                    style: TextStyle(
                      color: PMCCColors.cleanWhite,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: weeklySchedule.length,
                  itemBuilder: (context, index) {
                    final prog = weeklySchedule[index];
                    final isSelected = currentProgram.id == prog.id;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? PMCCColors.deepAubergine
                            : PMCCColors.darkCard,
                        borderRadius: BorderRadius.zero,
                        border: Border.all(
                          color: isSelected
                              ? PMCCColors.warmGold
                              : PMCCColors.softLavender,
                          width: isSelected ? 2.0 : 1.5,
                        ),
                      ),
                      child: ListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: CircleAvatar(
                          backgroundColor: isSelected
                              ? PMCCColors.warmGold
                              : PMCCColors.deepAubergine,
                          child: Icon(
                            Icons.radio_rounded,
                            color: isSelected ? PMCCColors.deepAubergine : PMCCColors.warmGold,
                          ),
                        ),
                        title: Text(
                          prog.title,
                          style: const TextStyle(
                            color: PMCCColors.cleanWhite,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 2),
                            Text(
                              '${prog.presenter} • ${prog.dayOfWeek}',
                              style: const TextStyle(
                                  color: PMCCColors.softLavender, fontSize: 12),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              prog.timeSlot,
                              style: const TextStyle(
                                color: PMCCColors.warmGold,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            isSelected && radioState.isPlaying
                                ? Icons.pause_circle_filled_rounded
                                : Icons.play_circle_fill_rounded,
                            color: PMCCColors.warmGold,
                            size: 32,
                          ),
                          onPressed: () {
                            if (isSelected) {
                              ref.read(radioStateProvider.notifier).togglePlayPause();
                            } else {
                              ref.read(radioStateProvider.notifier).selectProgram(prog);
                              if (!radioState.isPlaying) {
                                ref.read(radioStateProvider.notifier).togglePlayPause();
                              }
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 36),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
