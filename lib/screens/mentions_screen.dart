import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Mentions Screen (Screen 75)
// ============================================================

class MentionsScreen extends StatefulWidget {
  const MentionsScreen({super.key});
  @override
  State<MentionsScreen> createState() => _MentionsScreenState();
}

class _MentionsScreenState extends State<MentionsScreen> {
  static const _green     = Color(0xFF386641);
  static const _darkGreen = Color(0xFF2D5236);
  static const _bgLight   = Color(0xFFF2F8F2);
  final Set<int> _read = {};

  static const List<_Mention> _items = [
    _Mention('Minh Khoa', '🚴', 'đã nhắc đến bạn trong bình luận',
        '"Cảm ơn @VanAn đã gợi ý tuyến đạp xe! 🚴"', '2 phút trước', false),
    _Mention('Hương Giang', '🥗', 'đã gắn thẻ bạn trong bài đăng',
        '"Cảm ơn @VanAn cùng nhóm ăn chay tuần này! 🌱"', '1 giờ trước', false),
    _Mention('EcoTrack', '🌿', 'đã đề cập bạn trong bảng xếp hạng',
        '"@VanAn đạt #4 tuần này! Tiếp tục phát huy 🏆"', '3 giờ trước', true),
    _Mention('Lan Anh', '🌳', 'đã nhắc đến bạn trong bình luận',
        '"@VanAn bạn thử công thức này chưa? 🥗"', '5 giờ trước', true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _darkGreen, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Đề cập', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _darkGreen,
        )),
        actions: [
          TextButton(
            onPressed: () => setState(() { for (int i = 0; i < _items.length; i++) _read.add(i); }),
            child: const Text('Đọc tất cả', style: TextStyle(
              fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600, color: _green,
            )),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final m = _items[i];
          final isRead = _read.contains(i) || m.isRead;
          return GestureDetector(
            onTap: () { setState(() => _read.add(i)); Navigator.of(context).pushNamed('/post-detail'); },
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isRead ? Colors.white : const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isRead ? const Color(0xFFF0F0F0) : const Color(0xFFA5D6A7),
                  width: isRead ? 1 : 1.5,
                ),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Stack(children: [
                  CircleAvatar(radius: 22, backgroundColor: const Color(0xFFE8F5E9),
                    child: Text(m.emoji, style: const TextStyle(fontSize: 22))),
                  if (!isRead)
                    Positioned(right: 0, top: 0,
                      child: Container(width: 10, height: 10,
                        decoration: const BoxDecoration(color: _green, shape: BoxShape.circle))),
                ]),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  RichText(text: TextSpan(children: [
                    TextSpan(text: m.author, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                    TextSpan(text: ' ${m.action}', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 13, color: Color(0xFF555555))),
                  ])),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(8)),
                    child: Text(m.preview, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Color(0xFF666666), fontStyle: FontStyle.italic, height: 1.4)),
                  ),
                  const SizedBox(height: 4),
                  Text(m.time, style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                ])),
                const Icon(Icons.chevron_right_rounded, color: Color(0xFFCCCCCC), size: 20),
              ]),
            ),
          );
        },
      ),
    );
  }
}

class _Mention {
  final String author, emoji, action, preview, time;
  final bool isRead;
  const _Mention(this.author, this.emoji, this.action, this.preview, this.time, this.isRead);
}
