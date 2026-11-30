import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/place_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';

class TouristHomeScreen extends StatefulWidget {
  final VoidCallback onStartPlanning;
  const TouristHomeScreen({super.key, required this.onStartPlanning});

  @override
  State<TouristHomeScreen> createState() => _TouristHomeScreenState();
}

class _TouristHomeScreenState extends State<TouristHomeScreen> {
  String _category = 'All';

  static const _categories = <(String, IconData)>[
    ('All', Icons.apps_rounded),
    ('Mountains', Icons.terrain_outlined),
    ('Lakes', Icons.water_outlined),
    ('Forest', Icons.forest_outlined),
    ('Valleys', Icons.landscape_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final places = _category == 'All'
        ? MockData.places
        : MockData.places.where((p) => p.category == _category).toList();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 120),
          children: [
            // Greeting
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  const Expanded(
                    child: Text('Hi, Anas', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500)),
                  ),
                  CircleIconButton(
                      icon: Icons.notifications_none_rounded, showDot: true, onTap: () {}),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Big title + tall search pill (design 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('PAKISTAN',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.textGrey, letterSpacing: 1.5)),
                        SizedBox(height: 4),
                        Text('Discover\nNorthern Beauty',
                            style: TextStyle(
                                fontSize: 38, fontWeight: FontWeight.w600, height: 1.1)),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 56,
                      height: 100,
                      decoration: BoxDecoration(
                          color: Colors.white, borderRadius: BorderRadius.circular(30)),
                      child: const Icon(Icons.search_rounded, color: AppColors.forest),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // AI planner hero card (MOSS style)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _AiPlanCard(onTap: widget.onStartPlanning),
            ),
            const SizedBox(height: 24),

            // Categories
            SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, i) {
                  final c = _categories[i];
                  return CategoryChip(
                    label: c.$1,
                    icon: c.$2,
                    selected: _category == c.$1,
                    onTap: () => setState(() => _category = c.$1),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),

            // Popular places
            SizedBox(
              height: 280,
              child: places.isEmpty
                  ? const Center(child: Text('No places in this category yet'))
                  : ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: places.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, i) => PlaceCard(place: places[i]),
              ),
            ),
            const SizedBox(height: 28),

            // Guides near you
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SectionHeader(title: 'Top guides near you', onViewAll: () {}),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: MockData.guides.take(3).map((g) => GuideTile(guide: g)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AiPlanCard extends StatelessWidget {
  final VoidCallback onTap;
  const _AiPlanCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 210,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(url: AppImages.forest, borderRadius: BorderRadius.circular(28)),
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppColors.forest.withValues(alpha: 0.92)],
                ),
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, color: AppColors.sunrise, size: 14),
                    SizedBox(width: 6),
                    Text('AI Trip Planner',
                        style: TextStyle(
                            color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 16,
              bottom: 18,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Plan your perfect trip',
                            style: TextStyle(
                                color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600)),
                        SizedBox(height: 4),
                        Text('Tell us persons, days & places. Get a full plan and budget.',
                            style: TextStyle(color: Colors.white70, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    decoration: BoxDecoration(
                        color: AppColors.sunrise, borderRadius: BorderRadius.circular(30)),
                    child: const Text('Start',
                        style: TextStyle(color: AppColors.forest, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}