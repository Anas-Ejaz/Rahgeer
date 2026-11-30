import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailing;
  final VoidCallback? onTap;
  final Color color;

  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.color = AppColors.textDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: AppColors.mist, borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon,
                      size: 20, color: color == AppColors.textDark ? AppColors.moss : color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(title,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: color)),
                ),
                if (trailing != null)
                  Text(trailing!, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textGrey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}