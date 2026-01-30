import 'package:flutter/material.dart';

import '../../theme/theme.dart';

class AccountPopupItem extends StatelessWidget {
  const AccountPopupItem({
    super.key,
    this.icon,
    this.iconAsset,
    required this.label,
    required this.onTap,
    this.foregroundColor,
  });

  final IconData? icon;
  final String? iconAsset;
  final String label;
  final VoidCallback onTap;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = foregroundColor ?? theme.colorScheme.onSurface;
    final textStyle = AppTheme.textSmMedium.copyWith(color: color);
    final Widget leading = iconAsset != null
        ? Image.asset(
            iconAsset!,
            width: 16,
            height: 16,
            color: color,
            colorBlendMode: BlendMode.srcIn,
            fit: BoxFit.contain,
          )
        : Icon(icon!, size: 16, color: color);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: textStyle)),
          ],
        ),
      ),
    );
  }
}
