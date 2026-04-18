import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Onboarding Slide 2
// "Theo dõi CO₂ hàng ngày dễ dàng"
// Frame: 390 × 844px | node: iPhone 13 & 14 - 2
// ============================================================

class OnboardingSlide2Screen extends StatelessWidget {
  const OnboardingSlide2Screen({super.key});

  // ─── EcoTrack Design Tokens ────────────────────────────────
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
          // ── Wavy Background (shared EcoTrack style) ─────────
          const _WavyBackground(),

          // ── Main Content ────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Upper: illustration + texts + dots
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 24),

                        // ── CO₂ Chart Illustration ────────────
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
                              child: CustomPaint(
                                painter: _BarChartPainter(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),

                        // ── Heading ───────────────────────────
                        const Text(
                          'Theo dõi CO₂\nhàng ngày dễ dàng',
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
                          'Nhập thói quen đi lại, ăn uống, tiêu dùng — app tính toán ngay cho bạn',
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

                        // ── Progress Dots (slide 2 of 3) ──────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            _Dot(isActive: false),
                            SizedBox(width: 6),
                            _Dot(isActive: true),  // dot 2 active
                            SizedBox(width: 6),
                            _Dot(isActive: false),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Bottom White Action Area ──────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                  decoration: const BoxDecoration(
                    color: _white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x18000000),
                        blurRadius: 24,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed('/onboarding3'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryGreen,
                        foregroundColor: _white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: const Text(
                        'Tiếp theo',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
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

// ─────────────────────────────────────────────────────────────
// Progress Dot
// ─────────────────────────────────────────────────────────────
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
        color: isActive
            ? const Color(0xFF386641)
            : const Color(0xFF9BBF9B),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Bar Chart Painter – CO₂ tracking illustration
// 4 bars rising left-to-right + upward arrow (red/coral)
// ─────────────────────────────────────────────────────────────
class _BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Bar colors – progressively darker green
    final List<Color> barColors = [
      const Color(0xFF81C784),
      const Color(0xFF66BB6A),
      const Color(0xFF43A047),
      const Color(0xFF2E7D32),
    ];

    // Bar heights as % of total height
    final List<double> barHeights = [0.35, 0.50, 0.68, 0.85];
    const int barCount = 4;
    const double barSpacing = 0.08;
    final double totalSpacing = barSpacing * (barCount + 1) * w;
    final double barWidth = (w - totalSpacing) / barCount;

    final barPaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < barCount; i++) {
      final double x = barSpacing * w + i * (barWidth + barSpacing * w);
      final double barH = barHeights[i] * h * 0.85;
      final double y = h - barH;

      barPaint.color = barColors[i];

      final RRect bar = RRect.fromRectAndCorners(
        Rect.fromLTWH(x, y, barWidth, barH),
        topLeft: const Radius.circular(4),
        topRight: const Radius.circular(4),
      );
      canvas.drawRRect(bar, barPaint);
    }

    // ── Upward trend arrow (red/coral) ──────────────────
    final arrowPaint = Paint()
      ..color = const Color(0xFFE53935)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Arrow line: bottom-left → top-right
    final arrowStart = Offset(w * 0.05, h * 0.82);
    final arrowEnd   = Offset(w * 0.92, h * 0.12);
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    // Arrowhead
    final arrowFill = Paint()
      ..color = const Color(0xFFE53935)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(arrowEnd.dx, arrowEnd.dy);
    path.lineTo(arrowEnd.dx - 10, arrowEnd.dy + 2);
    path.lineTo(arrowEnd.dx - 2, arrowEnd.dy + 10);
    path.close();
    canvas.drawPath(path, arrowFill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ─────────────────────────────────────────────────────────────
// Wavy Background (EcoTrack shared style)
// ─────────────────────────────────────────────────────────────
class _WavyBackground extends StatelessWidget {
  const _WavyBackground();

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CustomPaint(painter: _WavePainter()),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    void drawWave(Color color, double yEnd, double cp1y, double cp2y) {
      canvas.drawPath(
        Path()
          ..moveTo(0, 0)
          ..lineTo(w, 0)
          ..lineTo(w, yEnd)
          ..cubicTo(w * 0.72, cp1y, w * 0.28, cp2y, 0, yEnd + h * 0.02)
          ..close(),
        Paint()..color = color,
      );
    }

    drawWave(const Color(0xFFDCEDC8), h * 0.52, h * 0.58, h * 0.46);
    drawWave(const Color(0xFFC8E6C9), h * 0.40, h * 0.47, h * 0.34);
    drawWave(const Color(0xFFA5D6A7), h * 0.28, h * 0.35, h * 0.22);
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
