import 'package:flutter/material.dart';

import '../../utils/colors.dart';

class CategoryPanel extends StatelessWidget {
  final IconData icon;
  final Gradient gradient;
  final String title;
  final VoidCallback? onTap;

  const CategoryPanel({
    super.key,
    required this.icon,
    required this.gradient,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ShaderMask(
        shaderCallback: (bounds) => gradient.createShader(bounds),
        child: Icon(
          icon,
          color: Colors.white,
          size: 28,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );
  }
}