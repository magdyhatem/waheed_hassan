import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
  final bool? isLoading;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? height;
  final double? borderRadius;
  final bool enabled;

  const AppButton({
    super.key,
    required this.text,
    this.isLoading,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.height,
    this.borderRadius,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveEnabled = enabled && !(isLoading ?? false) && onPressed != null;

    return SizedBox(
      width: double.infinity,
      height: height ?? 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? const Color(0xFF111111),
          foregroundColor: textColor ?? Colors.white,
          disabledBackgroundColor: const Color(0xFF9E9E9E),
          disabledForegroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        onPressed: effectiveEnabled ? onPressed : null,
        child: (isLoading ?? false)
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: effectiveEnabled
                      ? (textColor ?? Colors.white)
                      : Colors.white.withValues(alpha: 0.9),
                ),
              ),
      ),
    );
  }
}
