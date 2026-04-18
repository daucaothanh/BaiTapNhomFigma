import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Onboarding Screen (iPhone 13 & 14 - 1)
// Generated from Figma: node-id=1-3273
// ============================================================

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  // ─── Design System Tokens ───────────────────────────────
  static const Color _primaryDark = Color(0xFF1B5E20); // Forest green
  static const Color _primaryBtn = Color(0xFF386641); // Button green
  static const Color _bgMint = Color(0xFFF2F8F2); // Page background
  static const Color _wave1 = Color(0xFFDCEDC8); // Lightest wave
  static const Color _wave2 = Color(0xFFC8E6C9); // Mid wave
  static const Color _wave3 = Color(0xFFA5D6A7); // Deepest wave
  static const Color _iconCircle = Color(0xFFC8E6C9); // Logo bg
  static const Color _white = Color(0xFFFFFFFF);
  static const Color _btnOutline = Color(0xFF386641);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgMint,
      body: Stack(
        children: [
          // ── Wavy Background ─────────────────────────────
          _WavyBackground(),

          // ── Main Content ────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Top wavy section with logo + branding
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        // Logo Icon
                        Container(
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(
                            color: _iconCircle,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.eco_rounded,
                              size: 52,
                              color: _primaryDark,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // App Name
                        const Text(
                          'EcoTrack',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: _primaryDark,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Tagline
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 48),
                          child: Text(
                            'Theo dõi carbon footprint của bạn mỗi ngày',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: _primaryDark,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Bottom Action Card ─────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 36),
                  decoration: const BoxDecoration(
                    color: _white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(28)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 20,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Primary CTA Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('/onboarding2');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primaryBtn,
                            foregroundColor: _white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Bắt Đầu Ngay',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Secondary Button – Already have account
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('/login');
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _btnOutline,
                            side: const BorderSide(
                              color: _btnOutline,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Đã Có Tài Khoản',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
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

// ────────────────────────────────────────────────────────────
// Wavy Background Painter
// ────────────────────────────────────────────────────────────
class _WavyBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CustomPaint(
        painter: _WavePainter(),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double h = size.height;
    final double w = size.width;

    // Wave 1 – lightest, widest
    final paint1 = Paint()..color = const Color(0xFFDCEDC8);
    final path1 = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.48)
      ..cubicTo(w * 0.75, h * 0.54, w * 0.25, h * 0.42, 0, h * 0.50)
      ..close();
    canvas.drawPath(path1, paint1);

    // Wave 2 – medium
    final paint2 = Paint()..color = const Color(0xFFC8E6C9);
    final path2 = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.38)
      ..cubicTo(w * 0.70, h * 0.45, w * 0.30, h * 0.33, 0, h * 0.40)
      ..close();
    canvas.drawPath(path2, paint2);

    // Wave 3 – deepest green
    final paint3 = Paint()..color = const Color(0xFFA5D6A7);
    final path3 = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.28)
      ..cubicTo(w * 0.65, h * 0.36, w * 0.35, h * 0.22, 0, h * 0.30)
      ..close();
    canvas.drawPath(path3, paint3);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
