import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Goal Progress Detail Screen (Screen 35)
// ============================================================

class GoalProgressScreen extends StatelessWidget {
  const GoalProgressScreen({super.key});

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  static const List<_GoalDetail> _goals = [
    _GoalDetail('🚴', 'Di chuyển xanh', 'Đi xe đạp/xe buýt thay ô tô cá nhân',
        72, 100, Color(0xFF29B6F6), [
      _SubGoal('Đi xe đạp', 12, 20, '🚴'),
      _SubGoal('Đi xe buýt', 8, 10, '🚌'),
      _SubGoal('Đi bộ', 3, 5, '🚶'),
    ]),
    _GoalDetail('🥗', 'Ăn uống bền vững', 'Ăn chay ít nhất 3 ngày/tuần',
        43, 100, Color(0xFF66BB6A), [
      _SubGoal('Bữa ăn chay', 3, 7, '🥗'),
      _SubGoal('Không đồ ăn nhanh', 5, 7, '🥦'),
      _SubGoal('Thực phẩm địa phương', 4, 7, '🌽'),
    ]),
    _GoalDetail('♻️', 'Phân loại rác', 'Phân loại rác đúng cách mỗi ngày',
        60, 100, Color(0xFF7E57C2), [
      _SubGoal('Rác hữu cơ', 18, 30, '🍃'),
      _SubGoal('Rác tái chế', 12, 20, '📦'),
      _SubGoal('Rác thải nguy hại', 3, 5, '⚠️'),
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: CustomScrollView(slivers: [
          // Header
          SliverToBoxAdapter(child: Padding(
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
              const Text('Tiến độ mục tiêu', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          )),

          // Overall summary
          SliverToBoxAdapter(child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Tổng tiến độ tuần này', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w500)),
                const SizedBox(height: 6),
                Row(children: [
                  const Text('58%', style: TextStyle(fontFamily: 'Inter', fontSize: 40,
                      fontWeight: FontWeight.w900, color: Colors.white, height: 1)),
                  const Spacer(),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    const Text('3 mục tiêu', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 13, color: Colors.white70)),
                    const Text('đang thực hiện', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 11, color: Colors.white60)),
                  ]),
                ]),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: const LinearProgressIndicator(value: 0.58, minHeight: 10,
                      backgroundColor: Colors.white24,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                ),
                const SizedBox(height: 8),
                const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Tuần 14/04 – 20/04', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 11, color: Colors.white60)),
                  Text('↑ 12% so với tuần trước', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600)),
                ]),
              ]),
            ),
          )),

          // Goal cards
          SliverList(delegate: SliverChildBuilderDelegate(
            (_, i) {
              final g = _goals[i];
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Container(
                  decoration: BoxDecoration(color: _white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Container(width: 44, height: 44,
                            decoration: BoxDecoration(color: g.color.withAlpha(26),
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(child: Text(g.emoji,
                                style: const TextStyle(fontSize: 22)))),
                          const SizedBox(width: 12),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(g.name, style: const TextStyle(fontFamily: 'Inter',
                                fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen)),
                            Text(g.desc, style: const TextStyle(fontFamily: 'Inter',
                                fontSize: 11, color: Color(0xFF9E9E9E))),
                          ])),
                          Text('${g.progress}%', style: TextStyle(fontFamily: 'Inter',
                              fontSize: 18, fontWeight: FontWeight.w900, color: g.color)),
                        ]),
                        const SizedBox(height: 12),
                        ClipRRect(borderRadius: BorderRadius.circular(5),
                          child: LinearProgressIndicator(
                            value: g.progress / 100, minHeight: 8,
                            backgroundColor: const Color(0xFFF0F0F0),
                            valueColor: AlwaysStoppedAnimation<Color>(g.color),
                          )),
                      ]),
                    ),
                    const Divider(color: Color(0xFFF5F5F5), height: 1),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      child: Column(children: g.subs.map((s) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(children: [
                          Text(s.emoji, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [
                              Text(s.name, style: const TextStyle(fontFamily: 'Inter',
                                  fontSize: 12, fontWeight: FontWeight.w600, color: _darkGreen)),
                              const Spacer(),
                              Text('${s.done}/${s.target}', style: TextStyle(fontFamily: 'Inter',
                                  fontSize: 12, fontWeight: FontWeight.w700, color: g.color)),
                            ]),
                            const SizedBox(height: 4),
                            ClipRRect(borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: s.done / s.target, minHeight: 5,
                                backgroundColor: const Color(0xFFF0F0F0),
                                valueColor: AlwaysStoppedAnimation<Color>(g.color),
                              )),
                          ])),
                        ]),
                      )).toList()),
                    ),
                  ]),
                ),
              );
            },
            childCount: _goals.length,
          )),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ]),
      ),
    );
  }
}

class _GoalDetail {
  final String emoji, name, desc;
  final int progress, target;
  final Color color;
  final List<_SubGoal> subs;
  const _GoalDetail(this.emoji, this.name, this.desc, this.progress, this.target, this.color, this.subs);
}

class _SubGoal {
  final String name, emoji;
  final int done, target;
  const _SubGoal(this.name, this.done, this.target, this.emoji);
}
