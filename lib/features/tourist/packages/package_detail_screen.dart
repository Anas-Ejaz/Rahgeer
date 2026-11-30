import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/glass_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/models.dart';
import '../../shared/payment/payment_screen.dart';
import '../guides/guide_profile_screen.dart';

class PackageDetailScreen extends StatelessWidget {
  final TourPackage pkg;
  const PackageDetailScreen({super.key, required this.pkg});

  static const _gallery = [AppImages.forest, AppImages.lake, AppImages.foggy, AppImages.valley];

  @override
  Widget build(BuildContext context) {
    final guide = MockData.guides.firstWhere(
          (g) => g.name == pkg.guideName,
      orElse: () => MockData.guides.first,
    );
    const heroRadius = BorderRadius.vertical(bottom: Radius.circular(36));

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 380,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(url: pkg.imageUrl, borderRadius: heroRadius),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: heroRadius,
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x55000000), Color(0x00000000), Color(0x99000000)],
                      stops: [0.0, 0.4, 1.0],
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Row(
                        children: [
                          GlassButton(
                              icon: Icons.arrow_back_ios_new_rounded,
                              onTap: () => Navigator.pop(context)),
                          const Spacer(),
                          GlassButton(icon: Icons.favorite_border_rounded, onTap: () {}),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 28,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: Colors.white, size: 16),
                          Text(' ${pkg.area}, Pakistan',
                              style: const TextStyle(color: Colors.white, fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(pkg.title,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 28, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _Stat(icon: Icons.calendar_today_outlined, value: '${pkg.days} days', label: 'Duration'),
                    _Stat(icon: Icons.groups_outlined, value: pkg.category, label: 'Best for'),
                    _Stat(icon: Icons.star_border_rounded, value: '${pkg.rating}', label: 'Rating'),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Description',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(pkg.description,
                    style: const TextStyle(color: AppColors.textGrey, fontSize: 14, height: 1.55)),
                const SizedBox(height: 22),
                const Text("What's included",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: pkg.inclusions
                      .map((i) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle_rounded,
                            size: 16, color: AppColors.trailGreen),
                        const SizedBox(width: 6),
                        Text(i, style: const TextStyle(fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ))
                      .toList(),
                ),
                const SizedBox(height: 22),
                const Row(
                  children: [
                    Text('Gallery', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                    Spacer(),
                    Text('View all', style: TextStyle(color: AppColors.textGrey)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _gallery.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, i) => AppImage(
                      url: _gallery[i],
                      width: 120,
                      height: 90,
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text('Your guide',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                GuideTile(
                  guide: guide,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => GuideProfileScreen(guide: guide)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, -4)),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Total amount',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                  Text(formatPKR(pkg.price),
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.forest)),
                ],
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Book Journey',
                expanded: false,
                color: AppColors.sunrise,
                textColor: AppColors.forest,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentScreen(
                      title: pkg.title,
                      subtitle: '${pkg.days} days · ${pkg.area} · by ${pkg.guideName}',
                      imageUrl: pkg.imageUrl,
                      amount: pkg.price,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value, label;
  const _Stat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: AppColors.moss, size: 20),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}