import 'package:flutter/material.dart';

class SocialLoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String? iconPath;
  final IconData? icon;
  final String label;
  final Color color;
  final Color textColor;

  const SocialLoginButton({
    super.key,
    required this.onPressed,
    this.iconPath,
    this.icon,
    required this.label,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: iconPath != null
          ? Image.asset(iconPath!, height: 24)
          : Icon(icon, color: textColor),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        minimumSize: const Size(300, 50),
      ),
    );
  }
}