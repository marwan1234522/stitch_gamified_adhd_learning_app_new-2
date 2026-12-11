import 'package:flutter/material.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/clay_decorations.dart';
import '../../../../core/widgets/chunky_progress_bar.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';

enum AdventureNodeState {
  completed,
  active,
  locked,
}

/// Stepping stone node on the Adventure Journey Map.
/// Includes tactile press bounce feedback, gentle stage illustration floating,
/// animated progress fill, and soft live-quest pulse.
class AdventurePathNode extends StatelessWidget {
  final String stageLabel;
  final String title;
  final String? subtitle;
  final String assetPath;
  final AdventureNodeState state;
  final double progress; // 0.0 to 1.0
  final VoidCallback onTap;

  const AdventurePathNode({
    super.key,
    required this.stageLabel,
    required this.title,
    this.subtitle,
    required this.assetPath,
    required this.state,
    this.progress = 0.0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case AdventureNodeState.active:
        return _buildActiveNode(context);
      case AdventureNodeState.completed:
        return _buildCompletedNode(context);
      case AdventureNodeState.locked:
        return _buildLockedNode(context);
    }
  }

  Widget _buildActiveNode(BuildContext context) {
    return ClayBouncingButton(
      onTap: onTap,
      scaleDown: 0.96,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.secondaryFixed.withOpacity(0.55),
                  AppColors.surfaceContainerLow,
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.secondaryContainer,
                width: 2.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF40C2FD).withOpacity(0.28),
                  offset: const Offset(0, 10),
                  blurRadius: 20,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: Row(
              children: [
                // Floating 3D Dino Pod
                GentleFloatingWidget(
                  amplitude: 3.0,
                  phaseOffset: 0.2,
                  enableBreathing: true,
                  child: Container(
                    width: 64,
                    height: 64,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.08),
                          offset: const Offset(0, 4),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: SensoryImage(
                      assetPath: assetPath,
                      fallbackIcon: Icons.calculate_rounded,
                      fallbackColor: AppColors.secondary,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stageLabel,
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        title,
                        style: AppTypography.headlineSm.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          style: AppTypography.bodyMd.copyWith(
                            color: AppColors.outline,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                // Primary Go Button
                ClayBouncingButton(
                  onTap: onTap,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: ClayDecorations.primaryButton(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        context.l10n.goAction,
                        style: AppTypography.labelMd.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // "Current Quest" pill badge atop with soft breathing live dot
          PositionedDirectional(
            top: -10,
            start: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(9999),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.secondary.withOpacity(0.3),
                    offset: const Offset(0, 3),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _SoftPulseDot(
                    color: AppColors.secondaryFixed,
                    size: 7.0,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    context.l10n.currentQuest,
                    style: AppTypography.labelSm.copyWith(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedNode(BuildContext context) {
    return ClayBouncingButton(
      onTap: onTap,
      scaleDown: 0.96,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow.withOpacity(0.7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.surfaceContainer,
            width: 2.0,
          ),
        ),
        child: Row(
          children: [
            // Mascot / Badge Pod with Checkmark & gentle float
            GentleFloatingWidget(
              amplitude: 2.0,
              phaseOffset: 0.0,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          offset: const Offset(0, 3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: SensoryImage(
                      assetPath: assetPath,
                      fallbackIcon: Icons.pets_rounded,
                      fallbackColor: AppColors.primary,
                    ),
                  ),
                  PositionedDirectional(
                    top: -4,
                    end: -4,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.surfaceTint,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.check_rounded,
                          size: 13,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            // Content & Smooth Animated Progress
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stageLabel,
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.outline,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: AppTypography.headlineSm.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      SizedBox(
                        width: 96,
                        child: ChunkyProgressBar(
                          progress: progress,
                          height: 10,
                          barColor: AppColors.primary,
                          trackColor: AppColors.surfaceContainerHigh,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Play Pod
            ClayBouncingButton.icon(
              icon: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 24,
              ),
              backgroundColor: AppColors.primary,
              shadowColor: AppColors.primary,
              size: 44,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedNode(BuildContext context) {
    return ClayBouncingButton(
      onTap: onTap,
      scaleDown: 0.97,
      child: Opacity(
        opacity: 0.72,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest.withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.outlineVariant.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              GentleFloatingWidget(
                amplitude: 1.8,
                phaseOffset: 0.55,
                child: Container(
                  width: 52,
                  height: 52,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: SensoryImage(
                    assetPath: assetPath,
                    fallbackIcon: Icons.rocket_launch_rounded,
                    fallbackColor: AppColors.outline,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stageLabel,
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: AppTypography.headlineSm.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceVariant,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainer,
                ),
                child: const Center(
                  child: Icon(
                    Icons.lock_rounded,
                    size: 18,
                    color: AppColors.outline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SoftPulseDot extends StatefulWidget {
  final Color color;
  final double size;

  const _SoftPulseDot({
    required this.color,
    required this.size,
  });

  @override
  State<_SoftPulseDot> createState() => _SoftPulseDotState();
}

class _SoftPulseDotState extends State<_SoftPulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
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
        final scale = 0.85 + (_controller.value * 0.30);
        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: 0.72 + (_controller.value * 0.28),
            child: child,
          ),
        );
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color,
        ),
      ),
    );
  }
}

/// Stepping stones connector dots between adventure path nodes.
class SteppingDotsConnector extends StatefulWidget {
  final bool isPulsing;

  const SteppingDotsConnector({
    super.key,
    this.isPulsing = false,
  });

  @override
  State<SteppingDotsConnector> createState() => _SteppingDotsConnectorState();
}

class _SteppingDotsConnectorState extends State<SteppingDotsConnector>
    with SingleTickerProviderStateMixin {
  AnimationController? _pulseController;

  @override
  void initState() {
    super.initState();
    if (widget.isPulsing) {
      _pulseController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1800),
      )..repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant SteppingDotsConnector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPulsing && _pulseController == null) {
      _pulseController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1800),
      )..repeat(reverse: true);
    } else if (!widget.isPulsing && _pulseController != null) {
      _pulseController?.dispose();
      _pulseController = null;
    }
  }

  @override
  void dispose() {
    _pulseController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryFixedDim,
            ),
          ),
          const SizedBox(width: 8),
          if (widget.isPulsing && _pulseController != null)
            AnimatedBuilder(
              animation: _pulseController!,
              builder: (context, _) {
                final v = _pulseController!.value;
                return Transform.scale(
                  scale: 0.92 + (v * 0.18),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryContainer,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryContainer.withOpacity(0.3 + v * 0.35),
                          blurRadius: 4 + v * 5,
                          spreadRadius: v * 1.5,
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          else
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceContainerHighest,
              ),
            ),
          const SizedBox(width: 8),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryFixedDim,
            ),
          ),
        ],
      ),
    );
  }
}
