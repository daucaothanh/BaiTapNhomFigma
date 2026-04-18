import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – About App Screen (Screen 59)
// ============================================================

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  static const _features = [
    _Feature('🌿', 'Theo dõi CO₂', 'Ghi lại và phân tích lượng CO₂ phát thải hàng ngày'),
    _Feature('🏆', 'Thử thách xanh', 'Hoàn thành thử thách, kiếm điểm, mở khóa huy hiệu'),
    _Feature('👥', 'Cộng đồng', 'Kết nối với hàng nghìn người cùng sứ mệnh xanh'),
    _Feature('📊', 'Báo cáo chi tiết', 'Xem tiến trình và so sánh với cộng đồng'),
    _Feature('🌱', 'Bù đắp CO₂', 'Đóng góp trồng cây, bù đắp lượng phát thải'),
    _Feature('💡', 'Mẹo sống xanh', 'Nhận mẹo và gợi ý giúp giảm tác động môi trường'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: _dark,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 40),
                    Text('🌿', style: TextStyle(fontSize: 56)),
                    SizedBox(height: 8),
                    Text('EcoTrack', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white,
                    )),
                    Text('Phiên bản 1.0.0', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, color: Colors.white70,
                    )),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mission
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Sứ mệnh của chúng tôi', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
                      )),
                      const SizedBox(height: 10),
                      const Text(
                        'EcoTrack được tạo ra với mục tiêu giúp mỗi người Việt Nam '
                        'nhận thức rõ hơn về tác động môi trường của lối sống hàng ngày, '
                        'và trao cho họ công cụ để thực hiện thay đổi tích cực vì hành tinh.',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                            color: Color(0xFF555555), height: 1.6),
                      ),
                    ]),
                  ),

                  const SizedBox(height: 20),
                  const Text('Tính năng nổi bật', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  const SizedBox(height: 12),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10, crossAxisSpacing: 10,
                    childAspectRatio: 1.3,
                    children: _features.map((f) => Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(f.emoji, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 6),
                        Text(f.title, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                            fontWeight: FontWeight.w700, color: _dark)),
                        Text(f.desc, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontFamily: 'Inter', fontSize: 9,
                                color: Color(0xFF9E9E9E))),
                      ]),
                    )).toList(),
                  ),

                  const SizedBox(height: 20),
                  // Stats
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _StatCol('50K+', 'Người dùng'),
                        _divider(),
                        _StatCol('2.4M', 'kg CO₂ giảm'),
                        _divider(),
                        _StatCol('120K', 'Cây đã trồng'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  // Links
                  Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Column(children: [
                      _buildLink(Icons.policy_outlined, 'Chính sách bảo mật', () => Navigator.of(context).pushNamed('/privacy-policy')),
                      const Divider(height: 1, indent: 56),
                      _buildLink(Icons.help_outline_rounded, 'Trợ giúp & Phản hồi', () => Navigator.of(context).pushNamed('/help-support')),
                      const Divider(height: 1, indent: 56),
                      _buildLink(Icons.star_outline_rounded, 'Đánh giá ứng dụng', () {}),
                      const Divider(height: 1, indent: 56),
                      _buildLink(Icons.share_outlined, 'Chia sẻ với bạn bè', () => Navigator.of(context).pushNamed('/invite-friends')),
                    ]),
                  ),

                  const SizedBox(height: 24),
                  const Center(child: Text('Made with 💚 in Vietnam · © 2025 EcoTrack Team',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E)))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLink(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Icon(icon, color: _green, size: 22),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D)))),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFBDBDBD), size: 20),
        ]),
      ),
    );
  }
}

Widget _StatCol(String v, String l) => Column(children: [
  Text(v, style: const TextStyle(fontFamily: 'Inter', fontSize: 20,
      fontWeight: FontWeight.w900, color: Colors.white)),
  Text(l, style: const TextStyle(fontFamily: 'Inter', fontSize: 10, color: Colors.white70)),
]);

Widget _divider() => Container(width: 1, height: 40, color: Colors.white24);

class _Feature {
  final String emoji, title, desc;
  const _Feature(this.emoji, this.title, this.desc);
}
