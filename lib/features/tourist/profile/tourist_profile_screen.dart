import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/menu_tile.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/app_store.dart';
import '../../../data/models/models.dart';
import '../../auth/role_select_screen.dart';
import '../../shared/chat/chat_list_screen.dart';
import '../ai_planner/trip_result_screen.dart';

class TouristProfileScreen extends StatelessWidget {
  const TouristProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            Row(
              children: [
                const InitialsAvatar(name: 'Ali Hassan', size: 64),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ali Hassan',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                      Text('ali@email.com', style: TextStyle(color: AppColors.textGrey)),
                    ],
                  ),
                ),
                CircleIconButton(icon: Icons.edit_outlined, onTap: () {}),
              ],
            ),
            const SizedBox(height: 28),

            // Saved trips
            const SectionHeader(title: 'Saved trips'),
            const SizedBox(height: 12),
            ValueListenableBuilder<List<TripPlan>>(
              valueListenable: AppStore.savedTrips,
              builder: (context, trips, _) {
                if (trips.isEmpty) {
                  return const _EmptyBox(
                      text: 'No saved trips yet.\nUse the AI planner and tap "Save Trip".');
                }
                return Column(
                  children: trips.map((t) {
                    final r = t.request;
                    return _ListCard(
                      leading: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.sunrise.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.auto_awesome, color: AppColors.forest),
                      ),
                      title: r.destinations.map((d) => d.split(',').first).join(' & '),
                      subtitle:
                      '${r.days} days · ${r.persons} persons · ${formatPKR(t.total)}',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => TripResultScreen(plan: t)),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 24),

            // Bookings
            const SectionHeader(title: 'My bookings'),
            const SizedBox(height: 12),
            ValueListenableBuilder<List<TouristBooking>>(
              valueListenable: AppStore.myBookings,
              builder: (context, bookings, _) {
                if (bookings.isEmpty) {
                  return const _EmptyBox(
                      text: 'No bookings yet.\nBook a package or hire a guide.');
                }
                return Column(
                  children: bookings
                      .map((b) => _ListCard(
                    leading: AppImage(
                      url: b.imageUrl,
                      width: 52,
                      height: 52,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: b.title,
                    subtitle: '${b.date} · ${formatPKR(b.amount)}',
                    trailing: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.trailGreen.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(b.status,
                          style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.forest)),
                    ),
                  ))
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 24),

            MenuTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'Messages',
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const ChatListScreen())),
            ),
            MenuTile(icon: Icons.settings_outlined, title: 'Settings', onTap: () {}),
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

class _ListCard extends StatelessWidget {
  final Widget leading;
  final String title, subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  const _ListCard({
    required this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                ],
              ),
            ),
            trailing ?? const Icon(Icons.chevron_right_rounded, color: AppColors.textGrey),
          ],
        ),
      ),
    );
  }
}

class _EmptyBox extends StatelessWidget {
  final String text;
  const _EmptyBox({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.sage.withValues(alpha: 0.5)),
      ),
      child: Text(text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
    );
  }
}