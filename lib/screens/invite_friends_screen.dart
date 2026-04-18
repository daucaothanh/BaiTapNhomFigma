import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================
// EcoTrack – Invite Friends Screen (Screen 44)
// ============================================================

class InviteFriendsScreen extends StatelessWidget {
  const InviteFriendsScreen({super.key});

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const String _refCode     = 'ECOAN2025';

  static const List<_Friend> _suggested = [
    _Friend('Trần Minh', '+84 901 234 567', false),
    _Friend('Lê Thị Lan', '+84 912 345 678', true),
    _Friend('Phan Quang', '+84 923 456 789', false),
    _Friend('Đinh Hương', '+84 934 567 890', false),
    _Friend('Vũ Khánh', '+84 945 678 901', true),
  ];

  @override
  Widget build(BuildContext context) {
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
            const Text('Mời bạn bè', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            const SizedBox(width: 64),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Rewards banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Mời bạn bè\nNhận điểm thưởng! 🎁', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w900,
                      color: Colors.white, height: 1.3)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white24,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Text('+100 điểm / bạn tham gia', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 12,
                        fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ])),
                const Text('🤝', style: TextStyle(fontSize: 60)),
              ]),
            ),
            const SizedBox(height: 20),

            // Referral code
            const Text('Mã giới thiệu của bạn', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(color: _white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF4CAF50), width: 1.5)),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Mã mời', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 11, color: Color(0xFF9E9E9E))),
                  const SizedBox(height: 2),
                  Text(_refCode, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 22, fontWeight: FontWeight.w900,
                      color: _primaryGreen, letterSpacing: 2)),
                ])),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(const ClipboardData(text: _refCode));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đã sao chép mã mời!'),
                          backgroundColor: _primaryGreen, duration: Duration(seconds: 2)));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(10)),
                    child: const Row(children: [
                      Icon(Icons.copy_rounded, color: _primaryGreen, size: 16),
                      SizedBox(width: 4),
                      Text('Sao chép', style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                          fontWeight: FontWeight.w700, color: _primaryGreen)),
                    ]),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 16),

            // Share buttons
            Row(children: [
              _shareBtn('💬', 'Zalo', const Color(0xFF0068FF)),
              const SizedBox(width: 10),
              _shareBtn('📱', 'Facebook', const Color(0xFF1877F2)),
              const SizedBox(width: 10),
              _shareBtn('📷', 'Instagram', const Color(0xFFE1306C)),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Column(children: [
                    Text('⋯', style: TextStyle(fontSize: 20)),
                    Text('Khác', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 10, color: Color(0xFF9E9E9E))),
                  ]),
                ),
              )),
            ]),
            const SizedBox(height: 24),

            // Progress
            const Text('Tiến độ mời bạn', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                  boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Text('2/5 bạn đã tham gia', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const Spacer(),
                  const Text('+200 điểm', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w800, color: _primaryGreen)),
                ]),
                const SizedBox(height: 8),
                ClipRRect(borderRadius: BorderRadius.circular(4),
                  child: const LinearProgressIndicator(value: 0.4, minHeight: 8,
                      backgroundColor: Color(0xFFF0F0F0),
                      valueColor: AlwaysStoppedAnimation<Color>(_primaryGreen))),
                const SizedBox(height: 6),
                const Text('Mời thêm 3 bạn để nhận thưởng đặc biệt 🎉',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
              ]),
            ),
            const SizedBox(height: 20),

            // Contact list
            const Text('Gợi ý từ danh bạ', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            ..._suggested.map((f) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 4)]),
              child: Row(children: [
                Container(width: 40, height: 40,
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle),
                  child: Center(child: Text(f.name[0], style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w700,
                      color: _primaryGreen)))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(f.name, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                  Text(f.phone, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 11, color: Color(0xFF9E9E9E))),
                ])),
                f.invited
                    ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Text('✓ Đã mời', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 11, fontWeight: FontWeight.w700, color: _primaryGreen)))
                    : ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                      foregroundColor: Colors.white, elevation: 0, minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  child: const Text('Mời', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 12, fontWeight: FontWeight.w700))),
              ]),
            )),
          ]),
        )),
      ])),
    );
  }

  Widget _shareBtn(String emoji, String label, Color color) =>
      Expanded(child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: color.withAlpha(20),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withAlpha(50))),
          child: Column(children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontFamily: 'Inter',
                fontSize: 10, fontWeight: FontWeight.w600, color: color)),
          ]),
        ),
      ));
}

class _Friend { final String name, phone; final bool invited;
  const _Friend(this.name, this.phone, this.invited); }
