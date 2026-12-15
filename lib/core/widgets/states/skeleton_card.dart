import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_radius.dart';
import '../../theme/app_spacing.dart';

/// Hand-rolled shimmer (no extra dependency — see Section 62 reasoning).
/// A single animated gradient sweeps across placeholder blocks shaped
/// like an InstituteCard/CourseCard.
class SkeletonCard extends StatefulWidget {
  const SkeletonCard({super.key});

  @override
  State<SkeletonCard> createState() => _SkeletonCardState();
}

class _SkeletonCardState extends State<SkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        return Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.mdRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              _block(width: 64, height: 64, t: t, radius: AppRadius.sm),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _block(width: double.infinity, height: 14, t: t),
                    const SizedBox(height: AppSpacing.sm),
                    _block(width: 140, height: 12, t: t),
                    const SizedBox(height: AppSpacing.sm),
                    _block(width: 90, height: 12, t: t),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _block({
    required double width,
    required double height,
    required double t,
    double radius = 4,
  }) {
    final color = Color.lerp(AppColors.skeletonBase, AppColors.skeletonHighlight, t)!;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
    );
  }
}
