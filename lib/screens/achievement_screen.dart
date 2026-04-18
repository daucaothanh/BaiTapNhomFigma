import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Achievement Screen (Screen 63)
// ============================================================

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  static const _achievements = [
    _Ach('🌱', 'Chào mừng đến EcoTrack', 'Đăng ký và tạo tài khoản', true, 1.0, 50),
    _Ach('🚴', 'Người đạp xe', 'Đạp xe 5 lần liên tiếp', true, 1.0, 80),
    _Ach('🥗', 'Veggie Hero', 'Ăn chay 7 ngày liên tiếp', true, 1.0, 120),
    _Ach('🔥', 'Streak Master', 'Đăng nhập 30 ngày liên tiếp', false, 0.5, 200),
    _Ach('♻️', 'Tái chế champion', 'Tái chế 50 lần', false, 0.64, 150),
    _Ach('🌳', 'Người trồng rừng', 'Trồng 10 cây xanh', false, 0.3, 250),
    _Ach('💧', 'Water Warrior', 'Tiết kiệm 5000L nước', false, 0.2, 180),
    _Ach('🏆', 'EcoChampion', 'Đạt 10,000 EcoPoints', false, 0.25, 500),
    _Ach('🌍', 'Người hùng CO₂', 'Giảm 500kg CO₂ trong năm', false, 0.41, 400),
    _Ach('👥', 'Đại sứ xanh', 'Mời 10 bạn bè tham gia', false, 0.1, 300),
    _Ach('📊', 'Nhà phân tích', 'Log dữ liệu 100 ngày liên tiếp', false, 0.15, 200),
    _Ach('⚡', 'Tiết kiệm điện', 'Giảm 30% điện tiêu thụ', false, 0.5, 160),
  ];

  @override
  Widget build(BuildContext context) {
    final unlocked = _achievements.where((a) => a.unlocked).length;
    final totalPoints = _achievements.where((a) => a.unlocked).fold(0, (s, a) => s + a.points);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Thành tích', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: CustomScrollView(
        slivers: [
          // Summary banner
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(children: [
                    Text('$unlocked/${_achievements.length}', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white,
                    )),
                    const Text('Đã mở khóa', style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Colors.white70)),
                  ]),
                  Container(width: 1, height: 40, color: Colors.white24),
                  Column(children: [
                    Text('$totalPoints', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white,
                    )),
                    const Text('EcoPoints', style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Colors.white70)),
                  ]),
                  Container(width: 1, height: 40, color: Colors.white24),
                  Column(children: [
                    Text('${((unlocked / _achievements.length) * 100).round()}%', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white,
                    )),
                    const Text('Hoàn thành', style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Colors.white70)),
                  ]),
                ],
              ),
            ),
          ),

          // Grid
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.78,
              ),
              delegate: SliverChildBuilderDelegate(
                (_, i) {
                  final a = _achievements[i];
                  return GestureDetector(
                    onTap: () => Navigator.of(context).pushNamed('/badge-detail'),
                    child: Container(
                      decoration: BoxDecoration(
                        color: a.unlocked ? Colors.white : const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: a.unlocked ? const Color(0xFF4CAF50) : const Color(0xFFE0E0E0),
                          width: a.unlocked ? 1.5 : 1,
                        ),
                        boxShadow: a.unlocked
                            ? const [BoxShadow(color: Color(0x1A4CAF50), blurRadius: 8)]
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(alignment: Alignment.center, children: [
                            Container(
                              width: 52, height: 52,
                              decoration: BoxDecoration(
                                color: a.unlocked ? const Color(0xFFE8F5E9) : const Color(0xFFEEEEEE),
                                shape: BoxShape.circle,
                              ),
                              child: Center(child: Text(a.emoji, style: TextStyle(
                                fontSize: 26, color: a.unlocked ? null : Colors.transparent,
                              ))),
                            ),
                            if (!a.unlocked)
                              const Icon(Icons.lock_rounded, size: 22, color: Color(0xFFBDBDBD)),
                          ]),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(a.name, textAlign: TextAlign.center, maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontFamily: 'Inter', fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    color: a.unlocked ? _dark : const Color(0xFF9E9E9E))),
                          ),
                          const SizedBox(height: 4),
                          if (a.unlocked)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F5E9),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text('+${a.points}pt', style: const TextStyle(
                                fontFamily: 'Inter', fontSize: 8, fontWeight: FontWeight.w700, color: _green,
                              )),
                            )
                          else
                            Column(children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(2),
                                  child: LinearProgressIndicator(
                                    value: a.progress, minHeight: 3,
                                    backgroundColor: const Color(0xFFE0E0E0),
                                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF66BB6A)),
                                  ),
                                ),
                              ),
                              Text('${(a.progress * 100).round()}%', style: const TextStyle(
                                fontFamily: 'Inter', fontSize: 8, color: Color(0xFF9E9E9E),
                              )),
                            ]),
                        ],
                      ),
                    ),
                  );
                },
                childCount: _achievements.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Ach {
  final String emoji, name, desc;
  final bool unlocked;
  final double progress;
  final int points;
  const _Ach(this.emoji, this.name, this.desc, this.unlocked, this.progress, this.points);
}
