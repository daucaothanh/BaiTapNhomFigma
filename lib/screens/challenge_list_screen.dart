import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Challenge List Screen (Screen 51)
// ============================================================

class ChallengeListScreen extends StatefulWidget {
  const ChallengeListScreen({super.key});
  @override
  State<ChallengeListScreen> createState() => _ChallengeListScreenState();
}

class _ChallengeListScreenState extends State<ChallengeListScreen>
    with SingleTickerProviderStateMixin {
  static const _green = Color(0xFF386641);
  static const _dark = Color(0xFF2D5236);
  late TabController _tab;

  static const _categories = ['Tất cả', 'Đang hot', 'Mới', 'Dễ', 'Khó'];
  int _selCat = 0;

  static const _challenges = [
    _CItem('🌱', '30 Ngày Xanh', 'Sống xanh mỗi ngày trong 1 tháng', 2340, 30,
        8, Color(0xFF66BB6A)),
    _CItem('🚴', 'Tour De Xanh', 'Đạp xe 100km trong tháng', 1850, 45, 12,
        Color(0xFF29B6F6)),
    _CItem('🥗', 'Tuần Thuần Chay', 'Ăn chay 7 ngày liên tiếp', 3120, 10, 3,
        Color(0xFF9CCC65)),
    _CItem('♻️', 'Tháng Tái Chế', 'Tái chế 30 lần trong tháng', 980, 20, 6,
        Color(0xFF7E57C2)),
    _CItem('💧', 'Chiến Binh Nước', 'Giảm 30% lượng nước dùng', 560, 25, 9,
        Color(0xFF26C6DA)),
    _CItem('🌳', 'Phủ Xanh Thành Phố', 'Trồng 5 cây xanh trong năm', 1240, 5, 2,
        Color(0xFF4CAF50)),
    _CItem('⚡', 'Tiết Kiệm Điện', 'Giảm 20% điện tiêu thụ', 750, 15, 5,
        Color(0xFFFDD835)),
    _CItem('🏃', '10K Bộ Xanh', 'Đi bộ 10km mỗi tuần trong 1 tháng', 1680, 40,
        11, Color(0xFFFF7043)),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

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
        title: const Text('Thử thách',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: _dark,
            )),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: _green),
            onPressed: () => Navigator.of(context).pushNamed('/search'),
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
              indicator: BoxDecoration(
                  color: _green, borderRadius: BorderRadius.circular(8)),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: _dark,
              labelStyle: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w600),
              tabs: _categories.map((c) => Tab(text: c)).toList(),
              onTap: (i) => setState(() => _selCat = i),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _challenges.length,
        itemBuilder: (_, i) {
          final c = _challenges[i];
          return GestureDetector(
            onTap: () => Navigator.of(context).pushNamed('/challenge-detail'),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Color(0x0A000000), blurRadius: 8)
                ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: c.color,
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: c.color.withAlpha(26),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                            child: Text(c.emoji,
                                style: const TextStyle(fontSize: 28))),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.name,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _dark,
                              )),
                          const SizedBox(height: 3),
                          Text(c.desc,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                color: Color(0xFF9E9E9E),
                              )),
                          const SizedBox(height: 10),
                          Row(children: [
                            Icon(Icons.people_outline,
                                size: 13, color: c.color),
                            const SizedBox(width: 4),
                            Text('${c.participants} người',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  color: c.color,
                                  fontWeight: FontWeight.w600,
                                )),
                            const SizedBox(width: 12),
                            Icon(Icons.timer_outlined,
                                size: 13, color: c.color),
                            const SizedBox(width: 4),
                            Text('${c.days} ngày',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  color: c.color,
                                  fontWeight: FontWeight.w600,
                                )),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: c.color.withAlpha(26),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text('+${c.points} điểm',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: c.color,
                                  )),
                            ),
                          ]),
                        ],
                      )),
                    ]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CItem {
  final String emoji, name, desc;
  final int participants, days, points;
  final Color color;
  const _CItem(this.emoji, this.name, this.desc, this.participants, this.days,
      this.points, this.color);
}
