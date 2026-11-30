import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/models/models.dart';
import '../../shared/payment/payment_screen.dart';

class HireGuideScreen extends StatefulWidget {
  final Guide guide;
  const HireGuideScreen({super.key, required this.guide});

  @override
  State<HireGuideScreen> createState() => _HireGuideScreenState();
}

class _HireGuideScreenState extends State<HireGuideScreen> {
  DateTime _date = DateTime.now().add(const Duration(days: 7));
  int _days = 2;
  int _persons = 2;

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (d != null) setState(() => _date = d);
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.guide;
    final total = g.pricePerDay * _days;

    return Scaffold(
      appBar: AppBar(title: Text('Hire ${g.name.split(' ').first}')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          GuideTile(guide: g),
          const SizedBox(height: 6),
          _OptionCard(
            icon: Icons.calendar_today_outlined,
            label: 'Start date',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(formatDate(_date), style: const TextStyle(fontWeight: FontWeight.w600)),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textGrey),
              ],
            ),
            onTap: _pickDate,
          ),
          _OptionCard(
            icon: Icons.wb_sunny_outlined,
            label: 'Days',
            trailing: _Counter(
                value: _days, min: 1, max: 14, onChanged: (v) => setState(() => _days = v)),
          ),
          _OptionCard(
            icon: Icons.people_outline,
            label: 'Persons',
            trailing: _Counter(
                value: _persons,
                min: 1,
                max: 30,
                onChanged: (v) => setState(() => _persons = v)),
          ),
          const SizedBox(height: 4),
          const TextField(
            maxLines: 3,
            decoration: InputDecoration(hintText: 'Message for the guide (optional)'),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('${formatPKR(g.pricePerDay)} × $_days days'),
                    const Spacer(),
                    Text(formatPKR(total), style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    const Text('Total',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const Spacer(),
                    Text(formatPKR(total),
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.forest)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Guide fee only. Transport, stay and food are not included.',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: PrimaryButton(
            label: 'Continue to payment',
            color: AppColors.sunrise,
            textColor: AppColors.forest,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PaymentScreen(
                  title: 'Guide · ${g.name}',
                  subtitle: '$_days days from ${formatDate(_date)} · $_persons persons',
                  imageUrl: AppImages.mountains,
                  amount: total,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;
  final VoidCallback? onTap;
  const _OptionCard({required this.icon, required this.label, required this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        constraints: const BoxConstraints(minHeight: 60),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Row(
          children: [
            Icon(icon, color: AppColors.moss),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
            const Spacer(),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _Counter extends StatelessWidget {
  final int value, min, max;
  final ValueChanged<int> onChanged;
  const _Counter({required this.value, required this.min, required this.max, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: value > min ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove_circle_outline_rounded),
          color: AppColors.forest,
        ),
        SizedBox(
          width: 28,
          child: Text('$value',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ),
        IconButton(
          onPressed: value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add_circle_rounded),
          color: AppColors.trailGreen,
        ),
      ],
    );
  }
}