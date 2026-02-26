import 'package:flutter/material.dart';
import '../core/theme.dart';

class NeumorphicInput extends StatefulWidget {
  final String? hintText;
  final TextEditingController? controller;
  final IconData? icon;
  final bool obscureText;

  const NeumorphicInput({
    super.key,
    this.hintText,
    this.controller,
    this.icon,
    this.obscureText = false,
  });

  @override
  State<NeumorphicInput> createState() => _NeumorphicInputState();
}

class _NeumorphicInputState extends State<NeumorphicInput> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (hasFocus) {
        setState(() => _isFocused = hasFocus);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          boxShadow: _isFocused 
              ? AppTheme.neumorphicShadowsInset 
              : AppTheme.neumorphicShadows,
        ),
        child: TextField(
          controller: widget.controller,
          obscureText: widget.obscureText,
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: widget.icon != null ? Icon(widget.icon, color: AppColors.accent) : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            hintStyle: TextStyle(color: AppColors.text.withOpacity(0.5)),
          ),
          style: const TextStyle(color: AppColors.text),
        ),
      ),
    );
  }
}
