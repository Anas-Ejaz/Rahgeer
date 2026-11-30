import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/models.dart';

class GuideDashboardScreen extends StatelessWidget {
  const GuideDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bookings = MockData.guideBookings;
    final completed = bookings.where((b) => b.status == 'Completed').toList();
    final upcoming = bookings.where((b) => b.status != 'Completed').toList();
    final pending = bookings.where((b) => b.status == 'Pending').length;

    final gross = completed.fold<int>(0, (s, b) => s + b.amount);
    final commission = (gross * AppConfig.commissionRate).round();
    final net = gross - commission;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            Row(
              children: [
                const InitialsAvatar(name: 'Hamza Khan', size: 52),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome back',
                          style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                      Text('Amjad & Umair',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                CircleIconButton(
                    icon: Icons.notifications_none_rounded, showDot: true, onTap: () {}),
              ],
            ),
            const SizedBox(height: 20),
            _EarningsCard(gross: gross, commission: commission, net: net),
            const SizedBox(height: 16),
            Row(
              children: [
                const Expanded(
                    child: _MiniStat(icon: Icons.star_rounded, value: '4.9', label: 'Rating')),
                const SizedBox(width: 12),
                Expanded(
                    child: _MiniStat(
                        icon: Icons.hiking_rounded,
                        value: '${completed.length}',
                        label: 'Tours done')),
                const SizedBox(width: 12),
                Expanded(
                    child: _MiniStat(
                        icon: Icons.inbox_outlined, value: '$pending', label: 'New requests')),
              ],
            ),
            const SizedBox(height: 28),
            SectionHeader(title: 'Upcoming tours', onViewAll: () {}),
            const SizedBox(height: 12),
            ...upcoming.map((b) => _BookingTile(booking: b)),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Recent payouts'),
            const SizedBox(height: 12),
            ...completed.map((b) => _PayoutTile(booking: b)),
          ],
        ),
      ),
    );
  }
}

class _EarningsCard extends StatelessWidget {
  final int gross, commission, net;
  const _EarningsCard({required this.gross, required this.commission, required this.net});

  @override
  Widget build(BuildContext context) {
    final pct = (AppConfig.commissionRate * 100).round();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [AppColors.forest, AppColors.trailGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('This month you earned',
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 4),
          Text(formatPKR(net),
              style: const TextStyle(
                  color: Colors.white, fontSize: 34, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                _EarnCol(label: 'Bookings', value: formatPKR(gross)),
                _EarnCol(
                    label: 'App fee ($pct%)',
                    value: '- ${formatPKR(commission)}',
                    color: AppColors.sunrise),
                _EarnCol(label: 'Your payout', value: formatPKR(net)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EarnCol extends StatelessWidget {
  final String label, value;
  final Color color;
  const _EarnCol({required this.label, required this.value, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value,
                style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final String value, label;
  const _MiniStat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.moss, size: 22),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}

class _BookingTile extends StatelessWidget {
  final GuideBooking booking;
  const _BookingTile({required this.booking});

  @override
  Widget build(BuildContext context) {
    final parts = booking.date.split(' ');
    final isPending = booking.status == 'Pending';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.sunrise.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(parts.first,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.forest)),
                Text(parts.last, style: const TextStyle(fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(booking.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text('${booking.touristName} · ${booking.persons} persons',
                    style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isPending
                  ? AppColors.sunrise.withValues(alpha: 0.2)
                  : AppColors.trailGreen.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(booking.status,
                style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.forest)),
          ),
        ],
      ),
    );
  }
}

class _PayoutTile extends StatelessWidget {
  final GuideBooking booking;
  const _PayoutTile({required this.booking});

  @override
  Widget build(BuildContext context) {
    final fee = (booking.amount * AppConfig.commissionRate).round();
    final net = booking.amount - fee;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: AppColors.mist, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.payments_outlined, color: AppColors.moss),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(booking.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text('Paid ${formatPKR(booking.amount)} · Fee ${formatPKR(fee)}',
                    style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
              ],
            ),
          ),
          Text('+${formatPKR(net)}',
              style: const TextStyle(
                  color: AppColors.trailGreen, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}