import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../navigation/main_shell.dart';

class LiveTvCard extends ConsumerStatefulWidget {
  const LiveTvCard({super.key});

  @override
  ConsumerState<LiveTvCard> createState() => _LiveTvCardState();
}

class _LiveTvCardState extends ConsumerState<LiveTvCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.zero,
        gradient: const LinearGradient(
          colors: [
            PMCCColors.deepAubergine,
            PMCCColors.royalMagenta,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.transparent,
          width: 0,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.royalMagenta.withValues(alpha: 0.3),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.zero,
        child: Stack(
          children: [
            // Decorative background radial circles
            Positioned(
              right: -40,
              bottom: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: PMCCColors.royalMagenta.withValues(alpha: 0.2),
                ),
              ),
            ),
            Positioned(
              left: -30,
              top: -30,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: PMCCColors.warmGold.withValues(alpha: 0.12),
                ),
              ),
            ),

            // Main Content Layout
            Padding(
              padding: const EdgeInsets.all(22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Header Tag & Pulsing LIVE badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: PMCCColors.cleanWhite.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.tv_rounded,
                              color: PMCCColors.warmGold,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'LIVE AT PMCC',
                            style: TextStyle(
                              color: PMCCColors.warmGold,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                      FadeTransition(
                        opacity: _pulseAnimation,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: PMCCColors.red,
                            borderRadius: BorderRadius.zero,
                            boxShadow: [
                              BoxShadow(
                                color: PMCCColors.red.withValues(alpha: 0.6),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 4,
                                backgroundColor: PMCCColors.cleanWhite,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'BROADCASTING NOW',
                                style: TextStyle(
                                  color: PMCCColors.cleanWhite,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Title & Subtitle
                  const Text(
                    'Global Anointed Worship Broadcast',
                    style: TextStyle(
                      color: PMCCColors.cleanWhite,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Apostle Arsenio T. Ferriol & PMCC Pastoral Team',
                    style: TextStyle(
                      color: PMCCColors.softLavender,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Bottom Row: Viewers count & Watch Live action
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.visibility_rounded,
                            color: PMCCColors.warmGold,
                            size: 16,
                          ),
                          SizedBox(width: 6),
                          Text(
                            '1,248 Watching Now',
                            style: TextStyle(
                              color: PMCCColors.cleanWhite,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          ref.read(activeTabProvider.notifier).state = 2; // Switch to Watch tab
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: PMCCColors.warmGold,
                          foregroundColor: PMCCColors.deepAubergine,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                          elevation: 3,
                        ),
                        icon: const Icon(Icons.play_circle_fill_rounded, size: 18, color: PMCCColors.deepAubergine),
                        label: const Text(
                          'Watch Live',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: PMCCColors.deepAubergine,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
