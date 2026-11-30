import 'package:flutter/material.dart';
import '../../core/widgets/floating_nav_bar.dart';
import '../shared/chat/chat_list_screen.dart';
import 'dashboard/guide_dashboard_screen.dart';
import 'packages/my_packages_screen.dart';
import 'profile/guide_account_screen.dart';
import 'requests/requests_screen.dart';

class GuideShell extends StatefulWidget {
  const GuideShell({super.key});

  @override
  State<GuideShell> createState() => _GuideShellState();
}

class _GuideShellState extends State<GuideShell> {
  int _index = 0;

  static const _items = [
    NavItem(Icons.dashboard_rounded, 'Home'),
    NavItem(Icons.inbox_outlined, 'Requests'),
    NavItem(Icons.inventory_2_outlined, 'Packages'),
    NavItem(Icons.chat_bubble_outline_rounded, 'Chats'),
    NavItem(Icons.person_outline, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: const [
          GuideDashboardScreen(),
          RequestsScreen(),
          MyPackagesScreen(),
          ChatListScreen(isGuide: true),
          GuideAccountScreen(),
        ],
      ),
      bottomNavigationBar: FloatingNavBar(
        items: _items,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}