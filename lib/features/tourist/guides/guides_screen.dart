import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../data/mock/mock_data.dart';
import 'guide_profile_screen.dart';

class GuidesScreen extends StatefulWidget {
  final String initialQuery;
  const GuidesScreen({super.key, this.initialQuery = ''});

  @override
  State<GuidesScreen> createState() => _GuidesScreenState();
}

class _GuidesScreenState extends State<GuidesScreen> {
  late final TextEditingController _controller =
  TextEditingController(text: widget.initialQuery);
  bool _onlineOnly = false;

  String get _query => _controller.text.trim().toLowerCase();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setQuery(String q) {
    _controller.text = q;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final areas = ['All', ...{for (final g in MockData.guides) g.area}];
    final guides = MockData.guides.where((g) {
      final matches = _query.isEmpty ||
          g.area.toLowerCase().contains(_query) ||
          g.name.toLowerCase().contains(_query);
      return matches && (!_onlineOnly || g.isOnline);
    }).toList()
      ..sort((a, b) => b.rating.compareTo(a.rating)); // best rated first
    final canPop = Navigator.canPop(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  if (canPop) ...[
                    CircleIconButton(
                        icon: Icons.arrow_back_rounded, onTap: () => Navigator.pop(context)),
                    const SizedBox(width: 12),
                  ],
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Find a local guide',
                            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600)),
                        Text('Sorted by best rating',
                            style: TextStyle(color: AppColors.textGrey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _controller,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search area, e.g. Swat',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _controller.text.isEmpty
                      ? null
                      : IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => _setQuery(''),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 46,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  CategoryChip(
                    label: 'Online now',
                    icon: Icons.bolt_rounded,
                    selected: _onlineOnly,
                    onTap: () => setState(() => _onlineOnly = !_onlineOnly),
                  ),
                  const SizedBox(width: 10),
                  ...areas.map((a) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: CategoryChip(
                      label: a,
                      selected: a == 'All' ? _query.isEmpty : _query == a.toLowerCase(),
                      onTap: () => _setQuery(a == 'All' ? '' : a),
                    ),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${guides.length} guide${guides.length == 1 ? '' : 's'} found'
                      '${_query.isEmpty ? '' : ' for "${_controller.text.trim()}"'}',
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: guides.isEmpty
                  ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('No guides in this area yet.\nTry another city.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textGrey)),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),
                itemCount: guides.length,
                itemBuilder: (context, i) => GuideTile(
                  guide: guides[i],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => GuideProfileScreen(guide: guides[i])),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}