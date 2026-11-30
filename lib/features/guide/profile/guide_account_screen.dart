import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/menu_tile.dart';
import '../../auth/role_select_screen.dart';
import '../earnings/earnings_screen.dart';

class GuideAccountScreen extends StatelessWidget {
  const GuideAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            const Center(
              child: Column(
                children: [
                  InitialsAvatar(name: 'Amjad & Umair', size: 96),
                  SizedBox(height: 12),
                  Text('Amjad & Umair',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified_rounded, size: 16, color: AppColors.trailGreen),
                      Text(' Verified guide · Swat',
                          style: TextStyle(color: AppColors.textGrey)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            MenuTile(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Earnings & payouts',
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const EarningsScreen())),
            ),
            MenuTile(icon: Icons.person_outline, title: 'Edit public profile', onTap: () {}),
            MenuTile(
                icon: Icons.map_outlined,
                title: 'Areas & languages',
                trailing: 'Swat',
                onTap: () {}),
            MenuTile(
                icon: Icons.badge_outlined,
                title: 'Verification (CNIC)',
                trailing: 'Verified',
                onTap: () {}),
            MenuTile(
                icon: Icons.phone_android_rounded,
                title: 'Payout method',
                trailing: 'JazzCash ••4321',
                onTap: () {}),
            MenuTile(icon: Icons.help_outline_rounded, title: 'Help & support', onTap: () {}),
            MenuTile(
              icon: Icons.logout_rounded,
              title: 'Logout',
              color: const Color(0xFFC0503A),
              onTap: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
                    (route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}