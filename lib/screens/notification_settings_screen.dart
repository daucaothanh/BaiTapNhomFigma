import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Notification Settings Screen (Screen 58)
// ============================================================

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});
  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  bool _dailyReminder = true;
  bool _challengeUpdates = true;
  bool _weeklyReport = true;
  bool _friendActivity = false;
  bool _ecoTips = true;
  bool _streakReminder = true;
  bool _communityPosts = false;
  bool _appUpdates = true;

  TimeOfDay _reminderTime = const TimeOfDay(hour: 8, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Cài đặt thông báo', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Daily reminder time
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              const Text('⏰', style: TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Giờ nhắc nhở hàng ngày', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13, color: Colors.white70,
                )),
                Text('${_reminderTime.hour.toString().padLeft(2, '0')}:${_reminderTime.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 28,
                        fontWeight: FontWeight.w900, color: Colors.white)),
              ])),
              TextButton(
                onPressed: () async {
                  final t = await showTimePicker(context: context, initialTime: _reminderTime);
                  if (t != null) setState(() => _reminderTime = t);
                },
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                child: const Text('Đổi', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w700)),
              ),
            ]),
          ),

          const SizedBox(height: 20),
          _buildSection('Hoạt động cá nhân', [
            _buildToggle('🌿', 'Nhắc nhở hàng ngày', 'Nhắc bạn hoàn thành nhiệm vụ', _dailyReminder, (v) => setState(() => _dailyReminder = v)),
            _buildToggle('🔥', 'Streak không bị gián đoạn', 'Thông báo khi sắp mất streak', _streakReminder, (v) => setState(() => _streakReminder = v)),
            _buildToggle('📊', 'Báo cáo tuần', 'Gửi báo cáo CO₂ mỗi tuần', _weeklyReport, (v) => setState(() => _weeklyReport = v)),
          ]),

          const SizedBox(height: 16),
          _buildSection('Thử thách & Cộng đồng', [
            _buildToggle('🏆', 'Cập nhật thử thách', 'Tiến độ và kết quả thử thách', _challengeUpdates, (v) => setState(() => _challengeUpdates = v)),
            _buildToggle('👥', 'Hoạt động bạn bè', 'Khi bạn bè đăng bài mới', _friendActivity, (v) => setState(() => _friendActivity = v)),
            _buildToggle('📢', 'Bài viết cộng đồng', 'Thông báo mới từ cộng đồng', _communityPosts, (v) => setState(() => _communityPosts = v)),
          ]),

          const SizedBox(height: 16),
          _buildSection('Ứng dụng', [
            _buildToggle('💡', 'Mẹo Eco hàng ngày', 'Nhận mẹo sống xanh mỗi sáng', _ecoTips, (v) => setState(() => _ecoTips = v)),
            _buildToggle('🔔', 'Cập nhật ứng dụng', 'Thông báo phiên bản mới', _appUpdates, (v) => setState(() => _appUpdates = v)),
          ]),

          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () => setState(() {
              _dailyReminder = false;
              _challengeUpdates = false;
              _weeklyReport = false;
              _friendActivity = false;
              _ecoTips = false;
              _streakReminder = false;
              _communityPosts = false;
              _appUpdates = false;
            }),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Tắt tất cả thông báo', style: TextStyle(
              fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w600,
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(
          fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
        )),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 8)],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildToggle(String emoji, String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        Container(
          width: 38, height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(child: Text(emoji, style: const TextStyle(fontSize: 18))),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
              fontWeight: FontWeight.w600, color: Color(0xFF3D3D3D))),
          Text(subtitle, style: const TextStyle(fontFamily: 'Inter', fontSize: 11,
              color: Color(0xFF9E9E9E))),
        ])),
        Switch(value: value, activeColor: _green, onChanged: onChanged),
      ]),
    );
  }
}
