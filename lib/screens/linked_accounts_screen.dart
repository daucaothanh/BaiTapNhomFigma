import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Linked Accounts Screen (Screen 49)
// ============================================================

class LinkedAccountsScreen extends StatefulWidget {
  const LinkedAccountsScreen({super.key});
  @override
  State<LinkedAccountsScreen> createState() => _LinkedAccountsScreenState();
}

class _LinkedAccountsScreenState extends State<LinkedAccountsScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  final Map<String, bool> _linked = {
    'google': true, 'facebook': false, 'apple': false,
    'fitbit': true, 'garmin': false, 'strava': false,
  };

  void _toggle(String key) {
    if (_linked[key]!) {
      // Show unlink confirmation
      showDialog(context: context, builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Huỷ liên kết?', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w800)),
        content: Text('Bạn có chắc muốn huỷ liên kết ${key[0].toUpperCase()}${key.substring(1)}?',
            style: const TextStyle(fontFamily: 'Inter', fontSize: 14)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: const Text('Không', style: TextStyle(color: Color(0xFF9E9E9E)))),
          ElevatedButton(onPressed: () {
            setState(() => _linked[key] = false);
            Navigator.pop(context);
          }, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE53935), elevation: 0),
              child: const Text('Huỷ liên kết', style: TextStyle(color: Colors.white))),
        ],
      ));
    } else {
      setState(() => _linked[key] = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã liên kết ${key[0].toUpperCase()}${key.substring(1)}!'),
            backgroundColor: _primaryGreen, duration: const Duration(seconds: 2)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(child: Column(children: [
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
            const Text('Tài khoản liên kết', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            const SizedBox(width: 64),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Social accounts
            const Text('Đăng nhập xã hội', style: TextStyle(fontFamily: 'Inter',
                fontSize: 11, fontWeight: FontWeight.w700,
                color: Color(0xFF9E9E9E), letterSpacing: 1)),
            const SizedBox(height: 10),
            _accountCard('google', '🔵', 'Google',
                'an.nguyen@gmail.com', const Color(0xFF4285F4)),
            _accountCard('facebook', '🟦', 'Facebook',
                'Liên kết để đăng nhập nhanh', const Color(0xFF1877F2)),
            _accountCard('apple', '⚫', 'Apple ID',
                'Liên kết để đăng nhập nhanh', const Color(0xFF000000)),

            const SizedBox(height: 20),
            const Text('Ứng dụng sức khoẻ & thể thao', style: TextStyle(fontFamily: 'Inter',
                fontSize: 11, fontWeight: FontWeight.w700,
                color: Color(0xFF9E9E9E), letterSpacing: 1)),
            const SizedBox(height: 10),
            _accountCard('fitbit', '🟢', 'Fitbit',
                'Đồng bộ bước chân & hoạt động', const Color(0xFF00B0B9)),
            _accountCard('garmin', '⚫', 'Garmin Connect',
                'Đồng bộ dữ liệu GPS & thể thao', const Color(0xFF1A5276)),
            _accountCard('strava', '🟠', 'Strava',
                'Đồng bộ hoạt động chạy & đạp xe', const Color(0xFFFC4C02)),

            const SizedBox(height: 20),
            // Benefits note
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF4CAF50), width: 1)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('💡 Liên kết để nhận thêm ưu đãi', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                    color: _primaryGreen)),
                SizedBox(height: 6),
                Text('• Đồng bộ hoạt động tự động từ Fitbit/Garmin\n'
                    '• Tính CO₂ chính xác hơn từ dữ liệu GPS\n'
                    '• Đăng nhập nhanh không cần mật khẩu',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                        color: _primaryGreen, height: 1.6)),
              ]),
            ),
          ]),
        )),
      ])),
    );
  }

  Widget _accountCard(String key, String emoji, String name, String sub, Color color) {
    final linked = _linked[key] ?? false;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: _white, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: linked ? color.withAlpha(80) : const Color(0xFFEEEEEE)),
        boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 4)]),
      child: Row(children: [
        Container(width: 44, height: 44,
          decoration: BoxDecoration(color: color.withAlpha(20),
              borderRadius: BorderRadius.circular(12)),
          child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24)))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w700, color: _darkGreen)),
          Text(linked ? sub : 'Chưa liên kết',
              style: TextStyle(fontFamily: 'Inter', fontSize: 11,
                  color: linked ? const Color(0xFF9E9E9E) : const Color(0xFFBDBDBD))),
        ])),
        GestureDetector(
          onTap: () => _toggle(key),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: linked ? const Color(0xFFFFF0F0) : color.withAlpha(26),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: linked ? const Color(0xFFFFCDD2) : color.withAlpha(80))),
            child: Text(linked ? 'Huỷ' : 'Liên kết',
                style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w700,
                    color: linked ? const Color(0xFFE53935) : color)),
          ),
        ),
      ]),
    );
  }
}
