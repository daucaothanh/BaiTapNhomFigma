import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Onboarding Slide 4
// "Hành động vì hành tinh"
// Frame: 390 × 844px | iPhone 13 & 14 - 4
// ============================================================

class OnboardingSlide4Screen extends StatelessWidget {
  const OnboardingSlide4Screen({super.key});

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgTop        = Color(0xFFEAF4EA);
  static const Color _iconRing     = Color(0xFFC8E6C9);
  static const Color _white        = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgTop,
      body: Stack(
        children: [
          const _WavyBackground(),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 24),

                        // ── Globe Illustration ────────────────
                        Container(
                          width: 128,
                          height: 128,
                          decoration: const BoxDecoration(
                            color: _iconRing,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SizedBox(
                              width: 76,
                              height: 76,
                              child: CustomPaint(painter: _GlobePainter()),
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),

                        // ── Heading ───────────────────────────
                        const Text(
                          'Hành động vì hành tinh',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: _darkGreen,
                            height: 1.3,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // ── Description ───────────────────────
                        const Text(
                          'Mỗi hành động nhỏ của bạn đóng góp vào mục tiêu SDG 13 — chống biến đổi khí hậu toàn cầu.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: _primaryGreen,
                            height: 1.65,
                          ),
                        ),
                        const SizedBox(height: 36),

                        // ── Progress Dots (4 of 4) ────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            _Dot(isActive: false),
                            SizedBox(width: 6),
                            _Dot(isActive: false),
                            SizedBox(width: 6),
                            _Dot(isActive: false),
                            SizedBox(width: 6),
                            _Dot(isActive: true),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Bottom Action Area ────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                  decoration: const BoxDecoration(
                    color: _white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(color: Color(0x18000000), blurRadius: 24, offset: Offset(0, -4)),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pushNamed('/register'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primaryGreen,
                            foregroundColor: _white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                          ),
                          child: const Text(
                            'Bắt đầu ngay',
                            style: TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // "Already have account" link
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/login'),
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(fontFamily: 'Inter', fontSize: 14),
                            children: [
                              TextSpan(
                                text: 'Đã có tài khoản? ',
                                style: TextStyle(color: Color(0xFF9E9E9E)),
                              ),
                              TextSpan(
                                text: 'Đăng nhập',
                                style: TextStyle(
                                  color: _primaryGreen,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Progress Dot ──────────────────────────────────────────────
class _Dot extends StatelessWidget {
  final bool isActive;
  const _Dot({required this.isActive});
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF386641) : const Color(0xFF9BBF9B),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ── Globe Custom Painter ──────────────────────────────────────
class _GlobePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    // Ocean background
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFF42A5F5));

    // Continents (simplified)
    final landPaint = Paint()..color = const Color(0xFF66BB6A);

    // Left continent
    canvas.drawOval(
      Rect.fromCenter(center: Offset(c.dx - r * 0.3, c.dy - r * 0.1), width: r * 0.6, height: r * 0.8),
      landPaint,
    );
    // Right continent
    canvas.drawOval(
      Rect.fromCenter(center: Offset(c.dx + r * 0.3, c.dy + r * 0.05), width: r * 0.5, height: r * 0.65),
      landPaint,
    );

    // Latitude lines
    final linePaint = Paint()
      ..color = const Color(0x33FFFFFF)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    for (double dy in [-r * 0.35, 0, r * 0.35]) {
      final halfW = (r * r - dy * dy) < 0 ? 0.0 : r * 0.95;
      canvas.drawLine(Offset(c.dx - halfW, c.dy + dy), Offset(c.dx + halfW, c.dy + dy), linePaint);
    }

    // Globe outline
    canvas.drawCircle(c, r, Paint()
      ..color = const Color(0xFF1565C0)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ── Wavy Background ───────────────────────────────────────────
class _WavyBackground extends StatelessWidget {
  const _WavyBackground();
  @override
  Widget build(BuildContext context) =>
      SizedBox.expand(child: CustomPaint(painter: _WavePainter()));
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width; final h = size.height;
    void wave(Color c, double y, double cp1, double cp2) {
      canvas.drawPath(Path()
        ..moveTo(0, 0)..lineTo(w, 0)..lineTo(w, y)
        ..cubicTo(w * .72, cp1, w * .28, cp2, 0, y + h * .02)..close(),
        Paint()..color = c);
    }
    wave(const Color(0xFFDCEDC8), h * .52, h * .58, h * .46);
    wave(const Color(0xFFC8E6C9), h * .40, h * .47, h * .34);
    wave(const Color(0xFFA5D6A7), h * .28, h * .35, h * .22);
  }
  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
