import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Privacy Policy Screen (Screen 39)
// ============================================================

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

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
              const Text('Chính sách bảo mật', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ])),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Header card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(children: [
                  Text('🔒', style: TextStyle(fontSize: 36)),
                  SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Bảo mật thông tin', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
                    Text('Cập nhật lần cuối: 01/04/2025', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 11, color: Colors.white70)),
                  ])),
                ]),
              ),
              const SizedBox(height: 20),

              _section('1. Thu thập thông tin', '1.1. Thông tin cá nhân\n'
                  'EcoTrack thu thập các thông tin bạn cung cấp khi đăng ký tài khoản, '
                  'bao gồm: họ tên, địa chỉ email, số điện thoại và ảnh đại diện.\n\n'
                  '1.2. Dữ liệu hoạt động\n'
                  'Chúng tôi ghi lại các hành động xanh bạn nhật ký, '
                  'bao gồm loại hoạt động, thời gian và lượng CO₂ tiết kiệm được.\n\n'
                  '1.3. Dữ liệu vị trí\n'
                  'Nếu bạn cho phép, chúng tôi sử dụng vị trí GPS để '
                  'tính toán CO₂ từ hành trình di chuyển và hiển thị các điểm xanh gần bạn.'),

              _section('2. Sử dụng thông tin', '2.1. Cung cấp dịch vụ\n'
                  'Thông tin được sử dụng để tạo và quản lý tài khoản, '
                  'theo dõi tiến độ, tính điểm EcoPoints và cá nhân hóa trải nghiệm.\n\n'
                  '2.2. Cải thiện sản phẩm\n'
                  'Chúng tôi phân tích dữ liệu tổng hợp (không định danh) '
                  'để hiểu cách người dùng tương tác với ứng dụng.\n\n'
                  '2.3. Thông báo\n'
                  'Chúng tôi có thể gửi thông báo đẩy và email '
                  'liên quan đến hoạt động tài khoản của bạn.'),

              _section('3. Chia sẻ thông tin', '3.1. Không bán dữ liệu\n'
                  'EcoTrack cam kết KHÔNG bán thông tin cá nhân của bạn '
                  'cho bất kỳ bên thứ ba nào vì mục đích thương mại.\n\n'
                  '3.2. Đối tác tin cậy\n'
                  'Chúng tôi có thể chia sẻ dữ liệu với các đối tác cung cấp '
                  'dịch vụ hạ tầng kỹ thuật (lưu trữ đám mây, phân tích ứng dụng) '
                  'với các cam kết bảo mật tương đương.'),

              _section('4. Quyền của bạn', '• Truy cập và sửa thông tin cá nhân\n'
                  '• Yêu cầu xóa tài khoản và toàn bộ dữ liệu\n'
                  '• Rút lại sự đồng ý bất kỳ lúc nào\n'
                  '• Tải xuống bản sao dữ liệu của bạn\n'
                  '• Từ chối nhận thông báo marketing'),

              _section('5. Bảo mật dữ liệu', 'Chúng tôi áp dụng các biện pháp '
                  'bảo mật kỹ thuật tiêu chuẩn công nghiệp, bao gồm mã hóa TLS/SSL '
                  'cho dữ liệu truyền tải và mã hóa AES-256 cho dữ liệu lưu trữ. '
                  'Mật khẩu được băm và muối (hashed & salted) trước khi lưu trữ.'),

              _section('6. Liên hệ', 'Nếu bạn có câu hỏi về chính sách bảo mật, '
                  'vui lòng liên hệ:\n\n'
                  '📧 privacy@ecotrack.vn\n'
                  '📞 1800 1234 (miễn phí)\n'
                  '🏢 Tầng 10, Tòa nhà EcoVietnam, 45 Nguyễn Huệ, Q.1, TP.HCM'),

              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12)),
                child: const Row(children: [
                  Icon(Icons.verified_outlined, color: _primaryGreen, size: 20),
                  SizedBox(width: 10),
                  Expanded(child: Text('EcoTrack tuân thủ Nghị định 13/2023/NĐ-CP '
                      'về bảo vệ dữ liệu cá nhân tại Việt Nam.',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                          color: _primaryGreen, height: 1.4))),
                ]),
              ),
            ]),
          )),
        ]),
      ),
    );
  }

  Widget _section(String title, String body) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
            fontWeight: FontWeight.w800, color: _darkGreen)),
        const SizedBox(height: 10),
        Text(body, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
            color: Color(0xFF555555), height: 1.6)),
      ]),
    ),
  );
}
