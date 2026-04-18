import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Help & Support Screen (Screen 40)
// ============================================================

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});
  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  int? _expandedFaq;

  static const List<_FAQ> _faqs = [
    _FAQ('EcoPoints là gì?',
        'EcoPoints là điểm thưởng bạn nhận được khi ghi lại hành động xanh trong ứng dụng. '
        'Điểm có thể dùng để đổi voucher, sản phẩm thân thiện môi trường hoặc quyên góp cho '
        'các tổ chức bảo vệ môi trường qua Eco Shop.'),
    _FAQ('Cách tính CO₂ tiết kiệm được?',
        'Chúng tôi sử dụng hệ số phát thải chuẩn của IPCC và Bộ TNMT Việt Nam. '
        'Mỗi loại hoạt động có hệ số riêng, ví dụ: 1km xe đạp thay ô tô = -0.21kg CO₂.'),
    _FAQ('Dữ liệu của tôi có được bảo mật không?',
        'Có. EcoTrack mã hóa toàn bộ dữ liệu bằng TLS/SSL và lưu trữ an toàn trên '
        'hạ tầng đám mây đạt chứng chỉ ISO 27001. Chúng tôi không bao giờ bán '
        'dữ liệu cá nhân của bạn.'),
    _FAQ('Làm sao để xóa tài khoản?',
        'Vào Hồ sơ → Cài đặt → Tài khoản → "Xoá tài khoản". Quá trình xóa hoàn toàn '
        'mất tối đa 30 ngày và không thể hoàn tác.'),
    _FAQ('Ứng dụng có hoạt động offline không?',
        'Một số tính năng như xem nhật ký đã lưu và thống kê cơ bản hoạt động offline. '
        'Các tính năng cần kết nối mạng: đồng bộ dữ liệu, cộng đồng, bảng xếp hạng.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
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
              const Text('Trợ giúp & Phản hồi', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ])),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Quick contact
              Row(children: [
                _contactCard('💬', 'Live Chat', 'Online ngay', const Color(0xFF4CAF50)),
                const SizedBox(width: 12),
                _contactCard('📧', 'Email', 'Trả lời trong\n24 giờ', const Color(0xFF1976D2)),
                const SizedBox(width: 12),
                _contactCard('📞', 'Hotline', '1800 1234\nMiễn phí', const Color(0xFFF57C00)),
              ]),
              const SizedBox(height: 24),

              // Search bar
              Container(
                decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFB2DFDB), width: 1.2)),
                child: const TextField(
                  style: TextStyle(fontFamily: 'Inter', fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Tìm câu trả lời...',
                    hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
                    prefixIcon: Icon(Icons.search_rounded, color: _primaryGreen, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // FAQ
              const Text('Câu hỏi thường gặp', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              ..._faqs.asMap().entries.map((e) {
                final i = e.key; final faq = e.value;
                final expanded = _expandedFaq == i;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: _white, borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: expanded
                        ? _primaryGreen : const Color(0xFFEEEEEE),
                        width: expanded ? 1.5 : 1),
                    boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 4)],
                  ),
                  child: Column(children: [
                    InkWell(
                      onTap: () => setState(() => _expandedFaq = expanded ? null : i),
                      borderRadius: BorderRadius.circular(14),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(children: [
                          Expanded(child: Text(faq.question, style: const TextStyle(
                              fontFamily: 'Inter', fontSize: 13,
                              fontWeight: FontWeight.w700, color: _darkGreen))),
                          AnimatedRotation(
                            duration: const Duration(milliseconds: 200),
                            turns: expanded ? 0.5 : 0,
                            child: Icon(Icons.keyboard_arrow_down_rounded,
                                color: expanded ? _primaryGreen : const Color(0xFF9E9E9E)),
                          ),
                        ]),
                      ),
                    ),
                    AnimatedCrossFade(
                      firstChild: const SizedBox.shrink(),
                      secondChild: Padding(
                        padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                        child: Text(faq.answer, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 13, color: Color(0xFF555555), height: 1.6)),
                      ),
                      crossFadeState: expanded
                          ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                      duration: const Duration(milliseconds: 200),
                    ),
                  ]),
                );
              }),

              const SizedBox(height: 24),

              // Feedback form
              const Text('Gửi phản hồi', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                    boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
                child: Column(children: [
                  // Category
                  Row(children: ['Lỗi', 'Góp ý', 'Khác'].map((cat) =>
                      Expanded(child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: cat == 'Góp ý'
                                ? const Color(0xFFE8F5E9) : const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: cat == 'Góp ý'
                                ? _primaryGreen : const Color(0xFFEEEEEE)),
                          ),
                          child: Center(child: Text(cat, style: TextStyle(fontFamily: 'Inter',
                              fontSize: 12, fontWeight: FontWeight.w600,
                              color: cat == 'Góp ý' ? _primaryGreen : const Color(0xFF9E9E9E)))),
                        ),
                      ))).toList(),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(10)),
                    child: const TextField(maxLines: 4,
                      style: TextStyle(fontFamily: 'Inter', fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Mô tả vấn đề hoặc ý kiến của bạn...',
                        hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                      )),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(width: double.infinity, height: 46,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                          foregroundColor: Colors.white, elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      child: const Text('Gửi phản hồi', style: TextStyle(fontFamily: 'Inter',
                          fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ]),
              ),
            ]),
          )),
        ]),
      ),
    );
  }

  Widget _contactCard(String emoji, String title, String sub, Color color) =>
      Expanded(child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
            boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
        child: Column(children: [
          Container(width: 44, height: 44,
            decoration: BoxDecoration(color: color.withAlpha(26), shape: BoxShape.circle),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22)))),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
              fontWeight: FontWeight.w700, color: _darkGreen)),
          const SizedBox(height: 2),
          Text(sub, textAlign: TextAlign.center, style: const TextStyle(
              fontFamily: 'Inter', fontSize: 10, color: Color(0xFF9E9E9E), height: 1.3)),
        ]),
      ));
}

class _FAQ { final String question, answer; const _FAQ(this.question, this.answer); }
