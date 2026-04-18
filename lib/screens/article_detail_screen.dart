import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Article Detail Screen (Screen 23)
// Chi tiết bài viết / mẹo xanh
// ============================================================

class ArticleDetailScreen extends StatefulWidget {
  const ArticleDetailScreen({super.key});
  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  bool _bookmarked = false;
  bool _liked = false;
  int _likes = 234;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: CustomScrollView(
        slivers: [
          // ── Hero Image / Header ────────────────────────────
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: _primaryGreen,
            leading: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const Padding(padding: EdgeInsets.all(8),
                child: CircleAvatar(backgroundColor: Colors.white24,
                  child: Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white))),
            ),
            actions: [
              IconButton(
                icon: Icon(_bookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                    color: Colors.white),
                onPressed: () => setState(() => _bookmarked = !_bookmarked),
              ),
              IconButton(
                icon: const Icon(Icons.share_rounded, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(fit: StackFit.expand, children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                  ),
                ),
                // Pattern overlay
                CustomPaint(painter: _LeafPatternPainter()),
                // Content
                Positioned(left: 20, right: 20, bottom: 20,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white24,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Text('🌱 Mẹo xanh', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 11,
                          fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                    const SizedBox(height: 10),
                    const Text('10 Thói Quen Nhỏ Giảm CO₂\nHiệu Quả Bất Ngờ',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 20,
                            fontWeight: FontWeight.w900, color: Colors.white, height: 1.2)),
                    const SizedBox(height: 10),
                    Row(children: [
                      const CircleAvatar(radius: 14, backgroundColor: Colors.white24,
                          child: Text('👨', style: TextStyle(fontSize: 14))),
                      const SizedBox(width: 8),
                      const Text('Dr. Minh Hải · 5 phút đọc',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white70)),
                      const Spacer(),
                      const Text('18/04/2025',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Colors.white60)),
                    ]),
                  ]),
                ),
              ]),
            ),
          ),

          // ── Article Content ────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Stats row
                Row(children: [
                  _statChip(Icons.remove_red_eye_outlined, '1.2K lượt xem'),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => setState(() {
                      _liked = !_liked;
                      _likes += _liked ? 1 : -1;
                    }),
                    child: _statChip(
                      _liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      '$_likes',
                      color: _liked ? Colors.redAccent : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _statChip(Icons.chat_bubble_outline_rounded, '42'),
                ]),
                const SizedBox(height: 24),

                // Introduction
                const Text('Tại sao thói quen nhỏ lại quan trọng?', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _darkGreen)),
                const SizedBox(height: 12),
                const Text(
                    'Nhiều người nghĩ rằng để cứu hành tinh, cần những hành động lớn lao. '
                    'Nhưng thực tế, những thay đổi nhỏ trong cuộc sống hàng ngày mới là '
                    'chìa khóa bền vững nhất. Một người trung bình thải ra khoảng 4-8 tấn '
                    'CO₂ mỗi năm — và 70% trong số đó đến từ những quyết định hàng ngày.',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                        color: Color(0xFF555555), height: 1.7)),
                const SizedBox(height: 24),

                // Tips list
                ..._tips.asMap().entries.map((e) {
                  final i = e.key;
                  final tip = e.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE8F5E9), width: 1.2),
                      boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 8)],
                    ),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(child: Text('${i + 1}', style: const TextStyle(
                            fontFamily: 'Inter', fontSize: 16,
                            fontWeight: FontWeight.w900, color: _primaryGreen))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(tip.title, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen)),
                        const SizedBox(height: 4),
                        Text(tip.desc, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 13, color: Color(0xFF666666), height: 1.5)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(8)),
                          child: Text('Tiết kiệm ${tip.saving}', style: const TextStyle(
                              fontFamily: 'Inter', fontSize: 11,
                              fontWeight: FontWeight.w700, color: _primaryGreen)),
                        ),
                      ])),
                    ]),
                  );
                }),

                const SizedBox(height: 8),

                // Conclusion
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('💡 Kết luận', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white)),
                    SizedBox(height: 8),
                    Text('Nếu mỗi ngày bạn thực hiện được 3-5 thói quen nhỏ này, '
                        'bạn có thể giảm tới 2 tấn CO₂/năm — tương đương việc trồng 90 cây xanh!',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                            color: Colors.white, height: 1.6)),
                  ]),
                ),

                const SizedBox(height: 24),

                // Tags
                Wrap(spacing: 8, runSpacing: 8,
                  children: ['#MẹoXanh', '#GiảmCO2', '#SốngBềnVững', '#EcoHabits']
                      .map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCEDC8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(tag, style: const TextStyle(fontFamily: 'Inter',
                        fontSize: 12, fontWeight: FontWeight.w600, color: _primaryGreen)),
                  )).toList(),
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        decoration: const BoxDecoration(color: _white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [BoxShadow(color: Color(0x12000000), blurRadius: 12, offset: Offset(0,-4))]),
        child: SizedBox(width: double.infinity, height: 52,
          child: ElevatedButton.icon(
            onPressed: () => Navigator.of(context).pushNamed('/add-log'),
            icon: const Icon(Icons.add_circle_outline_rounded, color: Colors.white),
            label: const Text('Thực hiện ngay hôm nay', style: TextStyle(
                fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700)),
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryGreen, foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statChip(IconData icon, String label, {Color? color}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE0E0E0))),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: color ?? const Color(0xFF9E9E9E)),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 12,
          color: color ?? const Color(0xFF9E9E9E))),
    ]),
  );
}

class _Tip { final String title, desc, saving; const _Tip(this.title, this.desc, this.saving); }
const _tips = [
  _Tip('Mang túi vải khi mua sắm', 'Thay thế 5 túi nhựa mỗi tuần giúp giảm 2.5kg nhựa/tháng.', '-5kg CO₂/tháng'),
  _Tip('Ăn chay ít nhất 1 ngày/tuần', 'Mỗi bữa chay tiết kiệm trung bình 1.5-2.5kg CO₂.', '-8kg CO₂/tháng'),
  _Tip('Tắt thiết bị điện hoàn toàn', 'Standby mode tiêu thụ đến 10% lượng điện nhà bạn.', '-15kg CO₂/tháng'),
  _Tip('Đi xe đạp hoặc đi bộ', 'Thay 2km ô tô bằng xe đạp mỗi ngày làm phép tính lớn.', '-12kg CO₂/tháng'),
  _Tip('Tắm ngắn hơn 5 phút', 'Mỗi phút giảm = 10L nước và 0.05kg CO₂ tiết kiệm được.', '-3kg CO₂/tháng'),
];

class _LeafPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white.withAlpha(10);
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 80, p);
    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.7), 60, p);
    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.9), 100, p);
  }
  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
