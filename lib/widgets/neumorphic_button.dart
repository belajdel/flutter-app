import 'package:flutter/material.dart';
import '../core/theme.dart';

class NeumorphicButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const NeumorphicButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
  });

  @override
  State<NeumorphicButton> createState() => _NeumorphicButtonState();
}

class _NeumorphicButtonState extends State<NeumorphicButton> {
  bool _isPressed = false;
  bool _isHovered = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    widget.onPressed();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: widget.width,
          height: widget.height,
          padding: widget.padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
            boxShadow: _isPressed 
                ? AppTheme.neumorphicShadowsInset 
                : (_isHovered ? _hoverShadows : AppTheme.neumorphicShadows),
          ),
          child: Center(child: widget.child),
        ),
      ),
    );
  }

  List<BoxShadow> get _hoverShadows => [
        BoxShadow(
          color: AppColors.lightShadow,
          offset: const Offset(-7, -7),
          blurRadius: 15,
        ),
        BoxShadow(
          color: AppColors.darkShadow,
          offset: const Offset(7, 7),
          blurRadius: 15,
        ),
      ];
}
