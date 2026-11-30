import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/models.dart';
import '../../../data/services/ai_planner_service.dart';
import 'trip_result_screen.dart';

class GeneratingScreen extends StatefulWidget {
  final TripRequest request;
  const GeneratingScreen({super.key, required this.request});

  @override
  State<GeneratingScreen> createState() => _GeneratingScreenState();
}

class _GeneratingScreenState extends State<GeneratingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  Timer? _timer;
  int _msgIndex = 0;

  static const _messages = [
    'Finding the best spots…',
    'Planning your days…',
    'Estimating your budget…',
    'Almost ready…',
  ];

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _timer = Timer.periodic(const Duration(milliseconds: 900), (_) {
      setState(() => _msgIndex = (_msgIndex + 1) % _messages.length);
    });
    _generate();
  }

  Future<void> _generate() async {
    final plan = await AiPlannerService().generatePlan(widget.request);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => TripResultScreen(plan: plan)),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.forest,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScaleTransition(
                scale: Tween(begin: 0.85, end: 1.05)
                    .animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.sunrise.withValues(alpha: 0.15),
                    border: Border.all(color: AppColors.sunrise, width: 2),
                  ),
                  child: const Icon(Icons.auto_awesome, color: AppColors.sunrise, size: 48),
                ),
              ),
              const SizedBox(height: 32),
              const Text('Creating your trip',
                  style: TextStyle(
                      color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(_messages[_msgIndex],
                    key: ValueKey(_msgIndex),
                    style: const TextStyle(color: Colors.white70, fontSize: 15)),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  '${r.persons} persons · ${r.days} days · ${r.travelMode}\n${r.destinations.join(', ')}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.sage, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}