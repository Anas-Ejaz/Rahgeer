import 'package:flutter/material.dart';
import '../../core/widgets/floating_nav_bar.dart';
import 'ai_planner/planner_wizard_screen.dart';
import 'guides/guides_screen.dart';
import 'home/tourist_home_screen.dart';
import 'packages/packages_screen.dart';
import 'profile/tourist_profile_screen.dart';

class TouristShell extends StatefulWidget {
  const TouristShell({super.key});

  @override
  State<TouristShell> createState() => _TouristShellState();
}

class _TouristShellState extends State<TouristShell> {
  int _index = 0;

  static const _items = [
    NavItem(Icons.home_rounded, 'Home'),
    NavItem(Icons.explore_outlined, 'Guides'),
    NavItem(Icons.auto_awesome, 'AI Plan'),
    NavItem(Icons.local_offer_outlined, 'Packages'),
    NavItem(Icons.person_outline, 'Profile'),
  ];

  void _openPlanner() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const PlannerWizardScreen()));
  }

  void _onTap(int i) {
    if (i == 2) {
      _openPlanner();
      return;
    }
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          TouristHomeScreen(onStartPlanning: _openPlanner),
          const GuidesScreen(),
          const SizedBox(),
          const PackagesScreen(),
          const TouristProfileScreen(),
        ],
      ),
      bottomNavigationBar: FloatingNavBar(items: _items, currentIndex: _index, onTap: _onTap),
    );
  }
}