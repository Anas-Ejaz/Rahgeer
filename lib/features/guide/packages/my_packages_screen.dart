import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/package_card.dart';
import '../../../data/app_store.dart';
import '../../../data/models/models.dart';
import 'create_package_screen.dart';

class MyPackagesScreen extends StatelessWidget {
  const MyPackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90),
        child: FloatingActionButton.extended(
          backgroundColor: AppColors.sunrise,
          foregroundColor: AppColors.forest,
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreatePackageScreen()),
          ),
          icon: const Icon(Icons.add_rounded),
          label: const Text('New package', style: TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<List<TourPackage>>(
          valueListenable: AppStore.guidePackages,
          builder: (context, packages, _) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 180),
              children: [
                const Text('My Packages',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
                Text('${packages.length} active package${packages.length == 1 ? '' : 's'}',
                    style: const TextStyle(color: AppColors.textGrey)),
                const SizedBox(height: 18),
                if (packages.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(
                      child: Text('No packages yet.\nTap "New package" to create one.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textGrey)),
                    ),
                  ),
                ...packages.map((p) => PackageCard(pkg: p)),
              ],
            );
          },
        ),
      ),
    );
  }
}