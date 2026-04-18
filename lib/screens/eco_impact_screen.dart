import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Eco Impact Screen (Screen 70)
// ============================================================

class EcoImpactScreen extends StatelessWidget {
  const EcoImpactScreen({super.key});

  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  static const _impacts = [
    _Impact('🌳', 'Cây đã cứu', '23', 'tương đương', 'Bằng cách giảm 460kg CO₂ trong năm', Color(0xFF4CAF50)),
    _Impact('💧', 'Nước tiết kiệm', '2,400 L', 'trong tháng', '80% so với người dùng bình thường', Color(0xFF29B6F6)),
    _Impact('⚡', 'Điện tiết kiệm', '48 kWh', 'trong tháng', 'Đủ để sạc điện thoại 800 lần', Color(0xFFFDD835)),
    _Impact('🚗', 'Km không dùng xe', '180 km', 'trong tháng', 'Đi bộ & xe đạp thay thế ô tô', Color(0xFFF57C00)),
  ];

  static const _milestones = [
    _Mile('🌱', 'Bắt đầu hành trình', 'Tháng 1/2025', true),
    _Mile('🥗', 'Tuần thuần chay đầu tiên', 'Tháng 2/2025', true),
    _Mile('🏆', 'Đạt 1,000 EcoPoints', 'Tháng 3/2025', true),
    _Mile('🌳', 'Đóng góp trồng cây đầu tiên', 'Tháng 4/2025', true),
    _Mile('🔥', 'Streak 30 ngày', 'Đang tiến hành...', false),
    _Mile('🌍', 'Giảm 1000kg CO₂', 'Chưa đạt', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: _dark,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: const Text('Tác động của tôi', style: TextStyle(
              fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white,
            )),
            actions: [
              IconButton(
                icon: const Icon(Icons.share_outlined, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 40),
                      Text('🌍', style: TextStyle(fontSize: 48)),
                      SizedBox(height: 8),
                      Text('Bạn đang tạo ra sự thay đổi!', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14, color: Colors.white70,
                      )),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Overall score
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10)],
                    ),
                    child: Column(children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                        _ScoreCol('A+', 'Eco-Score tổng', const Color(0xFF4CAF50)),
                        Container(width: 1, height: 44, color: const Color(0xFFE0E0E0)),
                        _ScoreCol('460 kg', 'CO₂ đã giảm', _green),
                        Container(width: 1, height: 44, color: const Color(0xFFE0E0E0)),
                        _ScoreCol('Top 5%', 'Xếp hạng', const Color(0xFFFFD700)),
                      ]),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: 0.74, minHeight: 12,
                          backgroundColor: const Color(0xFFF0F0F0),
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Eco-Score: 74/100', style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                              fontWeight: FontWeight.w700, color: _green)),
                          Text('Cần 26 điểm để đạt S-rank', style: TextStyle(fontFamily: 'Inter',
                              fontSize: 11, color: Color(0xFF9E9E9E))),
                        ],
                      ),
                    ]),
                  ),

                  const SizedBox(height: 20),
                  const Text('Tác động thực tế', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  const SizedBox(height: 12),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12, mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                    children: _impacts.map((imp) => Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: imp.color.withAlpha(77)),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(imp.emoji, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 6),
                        Text(imp.value, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 20, fontWeight: FontWeight.w900, color: imp.color,
                        )),
                        Text(imp.period, style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                            color: Color(0xFF9E9E9E))),
                        const Spacer(),
                        Text(imp.desc, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                                color: Color(0xFF666666))),
                      ]),
                    )).toList(),
                  ),

                  const SizedBox(height: 20),
                  const Text('Hành trình xanh', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: _milestones.asMap().entries.map((e) {
                        final i = e.key;
                        final m = e.value;
                        final isLast = i == _milestones.length - 1;
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(children: [
                              Container(
                                width: 36, height: 36,
                                decoration: BoxDecoration(
                                  color: m.done ? const Color(0xFFE8F5E9) : const Color(0xFFF5F5F5),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: m.done ? _green : const Color(0xFFE0E0E0),
                                    width: 1.5,
                                  ),
                                ),
                                child: Center(child: Text(m.done ? m.emoji : '○',
                                    style: TextStyle(fontSize: m.done ? 18 : 14))),
                              ),
                              if (!isLast)
                                Container(
                                  width: 2, height: 32,
                                  color: m.done ? const Color(0xFF4CAF50) : const Color(0xFFE0E0E0),
                                ),
                            ]),
                            const SizedBox(width: 12),
                            Expanded(child: Padding(
                              padding: EdgeInsets.only(top: 6, bottom: isLast ? 0 : 32),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(m.title, style: TextStyle(
                                  fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                                  color: m.done ? _dark : const Color(0xFF9E9E9E),
                                )),
                                Text(m.date, style: TextStyle(
                                  fontFamily: 'Inter', fontSize: 11,
                                  color: m.done ? _green : const Color(0xFFBDBDBD),
                                )),
                              ]),
                            )),
                          ],
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity, height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pushNamed('/monthly-report'),
                      icon: const Icon(Icons.bar_chart_rounded),
                      label: const Text('Xem báo cáo chi tiết'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _ScoreCol(String val, String label, Color color) => Column(children: [
  Text(val, style: TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w900, color: color)),
  Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Color(0xFF9E9E9E))),
]);

class _Impact {
  final String emoji, label, value, period, desc;
  final Color color;
  const _Impact(this.emoji, this.label, this.value, this.period, this.desc, this.color);
}

class _Mile {
  final String emoji, title, date;
  final bool done;
  const _Mile(this.emoji, this.title, this.date, this.done);
}
