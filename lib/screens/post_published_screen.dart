import 'package:flutter/material.dart';
import 'social_share_screen.dart';

// ============================================================
// EcoTrack – Post Published Screen (Screen 71)
// Màn thông báo đăng bài thành công
// ============================================================

class PostPublishedScreen extends StatefulWidget {
  const PostPublishedScreen({super.key});
  @override
  State<PostPublishedScreen> createState() => _PostPublishedScreenState();
}

class _PostPublishedScreenState extends State<PostPublishedScreen>
    with TickerProviderStateMixin {
  static const _green      = Color(0xFF386641);
  static const _darkGreen  = Color(0xFF2D5236);
  static const _bgLight    = Color(0xFFF2F8F2);

  late final AnimationController _scaleCtrl;
  late final AnimationController _fadeCtrl;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeCtrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _scale = CurvedAnimation(parent: _scaleCtrl, curve: Curves.elasticOut);
    _fade  = CurvedAnimation(parent: _fadeCtrl,  curve: Curves.easeIn);
    _scaleCtrl.forward();
    Future.delayed(const Duration(milliseconds: 200), () => _fadeCtrl.forward());
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 60),

              // ── Success animation icon ───────────────────────
              ScaleTransition(
                scale: _scale,
                child: Container(
                  width: 120, height: 120,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(
                      color: _green.withAlpha(77),
                      blurRadius: 24, offset: const Offset(0, 8),
                    )],
                  ),
                  child: const Center(
                    child: Text('🌿', style: TextStyle(fontSize: 52)),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              FadeTransition(
                opacity: _fade,
                child: Column(
                  children: [
                    const Text(
                      'Bài đăng đã được đăng lên!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter', fontSize: 24,
                        fontWeight: FontWeight.w900, color: _darkGreen,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Cảm ơn bạn đã chia sẻ hành động xanh!\nCộng đồng EcoTrack đang chờ đọc bài của bạn 🌱',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        color: Color(0xFF666666), height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // ── Post preview card ────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 12)],
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Container(
                            width: 44, height: 44,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE8F5E9), shape: BoxShape.circle,
                            ),
                            child: const Center(child: Text('👤', style: TextStyle(fontSize: 22))),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Nguyễn Văn An', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 13,
                              fontWeight: FontWeight.w700, color: _darkGreen,
                            )),
                            Text('Vừa xong · 🌐 Công khai', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                            )),
                          ])),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('Mới', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 10,
                              fontWeight: FontWeight.w700, color: _green,
                            )),
                          ),
                        ]),
                        const SizedBox(height: 12),
                        const Text(
                          'Hôm nay mình đạp xe đến công ty, tiết kiệm được 1.05 kg CO₂ cho hành tinh! 🚴🌿 #EcoTrack #SốngXanh',
                          style: TextStyle(
                            fontFamily: 'Inter', fontSize: 13,
                            color: Color(0xFF3D3D3D), height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(children: [
                          _statBadge('👍', '0'),
                          const SizedBox(width: 12),
                          _statBadge('💬', '0'),
                          const SizedBox(width: 12),
                          _statBadge('🔁', '0'),
                        ]),
                      ]),
                    ),

                    const SizedBox(height: 28),

                    // ── Share banner ─────────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                          begin: Alignment.topLeft, end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('Chia sẻ lên mạng xã hội', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 13,
                          fontWeight: FontWeight.w700, color: Colors.white,
                        )),
                        const SizedBox(height: 4),
                        const Text('Lan toả cảm hứng xanh đến bạn bè!', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                        )),
                        const SizedBox(height: 12),
                        Row(children: [
                          _platformBtn(context, 'Facebook', Icons.facebook_rounded,
                              const Color(0xFF1877F2), 'facebook'),
                          const SizedBox(width: 8),
                          _platformBtn(context, 'Instagram', Icons.camera_alt_rounded,
                              const Color(0xFFE1306C), 'instagram'),
                          const SizedBox(width: 8),
                          _platformBtn(context, 'Zalo', Icons.chat_rounded,
                              const Color(0xFF0068FF), 'zalo'),
                          const SizedBox(width: 8),
                          _platformBtn(context, 'Twitter', Icons.tag_rounded,
                              Colors.black87, 'twitter'),
                        ]),
                      ]),
                    ),

                    const SizedBox(height: 24),

                    // ── CTA buttons ──────────────────────────────
                    SizedBox(
                      width: double.infinity, height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                          '/home', (r) => false,
                        ),
                        icon: const Icon(Icons.home_rounded, size: 18),
                        label: const Text('Về trang chủ', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                        )),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity, height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                          '/home', (r) => false,
                          arguments: 2, // community tab index
                        ),
                        icon: const Icon(Icons.people_alt_outlined, size: 18),
                        label: const Text('Xem cộng đồng', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                        )),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _green,
                          side: const BorderSide(color: _green, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statBadge(String emoji, String val) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: const Color(0xFFF5F5F5),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Text(emoji, style: const TextStyle(fontSize: 12)),
      const SizedBox(width: 4),
      Text(val, style: const TextStyle(
        fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF666666),
      )),
    ]),
  );

  Widget _platformBtn(BuildContext context, String name, IconData icon, Color color, String platform) =>
    Expanded(
      child: GestureDetector(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => SocialShareScreen(platform: platform)),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(38),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withAlpha(77)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(height: 3),
            Text(name, style: const TextStyle(
              fontFamily: 'Inter', fontSize: 9,
              fontWeight: FontWeight.w600, color: Colors.white,
            )),
          ]),
        ),
      ),
    );
}
