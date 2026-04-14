import 'package:flutter/material.dart';
import 'package:web_kanban/core/theme/app_theme.dart';

class LoadingShimmer extends StatefulWidget {
  const LoadingShimmer({
    super.key,
    this.itemCount = 5,
    this.itemHeight = 80,
    this.isColumn = true,
  });

  factory LoadingShimmer.forGrid({int count = 8}) {
    return LoadingShimmer(
      itemCount: count,
      itemHeight: 100,
      isColumn: false,
    );
  }

  final int itemCount;
  final double itemHeight;
  final bool isColumn;

  @override
  State<LoadingShimmer> createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<LoadingShimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _animation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: widget.isColumn
          ? const AlwaysScrollableScrollPhysics()
          : const NeverScrollableScrollPhysics(),
      padding: const .all(8),
      itemCount: widget.itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, index) => _ShimmerItem(
        height: widget.itemHeight,
        animation: _animation,
        widthVariation: (index % 3) * 0.1,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _ShimmerItem extends StatelessWidget {
  const _ShimmerItem({
    required this.height,
    required this.animation,
    this.widthVariation = 0.0,
  });

  final double height;
  final Animation<double> animation;
  final double widthVariation;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: .circular(12),
        border: .all(color: AppTheme.border),
      ),
      child: ClipRRect(
        borderRadius: .circular(12),
        child: ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: .bottomRight,
              end: .topLeft,
              colors: [
                Colors.transparent,
                Colors.white.withValues(alpha: 0.1),
                Colors.transparent,
              ],
              stops: [
                animation.value - 0.3,
                animation.value,
                animation.value + 0.3,
              ].map((s) => s.clamp(0.0, 1.0)).toList(),
            ).createShader(bounds);
          },
          child: Container(
            color: AppTheme.cardBackground,
            padding: const .all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Container(
                  height: 16,
                  width: MediaQuery.of(context).size.width * (0.3 + widthVariation),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: .circular(4),
                  ),
                ),
                const Spacer(),
                Container(
                  height: 12,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: .circular(3),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
