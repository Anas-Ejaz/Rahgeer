import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/models/models.dart';
import 'generating_screen.dart';

class PlannerWizardScreen extends StatefulWidget {
  const PlannerWizardScreen({super.key});

  @override
  State<PlannerWizardScreen> createState() => _PlannerWizardScreenState();
}

class _PlannerWizardScreenState extends State<PlannerWizardScreen> {
  final _pageController = PageController();
  int _step = 0;

  int _persons = 2;
  String _mode = 'Car';
  int _days = 3;
  final List<String> _destinations = [];
  String _budget = 'Standard';

  static const _titles = [
    'How many travellers?',
    'How will you travel?',
    'How many days?',
    'Where do you want to go?',
    "What's your budget style?",
  ];

  bool get _isLast => _step == _titles.length - 1;
  bool get _canContinue => _step != 3 || _destinations.isNotEmpty;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int step) {
    setState(() => _step = step);
    _pageController.animateToPage(step,
        duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
  }

  void _next() {
    FocusScope.of(context).unfocus();
    if (!_isLast) {
      _goTo(_step + 1);
      return;
    }
    final request = TripRequest(
      persons: _persons,
      travelMode: _mode,
      days: _days,
      destinations: List.of(_destinations),
      budgetStyle: _budget,
    );
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => GeneratingScreen(request: request)));
  }

  void _back() {
    if (_step == 0) {
      Navigator.pop(context);
    } else {
      _goTo(_step - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  CircleIconButton(icon: Icons.arrow_back_rounded, onTap: _back),
                  const Expanded(
                    child: Center(
                      child: Text('AI Trip Planner',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    ),
                  ),
                  CircleIconButton(
                      icon: Icons.close_rounded, onTap: () => Navigator.pop(context)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Progress segments (MOSS style)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: List.generate(_titles.length, (i) {
                  return Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      height: 6,
                      margin: EdgeInsets.only(right: i == _titles.length - 1 ? 0 : 6),
                      decoration: BoxDecoration(
                        color: i <= _step
                            ? AppColors.trailGreen
                            : AppColors.sage.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Step ${_step + 1} of ${_titles.length}',
                        style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
                    const SizedBox(height: 6),
                    Text(_titles[_step],
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _PersonsStep(value: _persons, onChanged: (v) => setState(() => _persons = v)),
                  _TravelModeStep(value: _mode, onChanged: (v) => setState(() => _mode = v)),
                  _DaysStep(value: _days, onChanged: (v) => setState(() => _days = v)),
                  _DestinationStep(
                    selected: _destinations,
                    onAdd: (d) => setState(() {
                      if (!_destinations.contains(d)) _destinations.add(d);
                    }),
                    onRemove: (d) => setState(() => _destinations.remove(d)),
                  ),
                  _BudgetStep(value: _budget, onChanged: (v) => setState(() => _budget = v)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: PrimaryButton(
                label: _isLast ? 'Generate my plan' : 'Continue',
                icon: _isLast ? Icons.auto_awesome : null,
                color: _isLast ? AppColors.sunrise : AppColors.trailGreen,
                textColor: _isLast ? AppColors.forest : Colors.white,
                onPressed: _canContinue ? _next : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Step 1: Persons ----------------
class _PersonsStep extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const _PersonsStep({required this.value, required this.onChanged});

  static const _presets = [('Solo', 1), ('Couple', 2), ('Family', 4), ('Group', 8)];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 32),
            decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _CounterButton(
                        icon: Icons.remove_rounded,
                        onTap: value > 1 ? () => onChanged(value - 1) : null),
                    const SizedBox(width: 32),
                    Text('$value',
                        style: const TextStyle(
                            fontSize: 64, fontWeight: FontWeight.w600, color: AppColors.forest)),
                    const SizedBox(width: 32),
                    _CounterButton(
                        icon: Icons.add_rounded,
                        onTap: value < 50 ? () => onChanged(value + 1) : null),
                  ],
                ),
                Text(value == 1 ? 'person' : 'persons',
                    style: const TextStyle(color: AppColors.textGrey, fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _presets
                .map((p) => CategoryChip(
              label: '${p.$1} · ${p.$2}',
              selected: value == p.$2,
              onTap: () => onChanged(p.$2),
            ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const _CounterButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: onTap == null ? AppColors.sage.withValues(alpha: 0.4) : AppColors.forest,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

// ---------------- Step 2: Travel mode ----------------
class _TravelModeStep extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _TravelModeStep({required this.value, required this.onChanged});

  static const _modes = [
    ('Car', Icons.directions_car_rounded, 'Flexible stops, best for small groups'),
    ('Bus', Icons.directions_bus_rounded, 'Budget friendly and comfortable'),
    ('Airplane', Icons.flight_rounded, 'Fastest for long distances'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: _modes
          .map((m) => _SelectCard(
        title: m.$1,
        subtitle: m.$3,
        icon: m.$2,
        selected: value == m.$1,
        onTap: () => onChanged(m.$1),
      ))
          .toList(),
    );
  }
}

// ---------------- Step 3: Days ----------------
class _DaysStep extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const _DaysStep({required this.value, required this.onChanged});

  static const _presets = [('Weekend', 2), ('Short', 4), ('Week', 7), ('Long', 10)];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 28, 16, 16),
            decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
            child: Column(
              children: [
                Text('$value',
                    style: const TextStyle(
                        fontSize: 64, fontWeight: FontWeight.w600, color: AppColors.forest)),
                Text(value == 1 ? 'day' : 'days · ${value - 1} nights',
                    style: const TextStyle(color: AppColors.textGrey, fontSize: 16)),
                const SizedBox(height: 12),
                Slider(
                  value: value.toDouble(),
                  min: 1,
                  max: 15,
                  divisions: 14,
                  activeColor: AppColors.trailGreen,
                  inactiveColor: AppColors.sage.withValues(alpha: 0.4),
                  onChanged: (v) => onChanged(v.round()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _presets
                .map((p) => CategoryChip(
              label: '${p.$1} · ${p.$2}d',
              selected: value == p.$2,
              onTap: () => onChanged(p.$2),
            ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ---------------- Step 4: Destinations ----------------
class _DestinationStep extends StatefulWidget {
  final List<String> selected;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;
  const _DestinationStep({required this.selected, required this.onAdd, required this.onRemove});

  @override
  State<_DestinationStep> createState() => _DestinationStepState();
}

class _DestinationStepState extends State<_DestinationStep> {
  final _controller = TextEditingController();
  String _query = '';

  static const _suggestions = [
    'Swat, Pakistan',
    'Hunza, Pakistan',
    'Skardu, Pakistan',
    'Naran, Pakistan',
    'Murree, Pakistan',
    'Lahore, Pakistan',
    'Istanbul, Turkey',
    'Dubai, UAE',
    'Baku, Azerbaijan',
    'Bali, Indonesia',
    'Paris, France',
    'Kyoto, Japan',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add(String v) {
    final t = v.trim();
    if (t.isEmpty) return;
    widget.onAdd(t);
    _controller.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final matches = _suggestions
        .where((s) =>
    s.toLowerCase().contains(_query.toLowerCase()) && !widget.selected.contains(s))
        .toList();

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        TextField(
          controller: _controller,
          textInputAction: TextInputAction.done,
          onChanged: (v) => setState(() => _query = v),
          onSubmitted: _add,
          decoration: InputDecoration(
            hintText: 'Search any city, e.g. Swat or Istanbul',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
              icon: const Icon(Icons.add_circle_rounded, color: AppColors.trailGreen),
              onPressed: () => _add(_query),
            ),
          ),
        ),
        if (widget.selected.isNotEmpty) ...[
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.selected
                .map((d) => Chip(
              label: Text(d),
              backgroundColor: AppColors.forest,
              labelStyle: const TextStyle(color: Colors.white),
              deleteIconColor: Colors.white70,
              side: BorderSide.none,
              shape: const StadiumBorder(),
              onDeleted: () => widget.onRemove(d),
            ))
                .toList(),
          ),
        ],
        const SizedBox(height: 20),
        Text(_query.isEmpty ? 'Popular destinations' : 'Suggestions',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        ...matches.map((s) => ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.location_on_outlined, color: AppColors.moss),
          ),
          title: Text(s.split(',').first,
              style: const TextStyle(fontWeight: FontWeight.w500)),
          subtitle: Text(s.split(',').last.trim(),
              style: const TextStyle(color: AppColors.textGrey)),
          trailing: const Icon(Icons.add_rounded, color: AppColors.trailGreen),
          onTap: () => _add(s),
        )),
        if (matches.isEmpty && _query.isNotEmpty)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.add_location_alt_outlined, color: AppColors.trailGreen),
            title: Text('Add "$_query"'),
            onTap: () => _add(_query),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ---------------- Step 5: Budget ----------------
class _BudgetStep extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _BudgetStep({required this.value, required this.onChanged});

  static const _options = [
    ('Economy', Icons.savings_outlined, 'Guest houses and local food'),
    ('Standard', Icons.hotel_outlined, 'Good hotels and popular restaurants'),
    ('Luxury', Icons.diamond_outlined, 'Premium resorts and private transport'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: _options
          .map((o) => _SelectCard(
        title: o.$1,
        subtitle: o.$3,
        icon: o.$2,
        selected: value == o.$1,
        onTap: () => onChanged(o.$1),
      ))
          .toList(),
    );
  }
}

// ---------------- Shared select card ----------------
class _SelectCard extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _SelectCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected ? AppColors.forest : Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: selected ? Colors.white.withValues(alpha: 0.12) : AppColors.mist,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: selected ? AppColors.sunrise : AppColors.moss),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: selected ? Colors.white : AppColors.textDark)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: TextStyle(
                          fontSize: 13,
                          color: selected ? Colors.white70 : AppColors.textGrey)),
                ],
              ),
            ),
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: selected ? AppColors.sunrise : AppColors.sage,
            ),
          ],
        ),
      ),
    );
  }
}