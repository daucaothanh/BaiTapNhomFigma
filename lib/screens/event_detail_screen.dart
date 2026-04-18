import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Event Detail Screen (Screen 28)
// Chi tiết sự kiện cộng đồng
// ============================================================

class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({super.key});
  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);
  bool _registered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: CustomScrollView(slivers: [
        // Hero
        SliverAppBar(
          expandedHeight: 230,
          pinned: true,
          backgroundColor: const Color(0xFF2E7D32),
          leading: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Padding(padding: EdgeInsets.all(8),
              child: CircleAvatar(backgroundColor: Colors.white24,
                child: Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white))),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.share_rounded, color: Colors.white), onPressed: () {}),
            IconButton(icon: const Icon(Icons.bookmark_border_rounded, color: Colors.white), onPressed: () {}),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: Stack(children: [
                Positioned(top: -30, right: -30,
                  child: Container(width: 180, height: 180,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                        color: Colors.white.withAlpha(13)))),
                Positioned(bottom: 20, left: 20, right: 20,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white24,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Text('🌳 Sự kiện cộng đồng', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 11,
                          fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                    const SizedBox(height: 8),
                    const Text('Trồng Cây Xanh Hồ Tây 2025', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 20,
                        fontWeight: FontWeight.w900, color: Colors.white, height: 1.2)),
                    const SizedBox(height: 8),
                    Row(children: [
                      _chip(Icons.people_rounded, '248 đã đăng ký'),
                      const SizedBox(width: 8),
                      _chip(Icons.star_rounded, '4.9 ★'),
                    ]),
                  ]),
                ),
              ]),
            ),
          ),
        ),

        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Info cards row
            Row(children: [
              _infoTile(Icons.calendar_today_rounded, 'Ngày', '20/04/2025\nChủ nhật'),
              const SizedBox(width: 10),
              _infoTile(Icons.access_time_rounded, 'Giờ', '7:00 – 11:30\nSáng'),
              const SizedBox(width: 10),
              _infoTile(Icons.location_on_rounded, 'Địa điểm', 'Hồ Tây\nHà Nội'),
            ]),
            const SizedBox(height: 20),

            // Organizer
            const Text('Ban tổ chức', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                  boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
              child: Row(children: [
                Container(width: 48, height: 48,
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Center(child: Text('🌱', style: TextStyle(fontSize: 24)))),
                const SizedBox(width: 12),
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('EcoTrack Vietnam', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                  Text('Tổ chức phi lợi nhuận · 36 sự kiện', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                ]),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(20)),
                  child: const Text('Theo dõi', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 11, fontWeight: FontWeight.w700, color: _primaryGreen)),
                ),
              ]),
            ),
            const SizedBox(height: 20),

            // Description
            const Text('Mô tả sự kiện', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 8),
            const Text(
              'Tham gia cùng chúng tôi trong ngày hội trồng cây tại khu vực Hồ Tây, Hà Nội. '
              'Đây là hoạt động thường niên nhằm tăng cường mảng xanh đô thị và nâng cao '
              'nhận thức về bảo vệ môi trường.\n\n'
              'Mỗi người tham gia sẽ trực tiếp trồng ít nhất 1 cây xanh và nhận '
              '+80 EcoPoints cùng huy hiệu đặc biệt "Người trồng rừng 2025".',
              style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                  color: Color(0xFF555555), height: 1.7)),
            const SizedBox(height: 20),

            // What to bring
            const Text('Cần chuẩn bị', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            ...[
              '👟 Giày/dép có thể bẩn được', '🧤 Găng tay (được BTC cung cấp)',
              '💧 Nước uống cá nhân', '🎽 Quần áo thoải mái',
              '🌂 Kem chống nắng', '📱 Điện thoại để check-in EcoTrack',
            ].map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(children: [
                const SizedBox(width: 4),
                Text(item, style: const TextStyle(fontFamily: 'Inter',
                    fontSize: 13, color: Color(0xFF555555))),
              ]),
            )),
            const SizedBox(height: 20),

            // Rewards
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('🎁 Phần thưởng tham gia', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
                SizedBox(height: 8),
                Text('• +80 EcoPoints\n• Huy hiệu "Người trồng rừng 2025"\n'
                    '• Chứng nhận tham gia sự kiện\n• Bữa sáng nhẹ miễn phí',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                        color: Colors.white, height: 1.6)),
              ]),
            ),
            const SizedBox(height: 20),

            // Attendees preview
            const Text('Người đã đăng ký', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Row(children: [
              ...['🌱', '🥗', '🚴', '♻️', '🌳'].map((e) => Container(
                margin: const EdgeInsets.only(right: -8),
                width: 36, height: 36,
                decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                    shape: BoxShape.circle, border: Border.all(color: _white, width: 2)),
                child: Center(child: Text(e, style: const TextStyle(fontSize: 18))),
              )),
              const SizedBox(width: 20),
              const Text('+243 người khác', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 12, color: Color(0xFF9E9E9E))),
            ]),
            const SizedBox(height: 32),
          ]),
        )),
      ]),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        decoration: const BoxDecoration(color: _white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [BoxShadow(color: Color(0x12000000), blurRadius: 12, offset: Offset(0,-4))]),
        child: SizedBox(width: double.infinity, height: 56,
          child: ElevatedButton(
            onPressed: () => setState(() => _registered = !_registered),
            style: ElevatedButton.styleFrom(
              backgroundColor: _registered ? const Color(0xFFE8F5E9) : _primaryGreen,
              foregroundColor: _registered ? _primaryGreen : _white,
              elevation: 0,
              side: _registered ? const BorderSide(color: _primaryGreen, width: 1.5) : null,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            ),
            child: Text(
              _registered ? '✓ Đã đăng ký tham gia' : 'Đăng ký tham gia · Miễn phí',
              style: const TextStyle(fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(IconData icon, String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: Colors.white, size: 12),
      const SizedBox(width: 4),
      Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 11,
          fontWeight: FontWeight.w600, color: Colors.white)),
    ]),
  );

  Widget _infoTile(IconData icon, String title, String val) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
      child: Column(children: [
        Icon(icon, color: _primaryGreen, size: 20),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
            fontWeight: FontWeight.w700, color: Color(0xFF9E9E9E))),
        const SizedBox(height: 2),
        Text(val, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Inter',
            fontSize: 11, fontWeight: FontWeight.w700, color: _darkGreen, height: 1.3)),
      ]),
    ),
  );
}
