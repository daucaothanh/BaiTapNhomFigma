import 'package:flutter/material.dart';
import 'dart:async';

// ============================================================
// EcoTrack – Splash Screen (Screen 21)
// ============================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;
  late Animation<double> _slideAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _scaleAnim = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.0, 0.6, curve: Curves.elasticOut)),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.3, 0.8, curve: Curves.easeOut)),
    );
    _slideAnim = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.4, 1.0, curve: Curves.easeOut)),
    );

    _ctrl.forward();

    // Auto navigate after 2.5s
    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/');
      }
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF4CAF50)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // Background circles
            Positioned(top: -80, right: -60,
              child: Container(width: 260, height: 260,
                decoration: BoxDecoration(shape: BoxShape.circle,
                  color: Colors.white.withAlpha(13)))),
            Positioned(bottom: -100, left: -60,
              child: Container(width: 300, height: 300,
                decoration: BoxDecoration(shape: BoxShape.circle,
                  color: Colors.white.withAlpha(13)))),
            Positioned(top: 120, left: -40,
              child: Container(width: 160, height: 160,
                decoration: BoxDecoration(shape: BoxShape.circle,
                  color: Colors.white.withAlpha(8)))),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo
                  ScaleTransition(
                    scale: _scaleAnim,
                    child: Container(
                      width: 110, height: 110,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black.withAlpha(51),
                              blurRadius: 32, offset: const Offset(0, 12)),
                        ],
                      ),
                      child: const Center(
                        child: Text('🌿', style: TextStyle(fontSize: 56)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // App name
                  AnimatedBuilder(
                    animation: _ctrl,
                    builder: (_, __) => Transform.translate(
                      offset: Offset(0, _slideAnim.value),
                      child: Opacity(
                        opacity: _fadeAnim.value.clamp(0.0, 1.0),
                        child: Column(children: [
                          const Text('EcoTrack', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 40,
                            fontWeight: FontWeight.w900, color: Colors.white,
                            letterSpacing: -1,
                          )),
                          const SizedBox(height: 8),
                          Text('Hành trình xanh của bạn', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 16,
                            color: Colors.white.withAlpha(204),
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.3,
                          )),
                        ]),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom tagline + dots
            Positioned(
              bottom: 60,
              left: 0, right: 0,
              child: AnimatedBuilder(
                animation: _fadeAnim,
                builder: (_, __) => Opacity(
                  opacity: _fadeAnim.value.clamp(0.0, 1.0),
                  child: Column(children: [
                    // Loading dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (i) => AnimatedBuilder(
                        animation: _ctrl,
                        builder: (_, __) {
                          final delay = i * 0.15;
                          final val = ((_ctrl.value - delay).clamp(0.0, 1.0) *
                              3.14159 * 2);
                          final opacity = (0.4 + 0.6 * ((val.isNaN ? 0 :
                          (1 + (val * 1.0).clamp(-1.0, 1.0)) / 2)));
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: 8, height: 8,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha((opacity * 255).round().clamp(0, 255)),
                              shape: BoxShape.circle,
                            ),
                          );
                        },
                      )),
                    ),
                    const SizedBox(height: 20),
                    Text('Phát triển bởi Nhóm EcoTrack · 2025',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                          color: Colors.white.withAlpha(128)),
                    ),
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
