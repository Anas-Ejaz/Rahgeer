import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/app_store.dart';
import '../../../data/models/models.dart';
import '../../../data/services/ai_planner_service.dart';
import '../guides/guides_screen.dart';

class TripResultScreen extends StatefulWidget {
  final TripPlan plan;
  const TripResultScreen({super.key, required this.plan});

  @override
  State<TripResultScreen> createState() => _TripResultScreenState();
}

class _TripResultScreenState extends State<TripResultScreen> {
  int _day = 0;

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final r = plan.request;
    final day = plan.days[_day];
    final title = r.destinations.map((d) => d.split(',').first).join(' & ');

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.forest,
            foregroundColor: Colors.white,
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: _GlassButton(
                  icon: Icons.arrow_back_rounded, onTap: () => Navigator.pop(context)),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: _GlassButton(icon: Icons.favorite_border_rounded, onTap: () {}),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: ClipRRect(
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const AppImage(url: AppImages.mountains),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x00000000), Color(0x99000000)],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 28,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.auto_awesome,
                                  color: AppColors.sunrise, size: 16),
                              const SizedBox(width: 6),
                              Text('${r.days}-day AI plan',
                                  style: const TextStyle(color: Colors.white, fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(title,
                              maxLines: 2,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Stats row
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Stat(icon: Icons.people_outline, value: '${r.persons}', label: 'Persons'),
                      _Stat(
                          icon: AiPlannerService.modeIcon(r.travelMode),
                          value: r.travelMode,
                          label: 'Travel'),
                      _Stat(
                          icon: Icons.calendar_today_outlined,
                          value: '${r.days} days',
                          label: 'Duration'),
                      _Stat(
                          icon: Icons.account_balance_wallet_outlined,
                          value: r.budgetStyle,
                          label: 'Style'),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Text('Your itinerary',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),

          // Day tabs
          SliverToBoxAdapter(
            child: SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: plan.days.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, i) => CategoryChip(
                  label: 'Day ${i + 1}',
                  selected: _day == i,
                  onTap: () => setState(() => _day = i),
                ),
              ),
            ),
          ),

          // Timeline + budget
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(day.title,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 14),
                  ...List.generate(
                    day.stops.length,
                        (i) => _TimelineStop(
                        stop: day.stops[i], isLast: i == day.stops.length - 1),
                  ),
                  const SizedBox(height: 12),
                  _BudgetCard(plan: plan),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            GuidesScreen(initialQuery: r.destinations.first.split(',').first),
                      ),
                    ),
                    icon: const Icon(Icons.explore_outlined),
                    label: Text('Find a guide in $title'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(54),
                      shape: const StadiumBorder(),
                      foregroundColor: AppColors.trailGreen,
                      side: const BorderSide(color: AppColors.trailGreen),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom total bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, -4)),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Estimated total',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                  Text(formatPKR(plan.total),
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.forest)),
                ],
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Save Trip',
                expanded: false,
                color: AppColors.sunrise,
                textColor: AppColors.forest,
                onPressed: () {
                  AppStore.saveTrip(plan);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Trip saved to your profile'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: AppColors.forest,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _GlassButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value, label;
  const _Stat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: AppColors.moss, size: 20),
          ),
          const SizedBox(height: 6),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}

class _TimelineStop extends StatelessWidget {
  final ItineraryStop stop;
  final bool isLast;
  const _TimelineStop({required this.stop, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.sunrise.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(stop.icon, color: AppColors.forest, size: 20),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: AppColors.sage,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(stop.time,
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.trailGreen,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(stop.title,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(stop.description,
                      style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  final TripPlan plan;
  const _BudgetCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    final persons = plan.request.persons;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.forest,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: AppColors.sunrise, size: 18),
              SizedBox(width: 8),
              Text('AI budget estimate',
                  style: TextStyle(
                      color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 4),
          Text('For $persons persons · prices in PKR, may vary by season',
              style: const TextStyle(color: Colors.white60, fontSize: 12)),
          const SizedBox(height: 12),
          ...plan.budget.map((b) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Icon(b.icon, color: AppColors.sage, size: 18),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(b.label,
                      style: const TextStyle(color: Colors.white, fontSize: 14)),
                ),
                Text(formatPKR(b.amount),
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
              ],
            ),
          )),
          const Divider(color: Colors.white24, height: 24),
          Row(
            children: [
              const Text('Total',
                  style: TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
              const Spacer(),
              Text(formatPKR(plan.total),
                  style: const TextStyle(
                      color: AppColors.sunrise, fontSize: 22, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text('≈ ${formatPKR(plan.total / persons)} per person',
                style: const TextStyle(color: Colors.white60, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}