import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Badge Detail Screen (Screen 41)
// ============================================================

class BadgeDetailScreen extends StatelessWidget {
  const BadgeDetailScreen({super.key});

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  static const List<_Badge> _allBadges = [
    _Badge('🌱','Người mới xanh','Ghi nhật ký 5 ngày đầu tiên',true,'01/04/2025',100),
    _Badge('🚴','Người đạp xe','Đi xe đạp 10 lần',true,'05/04/2025',150),
    _Badge('🥗','Veggie Hero','Ăn chay 7 ngày liên tiếp',true,'12/04/2025',200),
    _Badge('♻️','Tái chế master','Tái chế 30 lần',true,'15/04/2025',180),
    _Badge('🌳','Trồng rừng','Tham gia 1 sự kiện trồng cây',false,'',250),
    _Badge('🏆','EcoChampion','Đạt top 10 bảng xếp hạng',false,'',500),
    _Badge('🔥','Streak 30','Chuỗi 30 ngày xanh liên tiếp',false,'',300),
    _Badge('🌍','Chiến binh CO₂','Tiết kiệm 100kg CO₂',false,'',400),
    _Badge('💧','Tiết kiệm nước','Ghi 20 hành động tiết kiệm nước',false,'',120),
    _Badge('⚡','Tiết kiệm điện','Giảm 50 kWh mỗi tháng',false,'',130),
    _Badge('🌊','Dọn rác biển','Tham gia sự kiện dọn rác',false,'',220),
    _Badge('🤝','Người truyền cảm','Chia sẻ 10 bài cộng đồng',false,'',160),
  ];

  @override
  Widget build(BuildContext context) {
    final earned = _allBadges.where((b) => b.earned).toList();
    final locked = _allBadges.where((b) => !b.earned).toList();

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
            const Text('Huy hiệu', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            const SizedBox(width: 64),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Summary
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(18)),
              child: Row(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Huy hiệu đạt được', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Colors.white70)),
                  Text('${earned.length}/${_allBadges.length}', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 36, fontWeight: FontWeight.w900,
                      color: Colors.white, height: 1)),
                  const SizedBox(height: 6),
                  ClipRRect(borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: earned.length / _allBadges.length, minHeight: 8,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white))),
                ]),
                const Spacer(),
                const Text('🏅', style: TextStyle(fontSize: 70)),
              ]),
            ),
            const SizedBox(height: 24),

            // Earned
            const Text('Đã đạt được', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.8),
              itemCount: earned.length,
              itemBuilder: (_, i) => _badgeCard(earned[i], true),
            ),
            const SizedBox(height: 24),

            // Locked
            const Text('Chưa mở khoá', style: TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.8),
              itemCount: locked.length,
              itemBuilder: (_, i) => _badgeCard(locked[i], false),
            ),
          ]),
        )),
      ])),
    );
  }

  Widget _badgeCard(_Badge b, bool earned) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: earned ? const Color(0xFFE8F5E9) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: earned ? const Color(0xFF4CAF50) : const Color(0xFFE0E0E0),
            width: earned ? 1.5 : 1),
          boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Stack(children: [
            Container(width: 54, height: 54,
              decoration: BoxDecoration(
                color: earned ? const Color(0xFFDCEDC8) : const Color(0xFFEEEEEE),
                shape: BoxShape.circle),
              child: Center(child: Text(b.emoji,
                  style: TextStyle(fontSize: 26,
                      color: earned ? null : const Color(0xFFBDBDBD))))),
            if (!earned)
              const Positioned(bottom: 0, right: 0,
                child: CircleAvatar(radius: 10, backgroundColor: Color(0xFFBDBDBD),
                  child: Icon(Icons.lock_rounded, size: 12, color: Colors.white))),
          ]),
          const SizedBox(height: 6),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(b.name, textAlign: TextAlign.center,
                maxLines: 2, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontFamily: 'Inter', fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: earned ? const Color(0xFF2D5236) : const Color(0xFF9E9E9E)))),
          if (earned && b.date.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(b.date, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 9, color: Color(0xFF9E9E9E))),
          ],
          if (!earned) ...[
            const SizedBox(height: 2),
            Text('+${b.points}đ', style: const TextStyle(fontFamily: 'Inter',
                fontSize: 9, fontWeight: FontWeight.w600, color: Color(0xFF9E9E9E))),
          ],
        ]),
      ),
    );
  }
}

class _Badge {
  final String emoji, name, desc, date;
  final bool earned;
  final int points;
  const _Badge(this.emoji, this.name, this.desc, this.earned, this.date, this.points);
}
