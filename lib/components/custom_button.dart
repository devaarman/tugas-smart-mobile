import 'package:flutter/material.dart';

enum ButtonVariant { primary, secondary, accent }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final bool isLoading;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.isLoading = false,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget button;
    switch (variant) {
      case ButtonVariant.primary:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: theme.elevatedButtonTheme.style?.copyWith(
            minimumSize: MaterialStateProperty.all(
              Size(width ?? double.infinity, height ?? 48),
            ),
            padding: MaterialStateProperty.all(padding),
          ),
          child: _buildChild(theme),
        );
        break;
      case ButtonVariant.secondary:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: theme.outlinedButtonTheme.style?.copyWith(
            minimumSize: MaterialStateProperty.all(
              Size(width ?? double.infinity, height ?? 48),
            ),
            padding: MaterialStateProperty.all(padding),
          ),
          child: _buildChild(theme),
        );
        break;
      case ButtonVariant.accent:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          style: theme.textButtonTheme.style?.copyWith(
            minimumSize: MaterialStateProperty.all(
              Size(width ?? double.infinity, height ?? 48),
            ),
            padding: MaterialStateProperty.all(padding),
          ),
          child: _buildChild(theme),
        );
        break;
    }

    return button;
  }

  Widget _buildChild(ThemeData theme) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            theme.colorScheme.onPrimary,
          ),
        ),
      );
    }

    return Text(
      text,
      style: theme.textTheme.labelLarge,
    );
  }
}