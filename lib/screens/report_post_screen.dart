import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Report Post Screen (Screen 73)
// Báo cáo bài đăng vi phạm
// ============================================================

class ReportPostScreen extends StatefulWidget {
  const ReportPostScreen({super.key});
  @override
  State<ReportPostScreen> createState() => _ReportPostScreenState();
}

class _ReportPostScreenState extends State<ReportPostScreen> {
  static const _green     = Color(0xFF386641);
  static const _darkGreen = Color(0xFF2D5236);
  static const _bgLight   = Color(0xFFF2F8F2);

  int _selectedReason = -1;
  final _noteCtrl = TextEditingController();
  bool _submitted = false;

  static const List<_Reason> _reasons = [
    _Reason(Icons.block_rounded,                  'Nội dung không phù hợp',    'Bạo lực, khỏa thân, v.v.'),
    _Reason(Icons.dangerous_rounded,              'Thông tin sai lệch',         'Tin tức giả hoặc sai sự thật'),
    _Reason(Icons.campaign_rounded,               'Spam hoặc quảng cáo',        'Nội dung thương mại không liên quan'),
    _Reason(Icons.sentiment_very_dissatisfied_rounded, 'Ngôn từ thù địch',      'Phân biệt đối xử, bắt nạt'),
    _Reason(Icons.copyright_rounded,              'Vi phạm bản quyền',          'Sao chép nội dung không phép'),
    _Reason(Icons.more_horiz_rounded,             'Lý do khác',                 'Mô tả thêm chi tiết bên dưới'),
  ];

  @override
  void dispose() { _noteCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    if (_submitted) return _buildSuccessScreen(context);

    return Scaffold(
      backgroundColor: _bgLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _darkGreen, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Báo cáo bài đăng', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18,
          fontWeight: FontWeight.w800, color: _darkGreen,
        )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // Header info
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.info_outline_rounded, color: Color(0xFFF9A825), size: 18),
              SizedBox(width: 8),
              Expanded(child: Text(
                'Báo cáo của bạn sẽ được xem xét bởi đội kiểm duyệt EcoTrack. '
                'Chúng tôi sẽ xử lý trong vòng 24 giờ.',
                style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF795548), height: 1.5),
              )),
            ]),
          ),
          const SizedBox(height: 20),

          const Text('Lý do báo cáo', style: TextStyle(
            fontFamily: 'Inter', fontSize: 14,
            fontWeight: FontWeight.w700, color: _darkGreen,
          )),
          const SizedBox(height: 4),
          const Text('Chọn lý do phù hợp nhất', style: TextStyle(
            fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E),
          )),
          const SizedBox(height: 12),

          // Reasons list
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(children: List.generate(_reasons.length, (i) {
              final r = _reasons[i];
              final sel = _selectedReason == i;
              return Column(children: [
                if (i > 0) const Divider(color: Color(0xFFF5F5F5), height: 1),
                InkWell(
                  onTap: () => setState(() => _selectedReason = i),
                  borderRadius: BorderRadius.only(
                    topLeft:    Radius.circular(i == 0 ? 14 : 0),
                    topRight:   Radius.circular(i == 0 ? 14 : 0),
                    bottomLeft:    Radius.circular(i == _reasons.length - 1 ? 14 : 0),
                    bottomRight:   Radius.circular(i == _reasons.length - 1 ? 14 : 0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(children: [
                      Container(
                        width: 38, height: 38,
                        decoration: BoxDecoration(
                          color: sel ? _green.withAlpha(26) : const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(r.icon, size: 18, color: sel ? _green : const Color(0xFF9E9E9E)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(r.title, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 13,
                          fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                          color: sel ? _darkGreen : const Color(0xFF3D3D3D),
                        )),
                        Text(r.subtitle, style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                        )),
                      ])),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 20, height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: sel ? _green : const Color(0xFFCCCCCC),
                            width: sel ? 6 : 2,
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ]);
            })),
          ),

          // Show extra note field for 'other'
          if (_selectedReason == 5) ...[
            const SizedBox(height: 16),
            const Text('Mô tả thêm (tuỳ chọn)', style: TextStyle(
              fontFamily: 'Inter', fontSize: 13,
              fontWeight: FontWeight.w700, color: _darkGreen,
            )),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: TextField(
                controller: _noteCtrl,
                maxLines: 4,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                decoration: const InputDecoration(
                  hintText: 'Mô tả chi tiết vấn đề bạn gặp phải...',
                  hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(14),
                ),
              ),
            ),
          ],

          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity, height: 50,
            child: ElevatedButton(
              onPressed: _selectedReason >= 0 ? () => setState(() => _submitted = true) : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedReason >= 0 ? const Color(0xFFE53935) : const Color(0xFFCFD8DC),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Gửi báo cáo', style: TextStyle(
                fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
              )),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Huỷ', style: TextStyle(
                fontFamily: 'Inter', fontSize: 13, color: Color(0xFF9E9E9E),
              )),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildSuccessScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100, height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFF9A825), width: 3),
                ),
                child: const Center(child: Text('📋', style: TextStyle(fontSize: 44))),
              ),
              const SizedBox(height: 24),
              const Text('Báo cáo đã được gửi', style: TextStyle(
                fontFamily: 'Inter', fontSize: 22,
                fontWeight: FontWeight.w900, color: _darkGreen,
              )),
              const SizedBox(height: 8),
              const Text(
                'Cảm ơn bạn đã giúp duy trì cộng đồng sạch.\nChúng tôi sẽ xem xét và xử lý trong 24 giờ.',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'Inter', fontSize: 14, color: Color(0xFF666666), height: 1.6),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Quay lại', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                  )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Reason {
  final IconData icon;
  final String title, subtitle;
  const _Reason(this.icon, this.title, this.subtitle);
}
