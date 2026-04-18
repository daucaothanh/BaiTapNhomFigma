import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Leaderboard Detail Screen (Screen 30)
// Bảng xếp hạng toàn quốc chi tiết
// ============================================================

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  late TabController _tab;
  int _periodIdx = 0;
  static const List<String> _periods = ['Tuần này', 'Tháng này', 'Tất cả'];

  @override
  void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  static const List<_Leader> _global = [
    _Leader('Phương Linh',  '🌟', 4820, 1,  'Hà Nội',      '+120'),
    _Leader('Minh Khoa',    '🚴', 4215, 2,  'HCM',         '+85'),
    _Leader('Hương Giang',  '🥗', 3890, 3,  'HCM',         '+62'),
    _Leader('Văn An (Bạn)', '🌱', 2500, 4,  'Hà Nội',      '+48'),
    _Leader('Tuấn Anh',     '♻️', 2310, 5,  'Đà Nẵng',     '+31'),
    _Leader('Lan Anh',      '🌳', 1950, 6,  'Hà Nội',      '+25'),
    _Leader('Nam Hải',      '💧', 1720, 7,  'Hải Phòng',   '+18'),
    _Leader('Thu Hà',       '🌿', 1560, 8,  'Cần Thơ',     '+12'),
    _Leader('Quang Minh',   '🌍', 1320, 9,  'Huế',         '+9'),
    _Leader('Bảo Ngọc',     '🌈', 1100, 10, 'Nha Trang',   '+7'),
  ];

  static const List<_Leader> _friends = [
    _Leader('Phương Linh',  '🌟', 4820, 1, 'Hà Nội',    '+120'),
    _Leader('Hương Giang',  '🥗', 3890, 2, 'HCM',       '+62'),
    _Leader('Văn An (Bạn)', '🌱', 2500, 3, 'Hà Nội',    '+48'),
    _Leader('Lan Anh',      '🌳', 1950, 4, 'Hà Nội',    '+25'),
    _Leader('Nam Hải',      '💧', 1720, 5, 'Hải Phòng', '+18'),
  ];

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
              const Text('🏆 Bảng xếp hạng', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          ),

          // Period selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_periods.length, (i) => GestureDetector(
                onTap: () => setState(() => _periodIdx = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: _periodIdx == i ? _primaryGreen : _white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _periodIdx == i ? _primaryGreen : const Color(0xFFE0E0E0)),
                  ),
                  child: Text(_periods[i], style: TextStyle(fontFamily: 'Inter',
                      fontSize: 12, fontWeight: FontWeight.w600,
                      color: _periodIdx == i ? Colors.white : const Color(0xFF555555))),
                ),
              )),
            ),
          ),

          // Tabs
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Container(
              height: 40,
              decoration: BoxDecoration(color: const Color(0xFFDCEDC8),
                  borderRadius: BorderRadius.circular(10)),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(color: _primaryGreen,
                    borderRadius: BorderRadius.circular(8)),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: _darkGreen,
                labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                    fontWeight: FontWeight.w700),
                tabs: const [Tab(text: 'Toàn quốc'), Tab(text: 'Bạn bè'), Tab(text: 'Thánh phố')],
              ),
            ),
          ),

          Expanded(child: TabBarView(
            controller: _tab,
            children: [
              _buildList(_global),
              _buildList(_friends),
              _buildList(_global.take(5).toList()),
            ],
          )),
        ]),
      ),
    );
  }

  Widget _buildList(List<_Leader> leaders) => CustomScrollView(
    slivers: [
      // Podium top 3
      SliverToBoxAdapter(child: _buildPodium(leaders.take(3).toList())),

      // My rank highlight
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _primaryGreen, width: 1.5),
          ),
          child: Row(children: [
            const Text('📍 Vị trí của bạn', style: TextStyle(fontFamily: 'Inter',
                fontSize: 12, fontWeight: FontWeight.w600, color: _primaryGreen)),
            const Spacer(),
            Text('#4 · 2,500 điểm', style: const TextStyle(fontFamily: 'Inter',
                fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const SizedBox(width: 8),
            const Text('↑ 2 bậc', style: TextStyle(fontFamily: 'Inter',
                fontSize: 11, color: Color(0xFF4CAF50), fontWeight: FontWeight.w600)),
          ]),
        ),
      )),

      // Full list
      SliverList(
        delegate: SliverChildBuilderDelegate(
          (_, i) {
            final l = leaders[i];
            final isMe = l.name.contains('Bạn');
            return Container(
              margin: EdgeInsets.fromLTRB(20, i == 0 ? 12 : 8, 20, 0),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isMe ? const Color(0xFFF0FFF0) : _white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isMe ? _primaryGreen : const Color(0xFFF0F0F0),
                  width: isMe ? 1.5 : 1,
                ),
                boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 6)],
              ),
              child: Row(children: [
                // Rank
                SizedBox(width: 32, child: _rankBadge(l.rank)),
                const SizedBox(width: 10),
                // Avatar
                Container(width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
                    border: isMe ? Border.all(color: _primaryGreen, width: 2) : null,
                  ),
                  child: Center(child: Text(l.emoji, style: const TextStyle(fontSize: 20)))),
                const SizedBox(width: 10),
                // Name & city
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.name, style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                      fontWeight: isMe ? FontWeight.w800 : FontWeight.w600,
                      color: isMe ? _darkGreen : const Color(0xFF3D3D3D))),
                  Text(l.city, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 11, color: Color(0xFF9E9E9E))),
                ])),
                // Points & change
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('${l.points.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',')} đ',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                          fontWeight: FontWeight.w700, color: _primaryGreen)),
                  Text('+${l.weeklyChange} tuần này',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                          color: Color(0xFF9E9E9E))),
                ]),
              ]),
            );
          },
          childCount: leaders.length,
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ],
  );

  Widget _buildPodium(List<_Leader> top3) {
    if (top3.length < 3) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
            begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _podiumItem(top3[1], 80),
          const SizedBox(width: 10),
          _podiumItem(top3[0], 104),
          const SizedBox(width: 10),
          _podiumItem(top3[2], 64),
        ],
      ),
    );
  }

  Widget _podiumItem(_Leader l, double h) => Column(children: [
    Text(l.emoji, style: const TextStyle(fontSize: 26)),
    const SizedBox(height: 2),
    Text(l.name.split(' ').first, style: const TextStyle(fontFamily: 'Inter',
        fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
    Text('${l.points.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',')}',
        style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Colors.white70)),
    const SizedBox(height: 4),
    Container(width: 60, height: h, alignment: Alignment.center,
        decoration: BoxDecoration(color: Colors.white.withAlpha(38),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8))),
        child: Text('#${l.rank}', style: const TextStyle(fontFamily: 'Inter',
            fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white))),
  ]);

  Widget _rankBadge(int rank) {
    if (rank == 1) return const Text('🥇', style: TextStyle(fontSize: 22));
    if (rank == 2) return const Text('🥈', style: TextStyle(fontSize: 22));
    if (rank == 3) return const Text('🥉', style: TextStyle(fontSize: 22));
    return Text('#$rank', style: const TextStyle(fontFamily: 'Inter',
        fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF9E9E9E)));
  }
}

class _Leader {
  final String name, emoji, city, weeklyChange;
  final int points, rank;
  const _Leader(this.name, this.emoji, this.points, this.rank, this.city, this.weeklyChange);
}
