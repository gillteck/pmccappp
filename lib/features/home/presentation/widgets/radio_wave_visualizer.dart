import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/pmcc_colors.dart';

class RadioWaveVisualizer extends StatefulWidget {
  final bool isPlaying;
  final Color barColor;

  const RadioWaveVisualizer({
    super.key,
    required this.isPlaying,
    this.barColor = PMCCColors.gold,
  });

  @override
  State<RadioWaveVisualizer> createState() => _RadioWaveVisualizerState();
}

class _RadioWaveVisualizerState extends State<RadioWaveVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant RadioWaveVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(5, (index) {
            final anim = _controller.value;
            final heightFactor = widget.isPlaying
                ? 0.3 + 0.7 * math.sin((anim * math.pi) + (index * 0.8)).abs()
                : 0.2;

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 3.5,
              height: 22 * heightFactor,
              decoration: BoxDecoration(
                color: widget.barColor,
                borderRadius: BorderRadius.zero,
              ),
            );
          }),
        );
      },
    );
  }
}
