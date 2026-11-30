import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/models/models.dart';
import '../../shared/chat/chat_screen.dart';
import 'hire_guide_screen.dart';

class GuideProfileScreen extends StatelessWidget {
  final Guide guide;
  const GuideProfileScreen({super.key, required this.guide});

  static const _reviews = [
    ('Sara Ahmed', 5.0, 'Very friendly and knew every hidden spot. Highly recommended!'),
    ('Usman Ali', 4.5, 'Great planning and on time. Kids loved the trip.'),
    ('Hina Malik', 5.0, 'Felt safe the whole trip. Amazing photos spots.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Row(
              children: [
                CircleIconButton(
                    icon: Icons.arrow_back_rounded, onTap: () => Navigator.pop(context)),
                const Spacer(),
                CircleIconButton(icon: Icons.favorite_border_rounded, onTap: () {}),
              ],
            ),
            const SizedBox(height: 12),
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      InitialsAvatar(name: guide.name, size: 110),
                      if (guide.isOnline)
                        Positioned(
                          right: 6,
                          bottom: 6,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              color: AppColors.trailGreen,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(guide.name,
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textGrey),
                      Text(' ${guide.area}, Pakistan',
                          style: const TextStyle(color: AppColors.textGrey)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.trailGreen.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_rounded, size: 16, color: AppColors.trailGreen),
                        SizedBox(width: 6),
                        Text('Verified guide',
                            style: TextStyle(
                                color: AppColors.trailGreen,
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration:
              BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Row(
                children: [
                  _stat(Icons.star_rounded, '${guide.rating}', 'Rating'),
                  _divider(),
                  _stat(Icons.hiking_rounded, '${guide.toursDone}', 'Tours'),
                  _divider(),
                  _stat(Icons.chat_bubble_outline_rounded, '${guide.reviews}', 'Reviews'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('About', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(guide.bio,
                style: const TextStyle(color: AppColors.textGrey, fontSize: 14, height: 1.5)),
            const SizedBox(height: 20),
            const Text('Languages', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: guide.languages
                  .map((l) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.sage.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(l,
                    style: const TextStyle(
                        color: AppColors.forest, fontWeight: FontWeight.w500)),
              ))
                  .toList(),
            ),
            const SizedBox(height: 24),
            const Text('Reviews', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            ..._reviews.map((r) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InitialsAvatar(name: r.$1, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(r.$1, style: const TextStyle(fontWeight: FontWeight.w600)),
                            const Spacer(),
                            const Icon(Icons.star_rounded,
                                color: AppColors.sunrise, size: 16),
                            Text(' ${r.$2}', style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(r.$3,
                            style:
                            const TextStyle(color: AppColors.textGrey, fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
      bottomNavigationBar: _BottomBar(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Price', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              Text('${formatPKR(guide.pricePerDay)}/day',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.forest)),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: 56,
            height: 56,
            child: OutlinedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(
                    name: guide.name,
                    subtitle: '${guide.area} guide',
                    isOnline: guide.isOnline,
                  ),
                ),
              ),
              style: OutlinedButton.styleFrom(
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
                side: const BorderSide(color: AppColors.trailGreen),
              ),
              child: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.trailGreen),
            ),
          ),
          const SizedBox(width: 10),
          PrimaryButton(
            label: 'Hire',
            expanded: false,
            color: AppColors.sunrise,
            textColor: AppColors.forest,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HireGuideScreen(guide: guide)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, String value, String label) => Expanded(
    child: Column(
      children: [
        Icon(icon, color: AppColors.sunrise, size: 22),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
      ],
    ),
  );

  Widget _divider() => Container(width: 1, height: 40, color: AppColors.sage.withValues(alpha: 0.5));
}

/// White rounded bottom bar used on detail screens.
class _BottomBar extends StatelessWidget {
  final List<Widget> children;
  const _BottomBar({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: SafeArea(top: false, child: Row(children: children)),
    );
  }
}