import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/guide_tile.dart';
import '../../../data/models/models.dart';

class ChatScreen extends StatefulWidget {
  final String name;
  final String subtitle;
  final bool isOnline;
  const ChatScreen({
    super.key,
    required this.name,
    required this.subtitle,
    this.isOnline = false,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  late final List<ChatMessage> _messages = [
    ChatMessage(
      text: 'Assalam o Alaikum! How can I help you plan your trip?',
      isMe: false,
      time: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  static const _quickReplies = [
    'Are you available next week?',
    'What is your price for 3 days?',
    'Do you arrange transport?',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  void _send(String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    setState(() => _messages.add(ChatMessage(text: t, isMe: true, time: DateTime.now())));
    _controller.clear();
    _scrollDown();

    // TODO: replace with real-time chat (e.g. Firebase / WebSocket).
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() => _messages.add(ChatMessage(
        text: 'Thanks for your message! I will get back to you shortly.',
        isMe: false,
        time: DateTime.now(),
      )));
      _scrollDown();
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxBubble = MediaQuery.of(context).size.width * 0.75;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            InitialsAvatar(name: widget.name, size: 40),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                Text(widget.isOnline ? 'Online' : widget.subtitle,
                    style: TextStyle(
                        fontSize: 12,
                        color: widget.isOnline ? AppColors.trailGreen : AppColors.textGrey)),
              ],
            ),
          ],
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.call_outlined))],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, i) {
                final m = _messages[i];
                return Align(
                  alignment: m.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: maxBubble),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: m.isMe ? AppColors.forest : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: Radius.circular(m.isMe ? 20 : 4),
                        bottomRight: Radius.circular(m.isMe ? 4 : 20),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                      m.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Text(m.text,
                            style: TextStyle(
                                fontSize: 14.5,
                                color: m.isMe ? Colors.white : AppColors.textDark)),
                        const SizedBox(height: 4),
                        Text(formatTime(m.time),
                            style: TextStyle(
                                fontSize: 10,
                                color: m.isMe ? Colors.white60 : AppColors.textGrey)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (_messages.length < 3)
            SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _quickReplies.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) => CategoryChip(
                  label: _quickReplies[i],
                  selected: false,
                  onTap: () => _send(_quickReplies[i]),
                ),
              ),
            ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      decoration: const InputDecoration(hintText: 'Type a message…'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: AppColors.sunrise,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => _send(_controller.text),
                      child: const Padding(
                        padding: EdgeInsets.all(14),
                        child: Icon(Icons.send_rounded, color: AppColors.forest),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}