import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Log Detail Screen (Screen 43)
// ============================================================

class LogDetailScreen extends StatefulWidget {
  const LogDetailScreen({super.key});
  @override
  State<LogDetailScreen> createState() => _LogDetailScreenState();
}

class _LogDetailScreenState extends State<LogDetailScreen> {

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  void _showShareSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Chia sẻ nhật ký', style: TextStyle(
              fontFamily: 'Inter', fontSize: 16,
              fontWeight: FontWeight.w800, color: _darkGreen,
            )),
            const SizedBox(height: 6),
            const Text('Đi xe đạp · -1.05 kg CO₂ · 5.0 km', style: TextStyle(
              fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E),
            )),
            const SizedBox(height: 20),
            // Preview card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(children: [
                const Text('🚴', style: TextStyle(fontSize: 36)),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Đi xe đạp – 5.0 km', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14,
                    fontWeight: FontWeight.w700, color: Colors.white,
                  )),
                  const Text('Tiết kiệm 1.05 kg CO₂ hôm nay! 🌿', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                  )),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('via EcoTrack 🌱', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 10,
                      fontWeight: FontWeight.w600, color: Colors.white,
                    )),
                  ),
                ]),
              ]),
            ),
            const SizedBox(height: 20),
            // Share options grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _shareOption('👥', 'Cộng đồng', const Color(0xFFE8F5E9), _primaryGreen, () {
                  final nav = Navigator.of(context);
                  nav.pop(); // đóng sheet
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    nav.pushNamed('/add-post');
                  });
                }),
                _shareOption('📋', 'Sao chép', const Color(0xFFE3F2FD), const Color(0xFF1976D2), () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Đã sao chép liên kết! 📋'),
                      backgroundColor: Color(0xFF386641),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }),
                _shareOption('📊', 'Báo cáo', const Color(0xFFFFF3E0), const Color(0xFFF57C00), () {
                  final nav = Navigator.of(context);
                  nav.pop();
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    nav.pushNamed('/weekly-report');
                  });
                }),
                _shareOption('💾', 'Lưu ảnh', const Color(0xFFF3E5F5), const Color(0xFF9C27B0), () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Đã lưu vào thư viện ảnh! 🖼️'),
                      backgroundColor: Color(0xFF386641),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: Color(0xFFF0F0F0)),
            const SizedBox(height: 12),
            // Social share row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _socialBtn('Facebook',  const Color(0xFF1877F2), 'facebook', context),
                _socialBtn('Instagram', const Color(0xFFE1306C), 'instagram', context),
                _socialBtn('Zalo',      const Color(0xFF0068FF), 'zalo',      context),
                _socialBtn('Twitter/X', Colors.black87,           'twitter',   context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _shareOption(String emoji, String label, Color bg, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(children: [
        Container(
          width: 56, height: 56,
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
          child: Center(child: Text(emoji, style: const TextStyle(fontSize: 26))),
        ),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 11,
            fontWeight: FontWeight.w600, color: color)),
      ]),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: 64, height: 64,
              decoration: const BoxDecoration(
                color: Color(0xFFFFEBEE),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text('🗑️', style: TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Xóa nhật ký này?', style: TextStyle(
              fontFamily: 'Inter', fontSize: 18,
              fontWeight: FontWeight.w800, color: Color(0xFF2D5236),
            )),
            const SizedBox(height: 8),
            const Text(
              'Hành động này không thể hoàn tác.\nNhật ký sẽ bị xóa vĩnh viễn.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter', fontSize: 13, color: Color(0xFF9E9E9E), height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            // Info card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(children: [
                Text('⚠️', style: TextStyle(fontSize: 18)),
                SizedBox(width: 10),
                Expanded(child: Text(
                  'Đi xe đạp · 5.0 km · -1.05 kg CO₂ · 18/04/2025',
                  style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12,
                    color: Color(0xFF795548), fontWeight: FontWeight.w600,
                  ),
                )),
              ]),
            ),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF666666),
                  side: const BorderSide(color: Color(0xFFE0E0E0)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Hủy', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w600,
                )),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // close sheet
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('✅ Đã xóa nhật ký thành công'),
                      backgroundColor: Color(0xFF386641),
                      duration: Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  Navigator.of(context).pop(); // back to log list
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Xóa', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                )),
              )),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _socialBtn(String name, Color color, String platform, BuildContext sheetCtx) {
    return GestureDetector(
      onTap: () {
        final nav = Navigator.of(sheetCtx);
        nav.pop(); // đóng bottom sheet
        WidgetsBinding.instance.addPostFrameCallback((_) {
          nav.pushNamed('/social-share', arguments: platform);
        });
      },
      child: Column(children: [
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Center(child: Text(name[0], style: const TextStyle(
            fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white,
          ))),
        ),
        const SizedBox(height: 4),
        Text(name.split('/').first, style: const TextStyle(
          fontFamily: 'Inter', fontSize: 10, color: Color(0xFF9E9E9E),
        )),
      ]),
    );
  }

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
            const Text('Chi tiết nhật ký', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            IconButton(icon: const Icon(Icons.edit_outlined, color: _primaryGreen, size: 20),
              onPressed: () {}),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Hero card
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20)),
              child: Column(children: [
                const Text('🚴', style: TextStyle(fontSize: 64)),
                const SizedBox(height: 12),
                const Text('Đi xe đạp', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 6),
                const Text('Thứ Sáu, 18/04/2025 · 08:30', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13, color: Colors.white70)),
                const SizedBox(height: 20),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _heroStat('-1.05 kg', 'CO₂ tiết kiệm'),
                  Container(width: 1, height: 36, color: Colors.white24),
                  _heroStat('5.0 km', 'Quãng đường'),
                  Container(width: 1, height: 36, color: Colors.white24),
                  _heroStat('+45', 'EcoPoints'),
                ]),
              ]),
            ),
            const SizedBox(height: 20),

            // Details
            const Text('Thông tin chi tiết', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                  boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
              child: Column(children: [
                _detailRow('📁 Danh mục', 'Di chuyển'),
                _divider(),
                _detailRow('⏱ Thời gian', '25 phút'),
                _divider(),
                _detailRow('📍 Tuyến đường', 'Nhà → Văn phòng'),
                _divider(),
                _detailRow('🌡 Phương pháp tính', 'km × 0.21 kg CO₂/km'),
                _divider(),
                _detailRow('🔄 So với ô tô', 'Tiết kiệm 1.05 kg CO₂'),
              ]),
            ),
            const SizedBox(height: 20),

            // Impact
            const Text('Tác động', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF4CAF50), width: 1)),
              child: Column(children: [
                _impactRow('🌳', '1.05 kg CO₂ = 0.05 cây xanh hấp thụ mỗi năm'),
                const SizedBox(height: 8),
                _impactRow('💧', 'Tương đương không dùng 105L nước nóng'),
                const SizedBox(height: 8),
                _impactRow('⚡', 'Tương đương 2.1 kWh điện từ than đá'),
              ]),
            ),
            const SizedBox(height: 20),

            // Ghi chú
            const Text('Ghi chú', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                  boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
              child: const Text('Buổi sáng mát mẻ, đường ít xe. '
                  'Sẽ cố gắng đi xe đạp nhiều hơn mỗi tuần! 🌱',
                  style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                      color: Color(0xFF555555), height: 1.5)),
            ),
            const SizedBox(height: 24),

            // Actions
            Row(children: [
              Expanded(child: OutlinedButton.icon(
                onPressed: () => _showShareSheet(context),
                icon: const Icon(Icons.share_rounded, size: 16),
                label: const Text('Chia sẻ', style: TextStyle(fontFamily: 'Inter',
                    fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(foregroundColor: _primaryGreen,
                    side: const BorderSide(color: _primaryGreen),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12)),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton.icon(
                onPressed: () => _showDeleteDialog(context),
                icon: const Icon(Icons.delete_outline_rounded, size: 16, color: Colors.white),
                label: const Text('Xóa', style: TextStyle(fontFamily: 'Inter',
                    fontWeight: FontWeight.w600, color: Colors.white)),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE53935),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12)),
              )),
            ]),
          ]),
        )),
      ])),
    );
  }

  Widget _heroStat(String val, String label) => Column(children: [
    Text(val, style: const TextStyle(fontFamily: 'Inter', fontSize: 16,
        fontWeight: FontWeight.w900, color: Colors.white)),
    Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 10, color: Colors.white70)),
  ]);

  Widget _detailRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    child: Row(children: [
      Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
          color: Color(0xFF9E9E9E))),
      const Spacer(),
      Text(value, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
          fontWeight: FontWeight.w700, color: Color(0xFF2D5236))),
    ]),
  );

  Widget _divider() => const Divider(color: Color(0xFFF5F5F5), height: 1, indent: 14, endIndent: 14);

  Widget _impactRow(String emoji, String text) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(emoji, style: const TextStyle(fontSize: 18)),
      const SizedBox(width: 10),
      Expanded(child: Text(text, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 12, color: Color(0xFF386641), height: 1.4))),
    ],
  );
}
