import 'package:flutter/material.dart';

import 'package:finova/core/utils/constants.dart';

class FinovaCard extends StatefulWidget {
  const FinovaCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.margin,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;

  @override
  State<FinovaCard> createState() => _FinovaCardState();
}

class _FinovaCardState extends State<FinovaCard> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final bool isDark = theme.brightness == Brightness.dark;

    final BorderRadius borderRadius = BorderRadius.circular(AppRadius.card);
    final List<BoxShadow> shadows = <BoxShadow>[
      BoxShadow(
        color: colors.shadow.withValues(
          alpha: _isHovered ? (isDark ? 0.18 : 0.1) : (isDark ? 0.14 : 0.07),
        ),
        offset: const Offset(0, 10),
        blurRadius: _isHovered ? 30 : 26,
        spreadRadius: -14,
      ),
      BoxShadow(
        color: colors.shadow.withValues(alpha: isDark ? 0.08 : 0.04),
        offset: const Offset(0, 4),
        blurRadius: 12,
        spreadRadius: -8,
      ),
    ];

    return AnimatedScale(
      duration: const Duration(milliseconds: 130),
      curve: Curves.easeOut,
      scale: _isPressed ? 0.98 : 1,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          child: Material(
            color: Colors.transparent,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOut,
              margin: widget.margin,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: borderRadius,
                border: Border.all(
                  color: colors.outlineVariant.withValues(
                    alpha:
                        _isHovered
                            ? (isDark ? 0.34 : 0.44)
                            : (isDark ? 0.24 : 0.36),
                  ),
                ),
                boxShadow: shadows,
              ),
              child: InkWell(
                onTap: widget.onTap,
                borderRadius: borderRadius,
                child: Padding(padding: widget.padding, child: widget.child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
