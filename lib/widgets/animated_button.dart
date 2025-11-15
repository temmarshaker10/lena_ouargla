import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  final String text;
  final Future<void> Function()? onPressed;
  final double height;
  final double borderRadius;

  const AnimatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 50,
    this.borderRadius = 12,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final btnColor =
        theme.elevatedButtonTheme.style?.backgroundColor?.resolve({}) ??
        (isDark ? Color(0xFF42A5F5) : Color(0xFF1877F2));

    return SizedBox(
      width: double.infinity,
      height: widget.height,
      child: ElevatedButton(
        onPressed: isLoading
            ? null
            : () async {
                setState(() => isLoading = true);
                if (widget.onPressed != null) await widget.onPressed!();
                setState(() => isLoading = false);
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
          elevation: 2,
        ),
        child: isLoading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : Text(
                widget.text,
                style:
                    theme.elevatedButtonTheme.style?.textStyle?.resolve({}) ??
                    TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
              ),
      ),
    );
  }
}
