import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Notification Screen (Screen 16)
// Thông báo – Push notifications & activity updates
// ============================================================

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  final Set<int> _read = {};

  static const List<_Notif> _notifs = [
    _Notif('🏆', 'Huy hiệu mới!', 'Bạn vừa đạt huy hiệu "Veggie Hero" — ăn chay 7 ngày liên tiếp!', '2 phút trước', _NotifType.achievement),
    _Notif('🚴', 'Thử thách cập nhật', '"Tour De Xanh" — Bạn đã đạp xe được 12/50km. Còn 38km nữa!', '1 giờ trước', _NotifType.challenge),
    _Notif('👥', 'Minh Khoa đang theo dõi bạn', 'Minh Khoa bắt đầu theo dõi hành trình xanh của bạn.', '3 giờ trước', _NotifType.social),
    _Notif('🌱', 'Nhắc nhở hàng ngày', 'Đừng quên ghi lại hành động xanh của bạn hôm nay! 🌿', '5 giờ trước', _NotifType.reminder),
    _Notif('❤️', 'Hương Giang thích bài của bạn', '"Đi xe buýt đến cơ quan" nhận được 42 lượt thích!', 'Hôm qua', _NotifType.social),
    _Notif('📊', 'Báo cáo tuần', 'Tuần này bạn giảm được 15% CO₂ so với tuần trước. Xuất sắc! 🎉', 'Hôm qua', _NotifType.report),
    _Notif('🌳', 'Sự kiện cộng đồng', 'Tham gia trồng cây tại Hồ Tây ngày 20/4. 48 người đã đăng ký!', '2 ngày trước', _NotifType.event),
    _Notif('⚡', 'Mẹo tiết kiệm', 'Tắt thiết bị điện hoàn toàn (không standby) có thể giảm 10% hóa đơn điện!', '3 ngày trước', _NotifType.tip),
  ];

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifs.length - _read.length;
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Row(children: [
                      Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                      SizedBox(width: 4),
                      Text('Quay lại', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        color: _primaryGreen, fontWeight: FontWeight.w500,
                      )),
                    ]),
                  ),
                  const Spacer(),
                  const Text('Thông báo', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 16,
                    fontWeight: FontWeight.w700, color: _darkGreen,
                  )),
                  const Spacer(),
                  if (unreadCount > 0)
                    TextButton(
                      onPressed: () => setState(() {
                        for (int i = 0; i < _notifs.length; i++) _read.add(i);
                      }),
                      child: const Text('Đọc tất cả', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 12,
                        color: _primaryGreen, fontWeight: FontWeight.w600,
                      )),
                    )
                  else
                    const SizedBox(width: 72),
                ],
              ),
            ),

            // ── Unread badge ──────────────────────────────────
            if (unreadCount > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('$unreadCount chưa đọc', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 12,
                      fontWeight: FontWeight.w600, color: _primaryGreen,
                    )),
                  ),
                ]),
              ),

            // ── List ─────────────────────────────────────────
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                itemCount: _notifs.length,
                itemBuilder: (_, i) {
                  final n = _notifs[i];
                  final isRead = _read.contains(i);
                  return Dismissible(
                    key: Key('notif_$i'),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFCDD2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.delete_outline_rounded,
                          color: Color(0xFFE53935), size: 24),
                    ),
                    onDismissed: (_) => setState(() {}),
                    child: GestureDetector(
                      onTap: () => setState(() => _read.add(i)),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isRead ? _white : const Color(0xFFEDF7ED),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isRead ? const Color(0xFFEEEEEE) : const Color(0xFFA5D6A7),
                            width: isRead ? 1 : 1.5,
                          ),
                          boxShadow: const [BoxShadow(
                            color: Color(0x08000000), blurRadius: 6, offset: Offset(0, 2),
                          )],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icon
                            Container(
                              width: 46, height: 46,
                              decoration: BoxDecoration(
                                color: n.type.bgColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(child: Text(n.emoji,
                                  style: const TextStyle(fontSize: 22))),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(children: [
                                    Expanded(child: Text(n.title, style: TextStyle(
                                      fontFamily: 'Inter', fontSize: 13,
                                      fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                                      color: _darkGreen,
                                    ))),
                                    if (!isRead)
                                      Container(
                                        width: 8, height: 8,
                                        decoration: const BoxDecoration(
                                          color: _primaryGreen,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ]),
                                  const SizedBox(height: 4),
                                  Text(n.body, maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontFamily: 'Inter', fontSize: 12,
                                        color: Color(0xFF666666), height: 1.4,
                                      )),
                                  const SizedBox(height: 5),
                                  Text(n.time, style: const TextStyle(
                                    fontFamily: 'Inter', fontSize: 11,
                                    color: Color(0xFF9E9E9E),
                                  )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _NotifType { achievement, challenge, social, reminder, report, event, tip }

extension _NotifTypeX on _NotifType {
  Color get bgColor {
    switch (this) {
      case _NotifType.achievement: return const Color(0xFFFFF9C4);
      case _NotifType.challenge:   return const Color(0xFFE3F2FD);
      case _NotifType.social:      return const Color(0xFFFCE4EC);
      case _NotifType.reminder:    return const Color(0xFFE8F5E9);
      case _NotifType.report:      return const Color(0xFFE0F2F1);
      case _NotifType.event:       return const Color(0xFFF3E5F5);
      case _NotifType.tip:         return const Color(0xFFFFF3E0);
    }
  }
}

class _Notif {
  final String emoji, title, body, time;
  final _NotifType type;
  const _Notif(this.emoji, this.title, this.body, this.time, this.type);
}
