import 'package:flutter/material.dart';
import '../../data/models/models.dart';
import '../theme/app_colors.dart';
import '../utils/formatters.dart';

class GuideTile extends StatelessWidget {
  final Guide guide;
  final VoidCallback? onTap;

  const GuideTile({super.key, required this.guide, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
        child: Row(
          children: [
            Stack(
              children: [
                InitialsAvatar(name: guide.name, size: 56),
                if (guide.isOnline)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.trailGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(guide.name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text('${guide.area} · ${guide.languages.join(', ')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.sunrise, size: 16),
                      Text(' ${guide.rating} (${guide.reviews})',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      const Spacer(),
                      Text('${formatPKR(guide.pricePerDay)}/day',
                          style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.trailGreen,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textGrey),
          ],
        ),
      ),
    );
  }
}

class InitialsAvatar extends StatelessWidget {
  final String name;
  final double size;
  const InitialsAvatar({super.key, required this.name, this.size = 48});

  @override
  Widget build(BuildContext context) {
    final initials = name
        .split(' ')
        .where((e) => e.isNotEmpty)
        .take(2)
        .map((e) => e[0])
        .join()
        .toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.sage.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Text(initials,
          style: TextStyle(
              color: AppColors.forest, fontWeight: FontWeight.w700, fontSize: size * 0.34)),
    );
  }
}