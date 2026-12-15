import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../shared/widgets/pmcc_logo_widget.dart';
import '../../../navigation/main_shell.dart';
import 'glowing_star_effect.dart';

class HeroBannerWidget extends ConsumerStatefulWidget {
  const HeroBannerWidget({super.key});

  @override
  ConsumerState<HeroBannerWidget> createState() => _HeroBannerWidgetState();
}

class _HeroBannerWidgetState extends ConsumerState<HeroBannerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _showJoinUsFeedback(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Welcome to PMCC! Scroll down to explore our worship events & fellowship.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.zero,
        gradient: const LinearGradient(
          colors: [
            PMCCColors.deepAubergine, // #240A3C Deep Aubergine
            PMCCColors.royalMagenta,  // #9424B5 Royal Magenta
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: PMCCColors.deepAubergine.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.zero,
        child: Stack(
          children: [
            // Ambient Star & Glow Light Effects
            const Positioned.fill(
              child: GlowingStarEffect(),
            ),

            // Background subtle pattern shapes
            Positioned(
              right: -30,
              top: -30,
              child: CircleAvatar(
                radius: 90,
                backgroundColor: PMCCColors.warmGold.withValues(alpha: 0.12),
              ),
            ),
            Positioned(
              left: -20,
              bottom: -20,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: PMCCColors.royalMagenta.withValues(alpha: 0.25),
              ),
            ),

            // Main Hero Banner Content
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Brand Logo & Badge
                      Row(
                        children: [
                          const PMCCLogoWidget(size: 38, showBackgroundAura: true),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: const BoxDecoration(
                              color: PMCCColors.warmGold,
                              borderRadius: BorderRadius.zero,
                            ),
                            child: const Text(
                              'PMCC 4th WATCH',
                              style: TextStyle(
                                color: PMCCColors.deepAubergine,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Pulsing LIVE Status Badge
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
                                'LIVE NOW',
                                style: TextStyle(
                                  color: PMCCColors.cleanWhite,
                                  fontSize: 11,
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
                  const SizedBox(height: 18),
                  const Text(
                    'Welcome to PMCC 4th Watch',
                    style: TextStyle(
                      color: PMCCColors.warmGold,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Experience the Power of End-Time Worship',
                    style: TextStyle(
                      color: PMCCColors.cleanWhite,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Experience God\'s presence, grow in faith, and walk in His purpose.',
                    style: TextStyle(
                      color: PMCCColors.softLavender,
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ref.read(activeTabProvider.notifier).state = 2; // Watch tab
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: PMCCColors.warmGold,
                            foregroundColor: PMCCColors.deepAubergine,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                            elevation: 4,
                          ),
                          icon: const Icon(Icons.play_circle_fill_rounded, size: 20, color: PMCCColors.deepAubergine),
                          label: const Text(
                            'Watch Live Broadcast',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: PMCCColors.deepAubergine,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () => _showJoinUsFeedback(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: PMCCColors.cleanWhite,
                          side: const BorderSide(color: Colors.transparent, width: 0),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        icon: const Icon(Icons.event_rounded, size: 18, color: PMCCColors.softLavender),
                        label: const Text(
                          'Join Us',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                            color: PMCCColors.cleanWhite,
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
