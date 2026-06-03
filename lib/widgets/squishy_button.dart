import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SquishyButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color shadowColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  const SquishyButton({
    super.key,
    required this.child,
    required this.onTap,
    required this.backgroundColor,
    required this.shadowColor,
    this.borderRadius,
    this.padding,
  });

  @override
  State<SquishyButton> createState() => _SquishyButtonState();
}

class _SquishyButtonState extends State<SquishyButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? BorderRadius.circular(24);

    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        HapticFeedback.lightImpact();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.translationValues(0, _isPressed ? 4 : 0, 0),
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: radius,
          boxShadow: _isPressed
              ? []
              : [
                  BoxShadow(
                    color: widget.shadowColor,
                    offset: const Offset(0, 8),
                    blurRadius: 0,
                  ),
                ],
        ),
        padding: widget.padding ??
            const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: widget.child,
      ),
    );
  }
}
