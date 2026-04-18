import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Onboarding Slide 3
// "Thử thách & phần thưởng"
// Frame: 390 × 844px | node: iPhone 13 & 14 - 3
// ============================================================

class OnboardingSlide3Screen extends StatelessWidget {
  const OnboardingSlide3Screen({super.key});

  // ─── EcoTrack Design Tokens ────────────────────────────────
  static const Color _primaryGreen  = Color(0xFF386641);
  static const Color _darkGreen     = Color(0xFF2D5236);
  static const Color _bgTop         = Color(0xFFEAF4EA); // wavy green bg
  static const Color _wave1         = Color(0xFFCDE8CD);
  static const Color _wave2         = Color(0xFFB5D9B5);
  static const Color _iconRing      = Color(0xFFC8E6C9);
  static const Color _white         = Color(0xFFFFFFFF);
  static const Color _dotInactive   = Color(0xFF9BBF9B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgTop,
      body: Stack(
        children: [
          // ── Layered Wave Background ──────────────────────
          const _WavyBackground(),

          // ── Content ─────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Upper section: illustration + text + dots
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 24),

                        // ── Dartboard Illustration ──────────
                        Container(
                          width: 128,
                          height: 128,
                          decoration: const BoxDecoration(
                            color: _iconRing,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: _DartboardWidget(size: 80),
                          ),
                        ),
                        const SizedBox(height: 36),

                        // ── Heading ─────────────────────────
                        const Text(
                          'Thử thách & phần thưởng',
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

                        // ── Description ─────────────────────
                        const Text(
                          'Tham gia thử thách xanh, nhận huy hiệu, leo bảng xếp hạng cộng đồng.',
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

                        // ── Progress Dots (slide 3 of 3) ────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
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

                // ── Bottom White Action Area ─────────────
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
                          Navigator.of(context).pushNamed('/onboarding4'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryGreen,
                        foregroundColor: _white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28), // pill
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
// Dartboard Custom Widget (matches Figma: red/white rings + arrow)
// ─────────────────────────────────────────────────────────────
class _DartboardWidget extends StatelessWidget {
  final double size;
  const _DartboardWidget({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _DartboardPainter()),
    );
  }
}

class _DartboardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    // Outer ring – light red
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFFE57373));
    // Mid ring – white
    canvas.drawCircle(c, r * 0.72, Paint()..color = const Color(0xFFFFFFFF));
    // Inner ring – medium red
    canvas.drawCircle(c, r * 0.50, Paint()..color = const Color(0xFFD32F2F));
    // Bullseye – dark red
    canvas.drawCircle(c, r * 0.28, Paint()..color = const Color(0xFFB71C1C));
    // Center dot – white
    canvas.drawCircle(c, r * 0.10, Paint()..color = const Color(0xFFFFFFFF));

    // Dart arrow: diagonal from upper-right toward bullseye
    final arrowPaint = Paint()
      ..color = const Color(0xFF212121)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final arrowStart = Offset(size.width * 0.82, size.height * 0.10);
    final arrowTip   = Offset(size.width * 0.50, size.height * 0.50);
    canvas.drawLine(arrowStart, arrowTip, arrowPaint);

    // Arrow tip dot
    canvas.drawCircle(arrowTip, 3.5, Paint()..color = const Color(0xFF212121));

    // Tail feathers (two short lines at arrowStart)
    final featherPaint = Paint()
      ..color = const Color(0xFF616161)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      arrowStart,
      Offset(arrowStart.dx + 8, arrowStart.dy - 5),
      featherPaint,
    );
    canvas.drawLine(
      arrowStart,
      Offset(arrowStart.dx - 5, arrowStart.dy - 8),
      featherPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ─────────────────────────────────────────────────────────────
// Wavy Background (3 layered waves – EcoTrack style)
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
