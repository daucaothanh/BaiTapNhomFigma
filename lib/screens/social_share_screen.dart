import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Social Share Screen
// Hiện preview bài đăng theo từng nền tảng
// ============================================================

class SocialShareScreen extends StatefulWidget {
  final String platform; // 'facebook' | 'instagram' | 'zalo' | 'twitter'
  const SocialShareScreen({super.key, required this.platform});
  @override
  State<SocialShareScreen> createState() => _SocialShareScreenState();
}

class _SocialShareScreenState extends State<SocialShareScreen> {
  static const _green = Color(0xFF386641);
  final _captionCtrl = TextEditingController(
    text: 'Hôm nay mình đã đạp xe 5km đến văn phòng! 🚴\n'
        'Tiết kiệm được 1.05 kg CO₂ cho hành tinh 🌿\n'
        '#EcoTrack #SốngXanh #CarbonFootprint',
  );
  bool _shared = false;

  @override
  void dispose() {
    _captionCtrl.dispose();
    super.dispose();
  }

  // ── Platform config ──────────────────────────────────────────
  Color get _primaryColor => switch (widget.platform) {
    'facebook'  => const Color(0xFF1877F2),
    'instagram' => const Color(0xFFE1306C),
    'zalo'      => const Color(0xFF0068FF),
    _           => Colors.black87,
  };

