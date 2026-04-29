import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool isDestructive;
  final Color? iconColor;
  final Color? iconBg;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.isDestructive = false,
    this.iconColor,
    this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedIconColor =
        iconColor ?? (isDestructive ? AppColors.expense : AppColors.primaryGreen);
    final resolvedIconBg =
        iconBg ?? (isDestructive ? AppColors.expense.withValues(alpha: 0.1) : AppColors.softGreen);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: resolvedIconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: resolvedIconColor, size: 19),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: isDestructive ? AppColors.expense : AppColors.textDark,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                  ],
                ],
              ),
            ),
            trailing ??
                (isDestructive
                    ? const SizedBox.shrink()
                    : const Icon(Icons.chevron_right_rounded, color: AppColors.textGrey, size: 20)),
          ],
        ),
      ),
    );
  }
}
