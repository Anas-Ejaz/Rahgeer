import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/mock/mock_data.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rate = AppConfig.commissionRate;
    final pct = (rate * 100).round();
    final completed =
    MockData.guideBookings.where((b) => b.status == 'Completed').toList();
    final gross = completed.fold<int>(0, (s, b) => s + b.amount);
    final fee = (gross * rate).round();
    final net = gross - fee;

    return Scaffold(
      appBar: AppBar(title: const Text('Earnings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Container(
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
                const Text('Available for payout',
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 4),
                Text(formatPKR(net),
                    style: const TextStyle(
                        color: Colors.white, fontSize: 34, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('From ${formatPKR(gross)} in bookings · ${formatPKR(fee)} app fee',
                    style: const TextStyle(color: Colors.white60, fontSize: 12)),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.sunrise,
                    foregroundColor: AppColors.forest,
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                  icon: const Icon(Icons.account_balance_wallet_outlined),
                  label: const Text('Withdraw', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('How commission works',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Column(
              children: [
                _flowRow(Icons.person_outline, 'Tourist pays', formatPKR(10000)),
                _flowRow(Icons.percent_rounded, 'Rahgeer fee ($pct%)',
                    '- ${formatPKR(10000 * rate)}',
                    color: AppColors.sunrise),
                const Divider(height: 20),
                _flowRow(Icons.payments_outlined, 'You receive',
                    formatPKR(10000 * (1 - rate)),
                    bold: true),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ...completed.map((b) {
            final f = (b.amount * rate).round();
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration:
              BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(b.title,
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                      Text(b.date,
                          style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _miniCol('Paid', formatPKR(b.amount)),
                      _miniCol('Fee', '- ${formatPKR(f)}', color: AppColors.sunrise),
                      _miniCol('Net', formatPKR(b.amount - f), color: AppColors.trailGreen),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _flowRow(IconData icon, String label, String value,
      {Color color = AppColors.textDark, bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: AppColors.moss, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value,
              style: TextStyle(
                  color: color,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                  fontSize: bold ? 16 : 14)),
        ],
      ),
    );
  }

  Widget _miniCol(String label, String value, {Color color = AppColors.textDark}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
          Text(value,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }
}