  List<Color> get _gradientColors => switch (widget.platform) {
    'facebook'  => [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
    'instagram' => [const Color(0xFFF58529), const Color(0xFFDD2A7B), const Color(0xFF8134AF)],
    'zalo'      => [const Color(0xFF0068FF), const Color(0xFF00C8FF)],
    _           => [Colors.black87, const Color(0xFF444444)],
  };

  String get _platformName => switch (widget.platform) {
    'facebook'  => 'Facebook',
    'instagram' => 'Instagram',
    'zalo'      => 'Zalo',
    _           => 'Twitter / X',
  };

  IconData get _platformIcon => switch (widget.platform) {
    'facebook'  => Icons.facebook_rounded,
    'instagram' => Icons.camera_alt_rounded,
    'zalo'      => Icons.chat_rounded,
    _           => Icons.tag_rounded,
  };

  String get _postToLabel => switch (widget.platform) {
    'facebook'  => 'Đăng lên Tường của bạn',
    'instagram' => 'Chia sẻ lên Feed & Story',
    'zalo'      => 'Chia sẻ lên Nhật ký Zalo',
    _           => 'Đăng Tweet',
  };

  @override
  Widget build(BuildContext context) {
    if (_shared) return _buildSuccessScreen(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: _primaryColor, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(_platformIcon, color: _primaryColor, size: 22),
          const SizedBox(width: 8),
          Text(_platformName, style: TextStyle(
            fontFamily: 'Inter', fontSize: 18,
            fontWeight: FontWeight.w800, color: _primaryColor,
          )),
        ]),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Platform header banner ──────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(51),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_platformIcon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Chia sẻ lên $_platformName', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 14,
                    fontWeight: FontWeight.w700, color: Colors.white,
                  )),
                  Text(_postToLabel, style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                  )),
                ]),
              ]),
            ),

            const SizedBox(height: 20),
            const Text('Xem trước bài đăng', style: TextStyle(
              fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w700, color: Color(0xFF2D5236),
            )),
            const SizedBox(height: 12),

            // ── Post Preview ────────────────────────────────────
            _buildPostPreview(),

            const SizedBox(height: 20),
            const Text('Chỉnh sửa nội dung', style: TextStyle(
              fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w700, color: Color(0xFF2D5236),
            )),
            const SizedBox(height: 10),

            // ── Caption Editor ──────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: TextField(
                controller: _captionCtrl,
                maxLines: 5,
                maxLength: widget.platform == 'twitter' ? 280 : 2200,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(14),
                  hintText: 'Nhập nội dung...',
                ),
              ),
            ),

            if (widget.platform == 'twitter')
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${_captionCtrl.text.length}/280',
                  style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12,
                    color: _captionCtrl.text.length > 260 ? Colors.red : const Color(0xFF9E9E9E),
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // ── Privacy / Audience ──────────────────────────────
            if (widget.platform == 'facebook') ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(children: [
                  Icon(Icons.public_rounded, color: _primaryColor, size: 20),
                  const SizedBox(width: 10),
                  const Text('Đối tượng: ', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13, color: Color(0xFF666666),
                  )),
                  Text('Công khai', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.w700, color: _primaryColor,
                  )),
                  const Spacer(),
                  Icon(Icons.expand_more_rounded, color: _primaryColor),
                ]),
              ),
              const SizedBox(height: 12),
            ],

            // ── Hashtags ────────────────────────────────────────
            if (widget.platform == 'instagram' || widget.platform == 'twitter') ...[
              Wrap(
                spacing: 8, runSpacing: 8,
                children: ['#EcoTrack', '#SốngXanh', '#CarbonFootprint',
                  '#Cycling', '#GreenLife', '#Vietnam'].map((tag) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _primaryColor.withAlpha(26),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(tag, style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12,
                    fontWeight: FontWeight.w600, color: _primaryColor,
                  )),
                )).toList(),
              ),
              const SizedBox(height: 16),
            ],

            // ── Share Button ────────────────────────────────────
            SizedBox(
              width: double.infinity, height: 52,
              child: ElevatedButton.icon(
                onPressed: () => setState(() => _shared = true),
                icon: Icon(_platformIcon, size: 18),
                label: Text('Chia sẻ lên $_platformName', style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                )),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),

            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Hủy', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 14, color: Color(0xFF9E9E9E),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Post Preview Widget ──────────────────────────────────────
  Widget _buildPostPreview() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 10)],
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User row
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: _gradientColors,
                      begin: Alignment.topLeft, end: Alignment.bottomRight),
                  shape: BoxShape.circle,
                ),
                child: const Center(child: Text('🌿', style: TextStyle(fontSize: 20))),
              ),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Văn An', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                )),
                Text(
                  widget.platform == 'facebook' ? '🌐 Công khai · Vừa xong'
                      : widget.platform == 'instagram' ? '● Nhật ký'
                      : widget.platform == 'zalo' ? '🕐 Vừa xong'
                      : '1 phút trước',
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 10, color: Color(0xFF9E9E9E)),
                ),
              ]),
              const Spacer(),
              Icon(_platformIcon, color: _primaryColor, size: 20),
            ]),
          ),

          // Content card (post embed)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(children: [
                const Text('🚴', style: TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Đi xe đạp – 5.0 km', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.w700, color: Colors.white,
                  )),
                  const Text('Tiết kiệm 1.05 kg CO₂ hôm nay!', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                  )),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text('via EcoTrack 🌱', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 9,
                      fontWeight: FontWeight.w600, color: Colors.white,
                    )),
                  ),
                ])),
              ]),
            ),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
            child: Text(
              _captionCtrl.text,
              style: const TextStyle(
                fontFamily: 'Inter', fontSize: 13,
                color: Color(0xFF3D3D3D), height: 1.5,
              ),
              maxLines: 3, overflow: TextOverflow.ellipsis,
            ),
          ),

          // Reactions bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
            ),
            child: Row(children: [
              Text('👍 ❤️ 🌿', style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 8),
              const Text('0 lượt thích', style: TextStyle(
                fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
              )),
              const Spacer(),
              const Text('0 bình luận', style: TextStyle(
                fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
              )),
            ]),
          ),
        ],
      ),
    );
  }

  // ── Success Screen ───────────────────────────────────────────
  Widget _buildSuccessScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100, height: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: _gradientColors,
                      begin: Alignment.topLeft, end: Alignment.bottomRight),
                  shape: BoxShape.circle,
                ),
                child: const Center(child: Text('✓', style: TextStyle(
                  fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white,
                ))),
              ),
              const SizedBox(height: 24),
              Text('Đã chia sẻ lên $_platformName!', style: TextStyle(
                fontFamily: 'Inter', fontSize: 22,
                fontWeight: FontWeight.w900, color: _primaryColor,
              )),
              const SizedBox(height: 8),
              const Text(
                'Bài đăng của bạn đang truyền cảm hứng\ncho cộng đồng sống xanh 🌿',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'Inter', fontSize: 14, color: Color(0xFF666666)),
              ),
              const SizedBox(height: 32),
              // Stats
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _SuccessStat('🌱', '0', 'Lượt thích'),
                  Container(width: 1, height: 36, color: const Color(0xFFE0E0E0)),
                  _SuccessStat('💬', '0', 'Bình luận'),
                  Container(width: 1, height: 36, color: const Color(0xFFE0E0E0)),
                  _SuccessStat('🔁', '0', 'Chia sẻ'),
                ]),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Xong', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                  )),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed('/community'),
                child: Text('Xem cộng đồng EcoTrack', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13,
                  fontWeight: FontWeight.w600, color: _green,
                )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _SuccessStat(String emoji, String val, String label) => Column(children: [
  Text(emoji, style: const TextStyle(fontSize: 20)),
  Text(val, style: const TextStyle(fontFamily: 'Inter', fontSize: 16,
      fontWeight: FontWeight.w800, color: Color(0xFF2D5236))),
  Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Color(0xFF9E9E9E))),
]);
