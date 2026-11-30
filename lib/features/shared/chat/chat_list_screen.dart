import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/circle_icon_button.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../data/mock/mock_data.dart';
import 'chat_screen.dart';

class _Conv {
  final String name, subtitle, lastMessage, time;
  final int unread;
  final bool online;
  const _Conv(this.name, this.subtitle, this.lastMessage, this.time, this.unread, this.online);
}

class ChatListScreen extends StatelessWidget {
  final bool isGuide;
  const ChatListScreen({super.key, this.isGuide = false});

  List<_Conv> get _conversations {
    if (isGuide) {
      return List.generate(MockData.guideBookings.length, (i) {
        final b = MockData.guideBookings[i];
        return _Conv(b.touristName, b.title, 'Is pickup from Mingora included?',
            '1${i}:2$i', i < 2 ? 2 - i : 0, i.isEven);
      });
    }
    return List.generate(MockData.guides.length, (i) {
      final g = MockData.guides[i];
      return _Conv(g.name, '${g.area} guide', 'Sure! I am available on those dates.',
          '0${i + 8}:15', i == 0 ? 1 : 0, g.isOnline);
    });
  }

  @override
  Widget build(BuildContext context) {
    final chats = _conversations;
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
                  const Text('Messages',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search chats',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),
                itemCount: chats.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final c = chats[i];
                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ChatScreen(name: c.name, subtitle: c.subtitle, isOnline: c.online),
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.white, borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          InitialsAvatar(name: c.name, size: 52),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(c.name,
                                          style: const TextStyle(fontWeight: FontWeight.w600)),
                                    ),
                                    Text(c.time,
                                        style: const TextStyle(
                                            fontSize: 11, color: AppColors.textGrey)),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(c.lastMessage,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 13, color: AppColors.textGrey)),
                                    ),
                                    if (c.unread > 0)
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: const BoxDecoration(
                                            color: AppColors.sunrise, shape: BoxShape.circle),
                                        child: Text('${c.unread}',
                                            style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.forest)),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}