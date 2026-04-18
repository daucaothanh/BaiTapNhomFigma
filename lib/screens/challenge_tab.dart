import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Thử thách Tab (Screen 14)
// Thành tích & Huy hiệu – Achievements & Challenges
// ============================================================

class ChallengeTab extends StatefulWidget {
  const ChallengeTab({super.key});
  @override
  State<ChallengeTab> createState() => _ChallengeTabState();
}

class _ChallengeTabState extends State<ChallengeTab>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);

  late TabController _tab;
  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // ── Header ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Thử thách', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 22,
                  fontWeight: FontWeight.w800, color: _darkGreen,
                )),
                const SizedBox(height: 2),
                const Text('Huy hiệu & thành tích của bạn', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13, color: Color(0xFF7BAD7B),
                )),
                const SizedBox(height: 16),
                // EcoPoints banner
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/leaderboard'),
                  child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('EcoPoints của bạn', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 12,
                          color: Colors.white70, fontWeight: FontWeight.w500,
                        )),
                        SizedBox(height: 4),
                        Text('2,500', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 32,
                          fontWeight: FontWeight.w900, color: Colors.white, height: 1,
                        )),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      width: 60, height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(38),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text('🏆', style: TextStyle(fontSize: 30))),
                    ),
                  ]),
                  ),
                ),
              ],
            ),
          ),

          // ── Tab Bar ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFDCEDC8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(
                  color: _primaryGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: _darkGreen,
                labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600),
                tabs: const [
                  Tab(text: 'Huy hiệu'),
                  Tab(text: 'Thử thách'),
                ],
              ),
            ),
          ),

          // ── Tab Content ──────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tab,
              children: [
                _BadgesView(),
                _ChallengesView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Badges Tab ────────────────────────────────────────────────
class _BadgesView extends StatelessWidget {
  static const List<_Badge> _badges = [
    _Badge('🌱', 'Người mới xanh', 'Đăng ký EcoTrack', true, 1.0),
    _Badge('🚴', 'Người đạp xe', 'Đạp xe 5 lần liên tiếp', true, 1.0),
    _Badge('🥗', 'Veggie Hero', 'Ăn chay 7 ngày liên tiếp', true, 1.0),
    _Badge('♻️', 'Tái chế master', 'Tái chế 30 lần', false, 0.6),
    _Badge('🌳', 'Người trồng rừng', 'Trồng 3 cây xanh', false, 0.33),
    _Badge('⚡', 'Tiết kiệm điện', 'Giảm 20% điện/tháng', false, 0.5),
    _Badge('💧', 'Water Saver', 'Tiết kiệm 1000L nước', false, 0.2),
    _Badge('🏆', 'EcoChampion', 'Đạt 5000 EcoPoints', false, 0.5),
    _Badge('🌍', 'Kẻ hủy diệt CO₂', 'Giảm 100kg CO₂', false, 0.41),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12, mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: _badges.length,
      itemBuilder: (_, i) {
        final b = _badges[i];
        return GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/badge-detail'),
          child: Container(
          decoration: BoxDecoration(
            color: b.unlocked ? Colors.white : const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: b.unlocked ? const Color(0xFF4CAF50) : const Color(0xFFE0E0E0),
              width: 1.5,
            ),
            boxShadow: b.unlocked
                ? const [BoxShadow(color: Color(0x1A4CAF50), blurRadius: 8, offset: Offset(0, 3))]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      color: b.unlocked
                          ? const Color(0xFFE8F5E9)
                          : const Color(0xFFEEEEEE),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(b.emoji,
                          style: TextStyle(
                            fontSize: 28,
                            color: b.unlocked ? null : Colors.transparent,
                          )),
                    ),
                  ),
                  if (!b.unlocked)
                    const Icon(Icons.lock_rounded, size: 24, color: Color(0xFFBDBDBD)),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(b.name, textAlign: TextAlign.center,
                    maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter', fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: b.unlocked ? const Color(0xFF2D5236) : const Color(0xFF9E9E9E),
                    )),
              ),
              if (!b.unlocked) ...[
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: b.progress,
                      minHeight: 4,
                      backgroundColor: const Color(0xFFE0E0E0),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF66BB6A)),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text('${(b.progress * 100).round()}%',
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Color(0xFF9E9E9E))),
              ] else ...[
                const SizedBox(height: 4),
                const Text('✓ Đạt được', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 9,
                  fontWeight: FontWeight.w600, color: Color(0xFF4CAF50),
                )),
              ],
            ],
          ),
        ),
        );
      },
    );
  }
}

// ── Challenges Tab ────────────────────────────────────────────
class _ChallengesView extends StatelessWidget {
  static const List<_Challenge> _challenges = [
    _Challenge('🌿', '7 Ngày Thuần Chay', 'Ăn chay liên tiếp 7 ngày', 3, 7, Color(0xFF66BB6A), '+150 điểm'),
    _Challenge('🚴', 'Tour De Xanh', 'Đi xe đạp 50km trong tháng', 12, 50, Color(0xFF29B6F6), '+200 điểm'),
    _Challenge('♻️', 'Tháng Tái Chế', 'Tái chế 20 lần trong tháng', 8, 20, Color(0xFF7E57C2), '+100 điểm'),
    _Challenge('💧', 'Giảm 30% nước', 'Tiết kiệm 30% nước tháng này', 0, 30, Color(0xFF26C6DA), '+120 điểm'),
    _Challenge('🌱', 'Trồng cây cùng nhau', 'Tham gia trồng 1 cây với cộng đồng', 0, 1, Color(0xFF9CCC65), '+80 điểm'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      itemCount: _challenges.length,
      itemBuilder: (_, i) {
        final c = _challenges[i];
        final pct = (c.current / c.target).clamp(0.0, 1.0);
        return GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/challenge-detail'),
          child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE8F5E9), width: 1.2),
            boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 8, offset: Offset(0,2))],
          ),
          child: Row(children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                color: c.color.withAlpha(26),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: Text(c.emoji, style: const TextStyle(fontSize: 26))),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Expanded(child: Text(c.title, style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.w700, color: Color(0xFF2D5236),
                  ))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(c.reward, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 10,
                      fontWeight: FontWeight.w700, color: Color(0xFF386641),
                    )),
                  ),
                ]),
                const SizedBox(height: 2),
                Text(c.subtitle, style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                )),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: pct, minHeight: 6,
                        backgroundColor: const Color(0xFFF0F0F0),
                        valueColor: AlwaysStoppedAnimation<Color>(c.color),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${c.current}/${c.target}', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 11,
                    fontWeight: FontWeight.w600, color: c.color,
                  )),
                ]),
              ],
            )),
          ]),
          ),
        );
      },
    );
  }
}

class _Badge {
  final String emoji, name, desc;
  final bool unlocked;
  final double progress;
  const _Badge(this.emoji, this.name, this.desc, this.unlocked, this.progress);
}

class _Challenge {
  final String emoji, title, subtitle, reward;
  final int current, target;
  final Color color;
  const _Challenge(this.emoji, this.title, this.subtitle, this.current, this.target, this.color, this.reward);
}
