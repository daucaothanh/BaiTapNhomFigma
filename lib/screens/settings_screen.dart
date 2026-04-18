import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Settings Screen (Screen 20)
// ============================================================

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  // Toggle states
  bool _notifDaily      = true;
  bool _notifChallenge  = true;
  bool _notifCommunity  = false;
  bool _notifEmail      = false;
  bool _darkMode        = false;
  bool _locationAccess  = true;
  bool _dataSync        = true;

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
                  Text('Quay lại', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                      color: _primaryGreen, fontWeight: FontWeight.w500)),
                ]),
              ),
              const Spacer(),
              const Text('Cài đặt', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          ),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // ── Notifications ───────────────────────────────
              _sectionLabel('THÔNG BÁO'),
              const SizedBox(height: 8),
              _card(children: [
                _toggleItem(
                  icon: Icons.notifications_active_rounded,
                  color: const Color(0xFF1976D2),
                  label: 'Nhắc nhở hàng ngày',
                  subtitle: 'Nhắc bạn ghi nhật ký lúc 20:00 mỗi ngày',
                  value: _notifDaily,
                  onChanged: (v) => setState(() => _notifDaily = v),
                ),
                _divider(),
                _toggleItem(
                  icon: Icons.emoji_events_rounded,
                  color: const Color(0xFFF9A825),
                  label: 'Thử thách',
                  subtitle: 'Cập nhật tiến độ thử thách đang tham gia',
                  value: _notifChallenge,
                  onChanged: (v) => setState(() => _notifChallenge = v),
                ),
                _divider(),
                _toggleItem(
                  icon: Icons.people_rounded,
                  color: const Color(0xFF7E57C2),
                  label: 'Cộng đồng',
                  subtitle: 'Khi có người thích hoặc bình luận bài của bạn',
                  value: _notifCommunity,
                  onChanged: (v) => setState(() => _notifCommunity = v),
                ),
                _divider(),
                _toggleItem(
                  icon: Icons.email_outlined,
                  color: const Color(0xFF009688),
                  label: 'Email tổng kết',
                  subtitle: 'Báo cáo hoạt động hàng tuần qua email',
                  value: _notifEmail,
                  onChanged: (v) => setState(() => _notifEmail = v),
                ),
              ]),
              const SizedBox(height: 20),

              // ── Appearance ──────────────────────────────────
              _sectionLabel('GIAO DIỆN'),
              const SizedBox(height: 8),
              _card(children: [
                _toggleItem(
                  icon: Icons.dark_mode_rounded,
                  color: const Color(0xFF37474F),
                  label: 'Chế độ tối',
                  subtitle: 'Sử dụng giao diện tối để tiết kiệm pin',
                  value: _darkMode,
                  onChanged: (v) => setState(() => _darkMode = v),
                ),
                _divider(),
                _navItem(Icons.language_rounded, const Color(0xFF1976D2),
                    'Ngôn ngữ', 'Tiếng Việt',
                    onTap: () => Navigator.of(context).pushNamed('/change-language')),
                _divider(),
                _navItem(Icons.straighten_rounded, const Color(0xFF26A69A),
                    'Đơn vị đo', 'kg CO₂ · km', onTap: () {}),
              ]),
              const SizedBox(height: 20),

              // ── Privacy ─────────────────────────────────────
              _sectionLabel('QUYỀN RIÊNG TƯ'),
              const SizedBox(height: 8),
              _card(children: [
                _toggleItem(
                  icon: Icons.location_on_rounded,
                  color: const Color(0xFFE53935),
                  label: 'Quyền vị trí',
                  subtitle: 'Dùng để tính CO₂ từ hành trình di chuyển',
                  value: _locationAccess,
                  onChanged: (v) => setState(() => _locationAccess = v),
                ),
                _divider(),
                _toggleItem(
                  icon: Icons.sync_rounded,
                  color: const Color(0xFF43A047),
                  label: 'Đồng bộ dữ liệu',
                  subtitle: 'Tự động sao lưu dữ liệu lên đám mây',
                  value: _dataSync,
                  onChanged: (v) => setState(() => _dataSync = v),
                ),
                _divider(),
                _navItem(Icons.privacy_tip_outlined, const Color(0xFF546E7A),
                    'Chính sách bảo mật', '',
                    onTap: () => Navigator.of(context).pushNamed('/privacy-policy')),
              ]),
              const SizedBox(height: 20),

              // ── About ───────────────────────────────────────
              _sectionLabel('VỀ ỨNG DỤNG'),
              const SizedBox(height: 8),
              _card(children: [
                _navItem(Icons.info_outline_rounded, const Color(0xFF1976D2),
                    'Phiên bản', '1.0.0 (Build 42)',
                    onTap: () => Navigator.of(context).pushNamed('/about-app')),
                _divider(),
                _navItem(Icons.star_outline_rounded, const Color(0xFFF9A825),
                    'Đánh giá ứng dụng', '', onTap: () {}),
                _divider(),
                _navItem(Icons.help_outline_rounded, const Color(0xFF00897B),
                    'Trợ giúp & Phản hồi', '',
                    onTap: () => Navigator.of(context).pushNamed('/help-support')),
                _divider(),
                _navItem(Icons.description_outlined, const Color(0xFF546E7A),
                    'Điều khoản sử dụng', '',
                    onTap: () => Navigator.of(context).pushNamed('/privacy-policy')),
              ]),
              const SizedBox(height: 20),

              // ── CO2 Goal ────────────────────────────────────
              _sectionLabel('MỤC TIÊU CO₂'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: _white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Text('Mục tiêu CO₂/ngày', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        fontWeight: FontWeight.w700, color: _darkGreen)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Text('5.0 kg', style: TextStyle(fontFamily: 'Inter',
                          fontSize: 14, fontWeight: FontWeight.w700, color: _primaryGreen)),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 8,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                    ),
                    child: Slider(
                      value: 5.0, min: 1, max: 10, divisions: 18,
                      activeColor: _primaryGreen,
                      inactiveColor: const Color(0xFFDCEDC8),
                      onChanged: (_) {},
                    ),
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('1 kg', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 11, color: Color(0xFF9E9E9E))),
                    const Text('Trung bình VN: 6.5 kg/ngày', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                    const Text('10 kg', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 11, color: Color(0xFF9E9E9E))),
                  ]),
                ]),
              ),
              const SizedBox(height: 24),

              // Logout
              SizedBox(
                width: double.infinity, height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context)
                      .pushNamedAndRemoveUntil('/', (r) => false),
                  icon: const Icon(Icons.logout_rounded,
                      color: Color(0xFFE53935), size: 18),
                  label: const Text('Đăng xuất', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 15,
                      fontWeight: FontWeight.w600, color: Color(0xFFE53935))),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE53935), width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  ),
                ),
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

  Widget _card({required List<Widget> children}) => Container(
    decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
    child: Column(children: children),
  );

  Widget _divider() => const Divider(color: Color(0xFFF5F5F5), height: 1, indent: 64);

  Widget _toggleItem({
    required IconData icon, required Color color,
    required String label, required String subtitle,
    required bool value, required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        Container(width: 36, height: 36,
            decoration: BoxDecoration(color: color.withAlpha(26),
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 18)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D))),
          if (subtitle.isNotEmpty)
            Text(subtitle, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 11, color: Color(0xFF9E9E9E))),
        ])),
        Switch(
          value: value, onChanged: onChanged,
          activeThumbColor: _primaryGreen,
          activeTrackColor: const Color(0xFFA5D6A7),
          inactiveThumbColor: Colors.grey.shade400,
          inactiveTrackColor: Colors.grey.shade200,
        ),
      ]),
    );
  }

  Widget _navItem(IconData icon, Color color, String label, String trailing, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {},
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
          if (trailing.isNotEmpty)
            Text(trailing, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 12, color: Color(0xFF9E9E9E))),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400, size: 20),
        ]),
      ),
    );
  }
}
