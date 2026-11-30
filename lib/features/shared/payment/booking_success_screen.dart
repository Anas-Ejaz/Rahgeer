import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/primary_button.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String title;
  final int amount;
  const BookingSuccessScreen({super.key, required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.forest,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.sunrise.withValues(alpha: 0.15),
                    border: Border.all(color: AppColors.sunrise, width: 2),
                  ),
                  child: const Icon(Icons.check_rounded, color: AppColors.sunrise, size: 56),
                ),
                const SizedBox(height: 28),
                const Text('Booking confirmed!',
                    style: TextStyle(
                        color: Colors.white, fontSize: 28, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Text('$title\nPaid ${formatPKR(amount)}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.5)),
                const SizedBox(height: 8),
                const Text('You can find it in Profile → My bookings.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.sage, fontSize: 13)),
                const Spacer(),
                PrimaryButton(
                  label: 'Back to home',
                  color: AppColors.sunrise,
                  textColor: AppColors.forest,
                  onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}