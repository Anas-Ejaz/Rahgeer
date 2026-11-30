import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/package_card.dart';
import '../../../data/mock/mock_data.dart';
import 'package_detail_screen.dart';

class PackagesScreen extends StatefulWidget {
  const PackagesScreen({super.key});

  @override
  State<PackagesScreen> createState() => _PackagesScreenState();
}

class _PackagesScreenState extends State<PackagesScreen> {
  String _category = 'All';
  String _query = '';

  static const _categories = <(String, IconData)>[
    ('All', Icons.apps_rounded),
    ('Couple', Icons.favorite_border_rounded),
    ('Family', Icons.family_restroom_rounded),
    ('Solo', Icons.person_outline_rounded),
    ('Group', Icons.groups_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final packages = MockData.packages.where((p) {
      final catOk = _category == 'All' || p.category == _category;
      final qOk = q.isEmpty || p.area.toLowerCase().contains(q) || p.title.toLowerCase().contains(q);
      return catOk && qOk;
    }).toList();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 120),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('MARKETPLACE',
                      style: TextStyle(
                          fontSize: 12, color: AppColors.textGrey, letterSpacing: 1.5)),
                  SizedBox(height: 4),
                  Text('Tour\nPackages',
                      style: TextStyle(fontSize: 38, fontWeight: FontWeight.w600, height: 1.1)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                onChanged: (v) => setState(() => _query = v.trim()),
                decoration: const InputDecoration(
                  hintText: 'Search area, e.g. Swat',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, i) {
                  final c = _categories[i];
                  return CategoryChip(
                    label: c.$1,
                    icon: c.$2,
                    selected: _category == c.$1,
                    onTap: () => setState(() => _category = c.$1),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            if (packages.isEmpty)
              const Padding(
                padding: EdgeInsets.all(40),
                child: Center(
                  child: Text('No packages found.\nTry another area or category.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textGrey)),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: packages
                      .map((p) => PackageCard(
                    pkg: p,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PackageDetailScreen(pkg: p)),
                    ),
                  ))
                      .toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}