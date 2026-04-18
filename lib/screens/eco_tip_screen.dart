import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Eco Tip of the Day Widget/Screen (Screen 50)
// Popup card + dedicated screen
// ============================================================

class EcoTipOfDayScreen extends StatefulWidget {
  const EcoTipOfDayScreen({super.key});
  @override
  State<EcoTipOfDayScreen> createState() => _EcoTipOfDayScreenState();
}

class _EcoTipOfDayScreenState extends State<EcoTipOfDayScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  int _tipIdx = 0;
  bool _saved = false;
  late AnimationController _ctrl;
  late Animation<Offset> _slide;

  static const List<_Tip> _tips = [
    _Tip('🌿', 'Uống trà thay cà phê',
        'Sản xuất 1kg cà phê thải ra ~17kg CO₂, trong khi 1kg trà chỉ ~2.5kg CO₂. '
        'Chuyển sang uống trà 3 ngày/tuần giúp bạn giảm ~12kg CO₂ mỗi năm!',
        Color(0xFF4CAF50), '🍵 Ăn uống', '-0.8 kg CO₂/tuần'),
    _Tip('♻️', 'Phân loại rác đúng cách',
        'Rác hữu cơ → thùng màu nâu\nRác tái chế → thùng màu vàng\nRác thải thông thường → thùng màu xám. '
        'Chỉ 1 chai nhựa được tái chế tiết kiệm đủ năng lượng chạy bóng đèn 3 giờ!',
        Color(0xFF7E57C2), '♻️ Tái chế', '-0.3 kg CO₂/lần'),
    _Tip('💡', 'Tắt đèn khi ra khỏi phòng',
        'Một bóng đèn 60W bật trong 8 tiếng = 0.48 kWh điện. '
        'Tắt tất cả thiết bị điện khi không dùng có thể giảm 10-15% hoá đơn tiền điện mỗi tháng.',
        Color(0xFFFDD835), '⚡ Năng lượng', '-0.05 kg CO₂/ngày'),
    _Tip('🚰', 'Khóa vòi trong khi đánh răng',
        'Vòi nước chảy trong 2 phút = ~12 lít nước lãng phí. '
        'Nếu mỗi người trong gia đình áp dụng, bạn tiết kiệm được ~4,380 lít nước mỗi năm!',
        Color(0xFF29B6F6), '💧 Tiết kiệm nước', '-0.1 kg CO₂/ngày'),
    _Tip('🛒', 'Mang túi vải khi mua sắm',
        'Mỗi túi nilon mất 1,000 năm để phân hủy và thải ra CO₂ khi sản xuất. '
        'Một túi vải có thể tái sử dụng 500+ lần, thay thế 500 túi nilon!',
        Color(0xFFFF7043), '🌱 Lối sống', '-0.02 kg CO₂/lần'),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _slide = Tween<Offset>(begin: Offset.zero, end: const Offset(1, 0))
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _next() async {
    if (_tipIdx < _tips.length - 1) {
      await _ctrl.forward();
      setState(() { _tipIdx++; _saved = false; });
      _ctrl.reset();
    }
  }

  void _prev() async {
    if (_tipIdx > 0) {
      setState(() { _tipIdx--; _saved = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tip = _tips[_tipIdx];
    return Scaffold(
      backgroundColor: _bgLight,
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
            const Text('💡 Mẹo xanh hôm nay', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            IconButton(
              icon: Icon(_saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: _saved ? _primaryGreen : const Color(0xFF9E9E9E), size: 22),
              onPressed: () => setState(() => _saved = !_saved)),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(children: [
            // Tip card (slide transition)
            SlideTransition(
              position: _slide,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [tip.color, tip.color.withAlpha(200)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: tip.color.withAlpha(80),
                      blurRadius: 20, offset: const Offset(0, 8))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                    child: Row(children: [
                      Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: Colors.white24,
                            borderRadius: BorderRadius.circular(20)),
                        child: Text(tip.category, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white))),
                      const Spacer(),
                      Text('${_tipIdx + 1}/${_tips.length}', style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 12, color: Colors.white70)),
                    ]),
                  ),
                  Center(child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(tip.emoji, style: const TextStyle(fontSize: 80)))),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tip.title, style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 22, fontWeight: FontWeight.w900,
                          color: Colors.white, height: 1.2)),
                      const SizedBox(height: 14),
                      Text(tip.content, style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 14, color: Colors.white, height: 1.7)),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(color: Colors.white24,
                            borderRadius: BorderRadius.circular(12)),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.eco_rounded, color: Colors.white, size: 16),
                          const SizedBox(width: 6),
                          Text('Tiết kiệm: ${tip.saving}', style: const TextStyle(
                              fontFamily: 'Inter', fontSize: 12,
                              fontWeight: FontWeight.w700, color: Colors.white)),
                        ]),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
            const SizedBox(height: 20),

            // Navigation dots
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_tips.length, (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _tipIdx == i ? 20 : 8, height: 8,
                decoration: BoxDecoration(
                  color: _tipIdx == i ? _primaryGreen : const Color(0xFFB2DFDB),
                  borderRadius: BorderRadius.circular(4)),
              ))),
            const SizedBox(height: 20),

            // Nav buttons
            Row(children: [
              Expanded(child: OutlinedButton.icon(
                onPressed: _tipIdx > 0 ? _prev : null,
                icon: const Icon(Icons.arrow_back_rounded, size: 16),
                label: const Text('Trước', style: TextStyle(fontFamily: 'Inter',
                    fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(foregroundColor: _primaryGreen,
                    side: const BorderSide(color: _primaryGreen),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton.icon(
                onPressed: _tipIdx < _tips.length - 1 ? _next : null,
                icon: const Text('Tiếp', style: TextStyle(fontFamily: 'Inter',
                    fontWeight: FontWeight.w700, color: Colors.white)),
                label: const Icon(Icons.arrow_forward_rounded, size: 16, color: Colors.white),
                style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                    foregroundColor: Colors.white, elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
              )),
            ]),
            const SizedBox(height: 16),

            SizedBox(width: double.infinity, height: 48,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_circle_outline_rounded, size: 18, color: Colors.white),
                label: const Text('Ghi nhật ký hành động này',
                    style: TextStyle(fontFamily: 'Inter',
                        fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D5236), elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              )),
          ]),
        )),
      ])),
    );
  }
}

class _Tip {
  final String emoji, title, content, saving, category;
  final Color color;
  const _Tip(this.emoji, this.title, this.content, this.color, this.category, this.saving);
}
