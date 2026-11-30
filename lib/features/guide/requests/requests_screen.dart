import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/models.dart';

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  static const _extra = [
    GuideBooking(touristName: 'Kamran Javed', title: 'Kalam 2-day trip', date: '22 Dec', persons: 3, amount: 18000, status: 'Pending'),
    GuideBooking(touristName: 'Maryam Tariq', title: 'Malam Jabba ski day', date: '28 Dec', persons: 2, amount: 9000, status: 'Pending'),
  ];

  late final List<GuideBooking> _requests = [
    ...MockData.guideBookings.where((b) => b.status == 'Pending'),
    ..._extra,
  ];

  final Map<int, bool> _decided = {}; // index -> accepted?

  void _decide(int i, bool accept) {
    setState(() => _decided[i] = accept);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(accept ? 'Request accepted. Tourist notified.' : 'Request declined.'),
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.forest,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pct = (AppConfig.commissionRate * 100).round();
    final pending = _requests.length - _decided.length;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            const Text('Requests', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
            Text('$pending waiting for your reply',
                style: const TextStyle(color: AppColors.textGrey)),
            const SizedBox(height: 18),
            ...List.generate(_requests.length, (i) {
              final b = _requests[i];
              final fee = (b.amount * AppConfig.commissionRate).round();
              final decision = _decided[i];

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(16),
                decoration:
                BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InitialsAvatar(name: b.touristName, size: 48),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(b.touristName,
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w600)),
                              Text(b.title,
                                  style: const TextStyle(
                                      color: AppColors.textGrey, fontSize: 13)),
                            ],
                          ),
                        ),
                        Text(formatPKR(b.amount),
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, color: AppColors.forest)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _Info(icon: Icons.calendar_today_outlined, text: b.date),
                        const SizedBox(width: 18),
                        _Info(icon: Icons.people_outline, text: '${b.persons} persons'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.sunrise.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, size: 16, color: AppColors.sunrise),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'You receive ${formatPKR(b.amount - fee)} after $pct% app fee',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (decision == null)
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _decide(i, false),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size.fromHeight(56),
                                shape: const StadiumBorder(),
                                foregroundColor: AppColors.textDark,
                                side: const BorderSide(color: AppColors.sage),
                              ),
                              child: const Text('Decline'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: PrimaryButton(
                                label: 'Accept', onPressed: () => _decide(i, true)),
                          ),
                        ],
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: decision
                              ? AppColors.trailGreen.withValues(alpha: 0.12)
                              : AppColors.sage.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(decision ? 'Accepted' : 'Declined',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: decision ? AppColors.trailGreen : AppColors.textGrey)),
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Info({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.moss),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}