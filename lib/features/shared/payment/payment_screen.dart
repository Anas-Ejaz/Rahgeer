import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/app_store.dart';
import '../../../data/models/models.dart';
import 'booking_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final int amount;
  const PaymentScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.amount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _method = 'JazzCash';
  bool _paying = false;

  static const _methods = <(String, IconData)>[
    ('JazzCash', Icons.phone_android_rounded),
    ('Easypaisa', Icons.account_balance_wallet_outlined),
    ('Debit / Credit card', Icons.credit_card_rounded),
    ('Bank transfer', Icons.account_balance_outlined),
  ];

  Future<void> _pay() async {
    setState(() => _paying = true);
    // TODO: integrate real payment gateway here.
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    AppStore.addBooking(TouristBooking(
      title: widget.title,
      subtitle: widget.subtitle,
      imageUrl: widget.imageUrl,
      amount: widget.amount,
      date: formatDate(DateTime.now()),
      status: 'Confirmed',
    ));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BookingSuccessScreen(title: widget.title, amount: widget.amount),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Row(
              children: [
                AppImage(
                  url: widget.imageUrl,
                  width: 64,
                  height: 64,
                  borderRadius: BorderRadius.circular(16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.title,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                      const SizedBox(height: 2),
                      Text(widget.subtitle,
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Pay with', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ..._methods.map((m) {
            final selected = _method == m.$1;
            return GestureDetector(
              onTap: () => setState(() => _method = m.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? AppColors.trailGreen : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(m.$2, color: AppColors.moss),
                    const SizedBox(width: 14),
                    Expanded(
                        child: Text(m.$1,
                            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15))),
                    Icon(
                      selected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: selected ? AppColors.trailGreen : AppColors.sage,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Column(
              children: [
                _row('Amount', formatPKR(widget.amount)),
                const SizedBox(height: 8),
                _row('Service fee', 'Free'),
                const Divider(height: 24),
                Row(
                  children: [
                    const Text('Total',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const Spacer(),
                    Text(formatPKR(widget.amount),
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.forest)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.lock_outline_rounded, size: 16, color: AppColors.textGrey),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Your payment is held safely and released to the guide after the trip.',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: PrimaryButton(
            label: _paying ? 'Processing…' : 'Pay ${formatPKR(widget.amount)}',
            color: AppColors.sunrise,
            textColor: AppColors.forest,
            onPressed: _paying ? null : _pay,
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Row(
    children: [
      Text(label, style: const TextStyle(color: AppColors.textGrey)),
      const Spacer(),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
    ],
  );
}