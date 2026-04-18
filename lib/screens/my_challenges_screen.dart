import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – My Challenges Screen (Screen 69)
// ============================================================

class MyChallengesScreen extends StatefulWidget {
  const MyChallengesScreen({super.key});
  @override
  State<MyChallengesScreen> createState() => _MyChallengesScreenState();
}

class _MyChallengesScreenState extends State<MyChallengesScreen>
    with SingleTickerProviderStateMixin {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  late TabController _tab;

  static const _active = [
    _MyC('🌿', '7 Ngày Thuần Chay', 'Còn 4 ngày', 3, 7, Color(0xFF66BB6A), '+150 điểm'),
    _MyC('🚴', 'Tour De Xanh', 'Còn 18 ngày', 12, 50, Color(0xFF29B6F6), '+200 điểm'),
    _MyC('♻️', 'Tháng Tái Chế', 'Còn 12 ngày', 8, 20, Color(0xFF7E57C2), '+100 điểm'),
  ];

  static const _completed = [
    _MyC('🌱', 'Người mới xanh', 'Hoàn thành 01/04', 1, 1, Color(0xFF4CAF50), '+50 điểm'),
    _MyC('💡', 'Tiết kiệm điện tuần 1', 'Hoàn thành 07/04', 7, 7, Color(0xFFFDD835), '+80 điểm'),
    _MyC('🚶', '7 ngày đi bộ', 'Hoàn thành 14/04', 7, 7, Color(0xFF9CCC65), '+60 điểm'),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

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
        title: const Text('Thử thách của tôi', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).pushNamed('/challenge-list'),
            icon: const Icon(Icons.add_rounded, color: _green, size: 18),
            label: const Text('Thêm', style: TextStyle(
              fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _green,
            )),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: Container(
            height: 44,
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            decoration: BoxDecoration(
              color: const Color(0xFFDCEDC8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tab,
              indicator: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(8)),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: _dark,
              labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600),
              tabs: [
                Tab(text: 'Đang tham gia (${_active.length})'),
                Tab(text: 'Đã hoàn thành (${_completed.length})'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          _buildList(_active, true),
          _buildList(_completed, false),
        ],
      ),
    );
  }

  Widget _buildList(List<_MyC> items, bool isActive) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final c = items[i];
        final pct = (c.current / c.target).clamp(0.0, 1.0);
        return GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/challenge-detail'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
              border: isActive
                  ? Border.all(color: c.color.withAlpha(77), width: 1)
                  : Border.all(color: const Color(0xFFE8F5E9), width: 1),
            ),
            child: Column(children: [
              Row(children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: c.color.withAlpha(26),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(child: Text(c.emoji, style: const TextStyle(fontSize: 26))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.name, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
                      fontWeight: FontWeight.w700, color: _dark)),
                  const SizedBox(height: 2),
                  Row(children: [
                    Icon(isActive ? Icons.timer_outlined : Icons.check_circle_rounded,
                        size: 12, color: isActive ? c.color : _green),
                    const SizedBox(width: 4),
                    Text(c.timeLeft, style: TextStyle(
                      fontFamily: 'Inter', fontSize: 11,
                      color: isActive ? c.color : _green,
                      fontWeight: FontWeight.w600,
                    )),
                  ]),
                ])),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isActive ? c.color.withAlpha(26) : const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(c.reward, style: TextStyle(
                    fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w700,
                    color: isActive ? c.color : _green,
                  )),
                ),
              ]),
              if (isActive) ...[
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: pct, minHeight: 8,
                      backgroundColor: const Color(0xFFF0F0F0),
                      valueColor: AlwaysStoppedAnimation<Color>(c.color),
                    ),
                  )),
                  const SizedBox(width: 10),
                  Text('${c.current}/${c.target}', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w700, color: c.color,
                  )),
                ]),
              ] else ...[
                const SizedBox(height: 10),
                Row(children: [
                  const Icon(Icons.emoji_events_rounded, size: 16, color: Color(0xFFFFD700)),
                  const SizedBox(width: 6),
                  const Text('Hoàn thành xuất sắc! Điểm đã được cộng vào tài khoản',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: _green)),
                ]),
              ],
            ]),
          ),
        );
      },
    );
  }
}

class _MyC {
  final String emoji, name, timeLeft, reward;
  final int current, target;
  final Color color;
  const _MyC(this.emoji, this.name, this.timeLeft, this.current, this.target, this.color, this.reward);
}
