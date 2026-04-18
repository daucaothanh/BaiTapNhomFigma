import 'package:flutter/material.dart';
import 'edit_post_screen.dart';
import 'report_post_screen.dart';

// ============================================================
// EcoTrack – Post Detail & Comments Screen (Screen 38)
// ============================================================

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key});
  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  final _ctrl = TextEditingController();
  bool _liked = false;
  int _likes = 87;
  final List<_Cmt> _cmts = [
    _Cmt('Minh Khoa', '🚴', 'Tuyệt vời! Mình cũng đang cố gắng ăn chay 3 ngày/tuần 🌱', '5 phút', 12),
    _Cmt('Lan Anh', '🌳', 'Ăn chay không khó như mình nghĩ nhỉ 😊', '23 phút', 8),
    _Cmt('Tuấn Anh', '♻️', 'Share cho bạn bè cùng thử nè! 🥗', '1 giờ', 5),
  ];

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: SafeArea(child: Column(children: [
        // Header
        Container(color: _white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.of(context).pop(),
              child: const Row(children: [
                Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                SizedBox(width: 4),
                Text('Quay lại', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                    color: _primaryGreen, fontWeight: FontWeight.w500)),
              ])),
            const Spacer(),
            const Text('Bài đăng', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded, color: _primaryGreen, size: 22),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              onSelected: (val) {
                if (val == 'edit') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditPostScreen()));
                } else if (val == 'report') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportPostScreen()));
                } else if (val == 'save') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('🔖 Đã lưu bài đăng!'),
                        backgroundColor: Color(0xFF386641), behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2)));
                }
              },
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'edit', child: Row(children: [
                  Icon(Icons.edit_rounded, size: 18, color: Color(0xFF386641)),
                  SizedBox(width: 10),
                  Text('Chỉnh sửa bài', style: TextStyle(fontFamily: 'Inter', fontSize: 13)),
                ])),
                const PopupMenuItem(value: 'save', child: Row(children: [
                  Icon(Icons.bookmark_outline_rounded, size: 18, color: Color(0xFF1565C0)),
                  SizedBox(width: 10),
                  Text('Lưu bài đăng', style: TextStyle(fontFamily: 'Inter', fontSize: 13)),
                ])),
                const PopupMenuItem(value: 'report', child: Row(children: [
                  Icon(Icons.flag_outlined, size: 18, color: Color(0xFFE53935)),
                  SizedBox(width: 10),
                  Text('Báo cáo bài', style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: Color(0xFFE53935))),
                ])),
              ],
            ),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Post
            Container(
              decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.all(14), child: Row(children: [
                  Container(width: 44, height: 44,
                    decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF4CAF50), width: 2)),
                    child: const Center(child: Text('🥗', style: TextStyle(fontSize: 22)))),
                  const SizedBox(width: 10),
                  const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Hương Giang', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                    Text('@EcoGirl_Giang · 1 giờ', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                  ]),
                ])),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text('Thử ăn chay cả tuần - ngon bất ngờ luôn! '
                      'Mỗi bữa ăn chay giảm ~2.5kg CO₂. Cộng lại cả tuần là 17.5kg! '
                      'Ai muốn thử không? 🌱 #ĂnChay #SốngXanh',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                          color: Color(0xFF444444), height: 1.6))),
                const SizedBox(height: 12),
                const Divider(color: Color(0xFFF0F0F0), height: 1),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Row(children: [
                    _actionBtn(
                      icon: _liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      label: '$_likes',
                      color: _liked ? Colors.redAccent : const Color(0xFF9E9E9E),
                      onTap: () => setState(() { _liked = !_liked; _likes += _liked ? 1 : -1; }),
                    ),
                    _actionBtn(icon: Icons.chat_bubble_outline_rounded,
                        label: '${_cmts.length}', color: const Color(0xFF9E9E9E), onTap: () {}),
                    _actionBtn(icon: Icons.share_rounded,
                        label: 'Chia sẻ', color: const Color(0xFF9E9E9E), onTap: () {}),
                  ])),
              ]),
            ),
            const SizedBox(height: 16),
            Text('${_cmts.length} bình luận', style: const TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            ..._cmts.map(_buildCmt),
          ]),
        )),

        // Comment input
        Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          color: _white,
          child: Row(children: [
            Container(width: 34, height: 34,
              decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle),
              child: const Center(child: Text('👤', style: TextStyle(fontSize: 18)))),
            const SizedBox(width: 10),
            Expanded(child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(24)),
              child: TextField(controller: _ctrl,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                decoration: const InputDecoration(hintText: 'Viết bình luận...',
                    hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 10))),
            )),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                if (_ctrl.text.isEmpty) return;
                setState(() {
                  _cmts.insert(0, _Cmt('Văn An', '🌱', _ctrl.text, 'Vừa xong', 0));
                  _ctrl.clear();
                });
              },
              child: Container(width: 36, height: 36,
                decoration: BoxDecoration(color: _primaryGreen, shape: BoxShape.circle),
                child: const Icon(Icons.send_rounded, color: Colors.white, size: 18)),
            ),
          ]),
        ),
      ])),
    );
  }

  Widget _buildCmt(_Cmt c) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 36, height: 36,
        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle),
        child: Center(child: Text(c.emoji, style: const TextStyle(fontSize: 18)))),
      const SizedBox(width: 8),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(12),
              boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 4)]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(c.author, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 2),
            Text(c.content, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 12, color: Color(0xFF444444), height: 1.4)),
          ])),
        Padding(padding: const EdgeInsets.only(left: 4, top: 3),
          child: Text(c.time, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 10, color: Color(0xFF9E9E9E)))),
      ])),
    ]),
  );

  Widget _actionBtn({required IconData icon, required String label,
      required Color color, required VoidCallback onTap}) =>
      Expanded(child: GestureDetector(onTap: onTap,
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: color)),
        ])));
}

class _Cmt { final String author, emoji, content, time; final int likes;
  _Cmt(this.author, this.emoji, this.content, this.time, this.likes); }
