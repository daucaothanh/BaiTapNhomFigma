import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Following Feed Screen (Screen 62)
// ============================================================

class FollowingFeedScreen extends StatefulWidget {
  const FollowingFeedScreen({super.key});
  @override
  State<FollowingFeedScreen> createState() => _FollowingFeedScreenState();
}

class _FollowingFeedScreenState extends State<FollowingFeedScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  final Set<int> _liked = {};

  static const _posts = [
    _FPost('Minh Khoa', '🚴', 'Đã đạp xe 20km sáng nay! Cảm giác thật tuyệt 🌿 #EcoTrack #XanhHoá', '5 phút trước', 24, 3, true),
    _FPost('Hương Giang', '🥗', 'Tuần thứ 3 ăn thuần chay rồi! Ai muốn thử công thức không? 🌱', '32 phút trước', 56, 8, false),
    _FPost('Lan Anh', '🌳', 'Hôm nay trồng được cây thứ 5! Cảm ơn EcoTrack đã đồng hành 🌳', '1 giờ trước', 89, 12, true),
    _FPost('Nam Hải', '💧', 'Vừa lắp vòi tiết kiệm nước mới. Giảm được 35% rồi! 💧', '2 giờ trước', 31, 4, false),
    _FPost('Thu Thảo', '♻️', 'Phân loại rác cả tháng – đây là kết quả! Tự hào quá 😍', '3 giờ trước', 112, 19, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Đang theo dõi', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Gợi ý', style: TextStyle(
              fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600, color: _green,
            )),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
            itemCount: _posts.length,
            itemBuilder: (_, i) {
              final p = _posts[i];
              final isLiked = _liked.contains(i);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                      child: Row(children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pushNamed('/friend-profile'),
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: const Color(0xFFE8F5E9),
                            child: Text(p.emoji, style: const TextStyle(fontSize: 20)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).pushNamed('/friend-profile'),
                            child: Text(p.author, style: const TextStyle(
                              fontFamily: 'Inter', fontSize: 13,
                              fontWeight: FontWeight.w700, color: _dark,
                            )),
                          ),
                          Text(p.time, style: const TextStyle(
                            fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                          )),
                        ])),
                        if (p.following)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text('Đang theo', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 11,
                              fontWeight: FontWeight.w600, color: _green,
                            )),
                          ),
                      ]),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed('/post-detail'),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(p.content, style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 14, color: Color(0xFF3D3D3D), height: 1.5,
                        )),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFF0F0F0), height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      child: Row(children: [
                        _ActionBtn(
                          icon: isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          label: '${p.likes + (isLiked ? 1 : 0)}',
                          color: isLiked ? Colors.redAccent : const Color(0xFF9E9E9E),
                          onTap: () => setState(() { if (isLiked) _liked.remove(i); else _liked.add(i); }),
                        ),
                        _ActionBtn(
                          icon: Icons.chat_bubble_outline_rounded,
                          label: '${p.comments}',
                          color: const Color(0xFF9E9E9E),
                          onTap: () => Navigator.of(context).pushNamed('/post-detail'),
                        ),
                        _ActionBtn(
                          icon: Icons.share_rounded,
                          label: 'Chia sẻ',
                          color: const Color(0xFF9E9E9E),
                          onTap: () {},
                        ),
                      ]),
                    ),
                  ],
                ),
              );
            },
          ),
          // FAB
          Positioned(
            right: 16, bottom: 16,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/add-post'),
              child: Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: _green,
                  shape: BoxShape.circle,
                  boxShadow: const [BoxShadow(color: Color(0x40386641), blurRadius: 12, offset: Offset(0, 4))],
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionBtn({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 5),
            Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: color)),
          ]),
        ),
      ),
    );
  }
}

class _FPost {
  final String author, emoji, content, time;
  final int likes, comments;
  final bool following;
  const _FPost(this.author, this.emoji, this.content, this.time, this.likes, this.comments, this.following);
}
