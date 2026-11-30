import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/primary_button.dart';
import '../../data/models/models.dart';
import 'login_screen.dart';

class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});

  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen> {
  UserRole? _role;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppAssets.logo,
                height: 70,
                errorBuilder: (context, e, s) =>
                const Icon(Icons.terrain_rounded, size: 60, color: AppColors.forest),
              ),
              const SizedBox(height: 20),
              const Text('How will you use\nRahgeer?',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, height: 1.2)),
              const SizedBox(height: 8),
              const Text('Choose your role to continue.',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 15)),
              const SizedBox(height: 24),
              _RoleCard(
                title: "I'm a Tourist",
                subtitle: 'Plan trips with AI, hire local guides and book tour packages.',
                image: AppImages.lake,
                icon: Icons.backpack_outlined,
                selected: _role == UserRole.tourist,
                onTap: () => setState(() => _role = UserRole.tourist),
              ),
              const SizedBox(height: 16),
              _RoleCard(
                title: "I'm a Guide",
                subtitle: 'Show your area, sell packages and get bookings from tourists.',
                image: AppImages.peak,
                icon: Icons.explore_outlined,
                selected: _role == UserRole.guide,
                onTap: () => setState(() => _role = UserRole.guide),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Continue',
                onPressed: _role == null
                    ? null
                    : () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen(role: _role!)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title, subtitle, image;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: selected ? AppColors.sunrise : Colors.transparent,
            width: 3,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(url: image, borderRadius: BorderRadius.circular(25)),
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.forest.withValues(alpha: 0.92),
                    AppColors.forest.withValues(alpha: 0.2),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(icon, color: Colors.white, size: 22),
                        ),
                        const SizedBox(height: 10),
                        Text(title,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(subtitle,
                            maxLines: 2,
                            style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                    color: selected ? AppColors.sunrise : Colors.white70,
                    size: 28,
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