import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/theme/pmcc_colors.dart';

/// Reusable Visual Mockup Image Widget with loading shimmer, gradient overlay,
/// and procedural fallback visual compositions (combining PMCC brand colors & artwork).
class PMCCImageMockup extends StatelessWidget {
  final String? imageUrl;
  final String? assetPath;
  final double? width;
  final double? height;
  final double? aspectRatio;
  final BorderRadius? borderRadius;
  final BoxFit fit;
  final Gradient? overlayGradient;
  final String? title;
  final String? subtitle;
  final String? category;
  final IconData? icon;

  const PMCCImageMockup({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.width,
    this.height,
    this.aspectRatio,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.overlayGradient,
    this.title,
    this.subtitle,
    this.category,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageCore;

    final hasNetworkUrl = imageUrl != null && imageUrl!.trim().isNotEmpty && imageUrl!.startsWith('http');
    final hasAssetPath = assetPath != null && assetPath!.trim().isNotEmpty;

    if (hasNetworkUrl) {
      imageCore = Image.network(
        imageUrl!,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildShimmer(context);
        },
        errorBuilder: (context, error, stackTrace) => _buildFallbackArtwork(context),
      );
    } else if (hasAssetPath) {
      imageCore = Image.asset(
        assetPath!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildFallbackArtwork(context),
      );
    } else {
      imageCore = _buildFallbackArtwork(context);
    }

    Widget content = Stack(
      fit: StackFit.passthrough,
      children: [
        imageCore,
        if (overlayGradient != null)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(gradient: overlayGradient),
            ),
          ),
      ],
    );

    if (aspectRatio != null) {
      content = AspectRatio(
        aspectRatio: aspectRatio!,
        child: content,
      );
    }

    if (borderRadius != null) {
      content = ClipRRect(
        borderRadius: borderRadius!,
        child: content,
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: content,
    );
  }

  Widget _buildShimmer(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? PMCCColors.darkCard : PMCCColors.softLavender,
      highlightColor: isDark ? PMCCColors.deepAubergine : PMCCColors.cleanWhite,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? double.infinity,
        color: isDark ? PMCCColors.darkCard : PMCCColors.softLavender,
      ),
    );
  }

  Widget _buildFallbackArtwork(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            PMCCColors.deepAubergine,
            PMCCColors.royalMagenta,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative background elements
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: PMCCColors.warmGold.withValues(alpha: 0.15),
              ),
            ),
          ),
          Positioned(
            left: -30,
            bottom: -30,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: PMCCColors.royalMagenta.withValues(alpha: 0.25),
              ),
            ),
          ),

          // Center visual content with FittedBox to prevent any overflow
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: PMCCColors.warmGold.withValues(alpha: 0.2),
                        border: Border.all(color: PMCCColors.warmGold.withValues(alpha: 0.5), width: 1.5),
                      ),
                      child: Icon(
                        icon ?? Icons.church_rounded,
                        color: PMCCColors.warmGold,
                        size: (height != null && height! < 100) ? 18 : 28,
                      ),
                    ),
                    if (category != null) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: PMCCColors.warmGold.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Text(
                          category!.toUpperCase(),
                          style: const TextStyle(
                            color: PMCCColors.warmGold,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                    if (title != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        title!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: PMCCColors.cleanWhite,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: PMCCColors.paleLavender,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
