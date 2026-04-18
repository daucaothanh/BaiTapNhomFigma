import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – QR Check-in Screen (Screen 45)
// ============================================================

class QrCheckinScreen extends StatefulWidget {
  const QrCheckinScreen({super.key});
  @override
  State<QrCheckinScreen> createState() => _QrCheckinScreenState();
}

class _QrCheckinScreenState extends State<QrCheckinScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  late AnimationController _scanCtrl;
  late Animation<double> _scanAnim;
  bool _scanned = false;

  @override
  void initState() {
    super.initState();
    _scanCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
    _scanAnim = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _scanCtrl, curve: Curves.easeInOut));
  }
  @override
  void dispose() { _scanCtrl.dispose(); super.dispose(); }

  void _simulateScan() {
    setState(() => _scanned = true);
    _scanCtrl.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child: Stack(children: [
        // Simulated camera background
        Container(color: const Color(0xFF1A1A2E),
          child: CustomPaint(painter: _CameraSimPainter(), child: const SizedBox.expand())),

        Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(width: 40, height: 40,
                  decoration: BoxDecoration(color: Colors.white24,
                      borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white))),
              const Spacer(),
              const Text('Quét QR Check-in', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              const Spacer(),
              Container(width: 40, height: 40,
                decoration: BoxDecoration(color: Colors.white24,
                    borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.flash_on_rounded, size: 20, color: Colors.white)),
            ]),
          ),

          const Spacer(),

          if (!_scanned) ...[
            // Scan frame
            SizedBox(width: 260, height: 260,
              child: Stack(children: [
                // Frame corners
                _corner(0, 0, true, true),
                _corner(0, null, true, false),
                _corner(null, 0, false, true),
                _corner(null, null, false, false),

                // Animated scan line
                AnimatedBuilder(
                  animation: _scanAnim,
                  builder: (_, __) => Positioned(
                    top: 20 + _scanAnim.value * 200,
                    left: 20, right: 20,
                    child: Container(height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, _primaryGreen, Colors.transparent]),
                        boxShadow: [BoxShadow(color: _primaryGreen.withAlpha(100),
                            blurRadius: 6, spreadRadius: 1)],
                      )),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 30),
            const Text('Hướng camera vào mã QR sự kiện', style: TextStyle(
                fontFamily: 'Inter', fontSize: 14, color: Colors.white70)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _simulateScan,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(color: _primaryGreen,
                    borderRadius: BorderRadius.circular(20)),
                child: const Text('Giả lập quét QR (Demo)', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12,
                    fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ),
          ] else ...[
            // Success state
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(color: _white,
                  borderRadius: BorderRadius.circular(24)),
              child: Column(children: [
                Container(width: 80, height: 80,
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      shape: BoxShape.circle),
                  child: const Center(child: Text('✅', style: TextStyle(fontSize: 44)))),
                const SizedBox(height: 16),
                const Text('Check-in thành công!', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 20, fontWeight: FontWeight.w900, color: _darkGreen)),
                const SizedBox(height: 8),
                const Text('Trồng Cây Xanh Hồ Tây 2025', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14, color: Color(0xFF555555))),
                const SizedBox(height: 16),
                Container(padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    _RewardChip('💎', '+80 điểm'),
                    _RewardChip('🌳', '1 cây trồng'),
                    _RewardChip('🏅', 'Huy hiệu'),
                  ])),
                const SizedBox(height: 20),
                SizedBox(width: double.infinity, height: 46,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                        foregroundColor: Colors.white, elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text('Tiếp tục', style: TextStyle(fontFamily: 'Inter',
                        fontWeight: FontWeight.w700)),
                  )),
              ]),
            ),
          ],

          const Spacer(),
          // Enter code manually
          if (!_scanned) Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: TextButton(
              onPressed: () {},
              child: const Text('Nhập mã thủ công', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13,
                  color: Colors.white70, fontWeight: FontWeight.w500)),
            ),
          ),
        ]),
      ])),
    );
  }

  Widget _corner(double? top, double? bottom, bool left, bool isTop) {
    return Positioned(
      top: top, bottom: bottom, left: left ? 0 : null, right: left ? null : 0,
      child: Container(width: 30, height: 30,
        decoration: BoxDecoration(
          border: Border(
            top: isTop ? const BorderSide(color: _primaryGreen, width: 3) : BorderSide.none,
            bottom: !isTop ? const BorderSide(color: _primaryGreen, width: 3) : BorderSide.none,
            left: left ? const BorderSide(color: _primaryGreen, width: 3) : BorderSide.none,
            right: !left ? const BorderSide(color: _primaryGreen, width: 3) : BorderSide.none,
          ),
        )),
    );
  }
}

class _RewardChip extends StatelessWidget {
  final String emoji, label;
  const _RewardChip(this.emoji, this.label);
  @override Widget build(BuildContext context) => Column(children: [
    Text(emoji, style: const TextStyle(fontSize: 22)),
    const SizedBox(height: 2),
    Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 11,
        fontWeight: FontWeight.w700, color: Color(0xFF386641))),
  ]);
}

class _CameraSimPainter extends CustomPainter {
  @override void paint(Canvas c, Size s) {
    final p = Paint()..color = const Color(0xFF1A2A1A);
    c.drawRect(Rect.fromLTWH(0, 0, s.width, s.height), p);
    // Grid lines
    final g = Paint()..color = const Color(0xFF2A3A2A)..strokeWidth = 1;
    for (double x = 0; x < s.width; x += 40) c.drawLine(Offset(x,0), Offset(x,s.height), g);
    for (double y = 0; y < s.height; y += 40) c.drawLine(Offset(0,y), Offset(s.width,y), g);
  }
  @override bool shouldRepaint(_) => false;
}
