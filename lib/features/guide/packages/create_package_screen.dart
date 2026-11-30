import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/app_store.dart';
import '../../../data/models/models.dart';

class CreatePackageScreen extends StatefulWidget {
  const CreatePackageScreen({super.key});

  @override
  State<CreatePackageScreen> createState() => _CreatePackageScreenState();
}

class _CreatePackageScreenState extends State<CreatePackageScreen> {
  final _title = TextEditingController();
  final _area = TextEditingController();
  final _price = TextEditingController();
  final _description = TextEditingController();
  int _days = 3;
  String _category = 'Couple';
  final Set<String> _inclusions = {'Guide'};

  static const _categories = ['Couple', 'Family', 'Solo', 'Group'];
  static const _options = [
    'Hotel stay', 'Breakfast', 'All meals', 'Private car',
    'Jeep', 'Camping', 'Guide', 'Photography',
  ];

  @override
  void dispose() {
    _title.dispose();
    _area.dispose();
    _price.dispose();
    _description.dispose();
    super.dispose();
  }

  int get _priceValue => int.tryParse(_price.text.replaceAll(',', '')) ?? 0;

  void _publish() {
    if (_title.text.trim().isEmpty || _area.text.trim().isEmpty || _priceValue <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please fill title, area and price'),
        behavior: SnackBarBehavior.floating,
      ));
      return;
    }
    AppStore.addPackage(TourPackage(
      title: _title.text.trim(),
      area: _area.text.trim(),
      imageUrl: AppImages.valley, // TODO: use uploaded cover image
      days: _days,
      price: _priceValue,
      rating: 5.0,
      category: _category,
      guideName: 'Hamza Khan',
      description: _description.text.trim(),
      inclusions: _inclusions.toList(),
    ));
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Package published!'),
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.forest,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pct = (AppConfig.commissionRate * 100).round();
    final payout = (_priceValue * (1 - AppConfig.commissionRate)).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Create package')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          GestureDetector(
            onTap: () {
              // TODO: pick image with image_picker package
            },
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.sage),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_photo_alternate_outlined, size: 40, color: AppColors.moss),
                  SizedBox(height: 8),
                  Text('Add cover photo', style: TextStyle(color: AppColors.textGrey)),
                ],
              ),
            ),
          ),
          _label('Package title'),
          TextField(
              controller: _title,
              decoration: const InputDecoration(hintText: 'e.g. Romantic Swat Getaway')),
          _label('Area / City'),
          TextField(
            controller: _area,
            decoration: const InputDecoration(
                hintText: 'e.g. Swat', prefixIcon: Icon(Icons.location_on_outlined)),
          ),
          _label('Best for'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _categories
                .map((c) => CategoryChip(
              label: c,
              selected: _category == c,
              onTap: () => setState(() => _category = c),
            ))
                .toList(),
          ),
          _label('Duration'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, color: AppColors.moss),
                const SizedBox(width: 12),
                Text('$_days days',
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const Spacer(),
                IconButton(
                  onPressed: _days > 1 ? () => setState(() => _days--) : null,
                  icon: const Icon(Icons.remove_circle_outline_rounded),
                  color: AppColors.forest,
                ),
                IconButton(
                  onPressed: _days < 21 ? () => setState(() => _days++) : null,
                  icon: const Icon(Icons.add_circle_rounded),
                  color: AppColors.trailGreen,
                ),
              ],
            ),
          ),
          _label("What's included"),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _options
                .map((o) => CategoryChip(
              label: o,
              selected: _inclusions.contains(o),
              onTap: () => setState(() =>
              _inclusions.contains(o) ? _inclusions.remove(o) : _inclusions.add(o)),
            ))
                .toList(),
          ),
          _label('Price (total for the package)'),
          TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(hintText: 'e.g. 55000', prefixText: 'Rs  '),
          ),
          if (_priceValue > 0) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.trailGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'You will receive ${formatPKR(payout)} per booking after the $pct% app fee.',
                style: const TextStyle(fontSize: 13, color: AppColors.forest),
              ),
            ),
          ],
          _label('Description'),
          TextField(
            controller: _description,
            maxLines: 4,
            decoration:
            const InputDecoration(hintText: 'Describe the places, stay and experience…'),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: PrimaryButton(
            label: 'Publish package',
            color: AppColors.sunrise,
            textColor: AppColors.forest,
            onPressed: _publish,
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(top: 18, bottom: 8),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
  );
}