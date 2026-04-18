import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Edit Profile Screen (Screen 19)
// ============================================================

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const Color _fieldBg      = Color(0xFFF0F7F0);
  static const Color _borderColor  = Color(0xFFB2DFDB);

  final _nameCtrl    = TextEditingController(text: 'Nguyễn Văn An');
  final _displayCtrl = TextEditingController(text: 'EcoHero_An');
  final _bioCtrl     = TextEditingController(text: 'Đang học cách sống xanh hơn mỗi ngày 🌱');
  final _emailCtrl   = TextEditingController(text: 'an.nguyen@email.com');
  final _phoneCtrl   = TextEditingController(text: '0901 234 567');
  String _selectedGender = 'Nam';
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    for (final c in [_nameCtrl, _displayCtrl, _bioCtrl, _emailCtrl, _phoneCtrl]) {
      c.addListener(() => setState(() => _hasChanges = true));
    }
  }

  @override
  void dispose() {
    for (final c in [_nameCtrl, _displayCtrl, _bioCtrl, _emailCtrl, _phoneCtrl]) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Row(children: [
                  Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                  SizedBox(width: 4),
                  Text('Huỷ', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                      color: _primaryGreen, fontWeight: FontWeight.w500)),
                ]),
              ),
              const Spacer(),
              const Text('Chỉnh sửa hồ sơ', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              TextButton(
                onPressed: _hasChanges ? () => Navigator.of(context).pop() : null,
                child: Text('Lưu', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _hasChanges ? _primaryGreen : const Color(0xFFBDBDBD))),
              ),
            ]),
          ),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Avatar section
              Center(child: Column(children: [
                Stack(children: [
                  Container(
                    width: 96, height: 96,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(color: _white, width: 3),
                      boxShadow: const [BoxShadow(color: Color(0x2038664120),
                          blurRadius: 16, offset: Offset(0,6))],
                    ),
                    child: const Center(child: Text('👤', style: TextStyle(fontSize: 44))),
                  ),
                  Positioned(bottom: 0, right: 0,
                    child: Container(
                      width: 30, height: 30,
                      decoration: BoxDecoration(color: _primaryGreen, shape: BoxShape.circle,
                          border: Border.all(color: _white, width: 2)),
                      child: const Icon(Icons.camera_alt_rounded, size: 15, color: Colors.white),
                    )),
                ]),
                const SizedBox(height: 8),
                const Text('Thay đổi ảnh', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 13, color: _primaryGreen, fontWeight: FontWeight.w600)),
              ])),
              const SizedBox(height: 28),

              // Section: Thông tin cơ bản
              _sectionLabel('THÔNG TIN CƠ BẢN'),
              const SizedBox(height: 10),
              _buildField('Họ và tên', _nameCtrl, Icons.person_outline_rounded),
              const SizedBox(height: 12),
              _buildField('Tên hiển thị', _displayCtrl, Icons.badge_outlined,
                  prefix: '@'),
              const SizedBox(height: 12),
              _buildMultilineField('Giới thiệu', _bioCtrl),
              const SizedBox(height: 24),

              // Section: Liên hệ
              _sectionLabel('LIÊN HỆ'),
              const SizedBox(height: 10),
              _buildField('Email', _emailCtrl, Icons.email_outlined,
                  keyboard: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _buildField('Số điện thoại', _phoneCtrl, Icons.phone_outlined,
                  keyboard: TextInputType.phone),
              const SizedBox(height: 24),

              // Section: Cá nhân
              _sectionLabel('CÁ NHÂN'),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(color: _fieldBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _borderColor, width: 1.2)),
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedGender,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.wc_rounded, color: _primaryGreen, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  ),
                  dropdownColor: _white,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
                  icon: const Icon(Icons.keyboard_arrow_down, color: _primaryGreen),
                  items: ['Nam', 'Nữ', 'Khác', 'Không muốn tiết lộ']
                      .map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                  onChanged: (val) => setState(() {
                    _selectedGender = val!; _hasChanges = true;
                  }),
                ),
              ),
              const SizedBox(height: 24),

              // Danger zone
              _sectionLabel('TÀI KHOẢN'),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(color: _white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFEEEEEE), width: 1)),
                child: Column(children: [
                  _dangerItem(Icons.lock_outline_rounded, 'Đổi mật khẩu', const Color(0xFF1976D2)),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _dangerItem(Icons.delete_outline_rounded, 'Xoá tài khoản', const Color(0xFFE53935)),
                ]),
              ),
            ]),
          )),
        ]),
      ),
    );
  }

  Widget _sectionLabel(String label) => Text(label, style: const TextStyle(
    fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w700,
    color: Color(0xFF9E9E9E), letterSpacing: 1.0,
  ));

  Widget _buildField(String label, TextEditingController ctrl, IconData icon,
      {TextInputType keyboard = TextInputType.text, String? prefix}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
          fontWeight: FontWeight.w600, color: _darkGreen)),
      const SizedBox(height: 6),
      Container(
        decoration: BoxDecoration(color: _fieldBg, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderColor, width: 1.2)),
        child: TextField(
          controller: ctrl, keyboardType: keyboard,
          style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: _darkGreen),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: _primaryGreen, size: 20),
            prefixText: prefix,
            prefixStyle: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: _primaryGreen),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    ]);
  }

  Widget _buildMultilineField(String label, TextEditingController ctrl) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
          fontWeight: FontWeight.w600, color: _darkGreen)),
      const SizedBox(height: 6),
      Container(
        decoration: BoxDecoration(color: _fieldBg, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderColor, width: 1.2)),
        child: TextField(
          controller: ctrl, maxLines: 3,
          style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: _darkGreen),
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    ]);
  }

  Widget _dangerItem(IconData icon, String label, Color color) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(width: 36, height: 36,
              decoration: BoxDecoration(color: color.withAlpha(26),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 18)),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D)))),
          Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400, size: 20),
        ]),
      ),
    );
  }
}
