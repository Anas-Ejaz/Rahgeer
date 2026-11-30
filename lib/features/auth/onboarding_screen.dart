import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_image.dart';
import 'role_select_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _next(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            const AppImage(url: AppImages.onboarding),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x99000000), Color(0x00000000), Color(0x88000000)],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 48, 28, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Explore\nPure\nNature',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 54,
                        height: 1.1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Padding(
                      padding: EdgeInsets.only(left: 70),
                      child: Text('WITH RAHGEER',
                          style: TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2)),
                    ),
                    const Spacer(),
                    Center(child: _SwipeGoButton(onGo: () => _next(context))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeGoButton extends StatelessWidget {
  final VoidCallback onGo;
  const _SwipeGoButton({required this.onGo});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onGo,
      onVerticalDragEnd: (d) {
        if ((d.primaryVelocity ?? 0) < -100) onGo();
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: 80,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Column(
              children: [
                const SizedBox(height: 22),
                const Icon(Icons.keyboard_arrow_up_rounded, color: Colors.white, size: 28),
                Transform.translate(
                  offset: const Offset(0, -14),
                  child: const Icon(Icons.keyboard_arrow_up_rounded,
                      color: Colors.white70, size: 28),
                ),
                const Spacer(),
                Container(
                  width: 68,
                  height: 68,
                  margin: const EdgeInsets.only(bottom: 6),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Text('Go',
                      style: TextStyle(
                          color: AppColors.forest, fontSize: 20, fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}