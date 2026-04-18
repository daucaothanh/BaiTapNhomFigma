import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Weekly / Monthly Report Screen (Screen 27)
// ============================================================

class WeeklyReportScreen extends StatefulWidget {
  const WeeklyReportScreen({super.key});
  @override
  State<WeeklyReportScreen> createState() => _WeeklyReportScreenState();
}

class _WeeklyReportScreenState extends State<WeeklyReportScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  late TabController _tab;
  int _weekOffset = 0; // 0 = this week

  @override
  void initState() { super.initState(); _tab = TabController(length: 2, vsync: this); }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  // Weekly data per day
  static const List<_Day> _days = [
    _Day('T2', 5.2, 6.5), _Day('T3', 4.8, 6.5), _Day('T4', 3.1, 6.5),
    _Day('T5', 6.2, 6.5), _Day('T6', 2.9, 6.5), _Day('T7', 7.4, 6.5),
    _Day('CN', 1.8, 6.5),
  ];

  double get _weeklyTotal => _days.fold(0.0, (s, d) => s + d.actual);
  double get _weeklyTarget => _days.fold(0.0, (s, d) => s + d.target);
  double get _savedVsAvg  => (_weeklyTarget - _weeklyTotal).clamp(0, 999);
  double get _maxBar => _days.map((d) => d.actual).reduce((a, b) => a > b ? a : b) * 1.2;

  static const List<_Category> _breakdown = [
    _Category('🚗', 'Giao thông', 12.4, Color(0xFFF57C00)),
    _Category('🍽', 'Ăn uống',   8.3,  Color(0xFF66BB6A)),
    _Category('⚡', 'Năng lượng', 5.9,  Color(0xFFFDD835)),
    _Category('♻️', 'Tái chế',   4.2,  Color(0xFF29B6F6)),
    _Category('🛒', 'Mua sắm',   1.6,  Color(0xFF7E57C2)),
  ];

  double get _totalBreakdown => _breakdown.fold(0.0, (s, c) => s + c.co2);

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
              const Text('Báo cáo', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.share_outlined, color: _primaryGreen, size: 22),
                onPressed: () {},
              ),
            ]),
          ),

          // Period nav
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              IconButton(
                icon: const Icon(Icons.chevron_left_rounded, color: _primaryGreen),
                onPressed: () => setState(() => _weekOffset--),
              ),
              Expanded(child: Text(
                _weekOffset == 0 ? 'Tuần này (14 – 20/04)' : 'Tuần trước (07 – 13/04)',
                textAlign: TextAlign.center,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.w700, color: _darkGreen),
              )),
              IconButton(
                icon: Icon(Icons.chevron_right_rounded,
                    color: _weekOffset == 0 ? const Color(0xFFCFCFCF) : _primaryGreen),
                onPressed: _weekOffset == 0 ? null : () => setState(() => _weekOffset++),
              ),
            ]),
          ),

          // Tabs
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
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
                tabs: const [Tab(text: 'CO₂ theo ngày'), Tab(text: 'Phân tích')],
              ),
            ),
          ),

          Expanded(child: TabBarView(
            controller: _tab,
            children: [_buildDailyTab(), _buildBreakdownTab()],
          )),
        ]),
      ),
    );
  }

  Widget _buildDailyTab() => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
    child: Column(children: [
      // Summary cards
      Row(children: [
        _summaryCard('📉', '${_weeklyTotal.toStringAsFixed(1)} kg', 'Tổng tuần',
            const Color(0xFFE3F2FD), const Color(0xFF1976D2)),
        const SizedBox(width: 12),
        _summaryCard('💚', '${_savedVsAvg.toStringAsFixed(1)} kg', 'Tiết kiệm được',
            const Color(0xFFE8F5E9), _primaryGreen),
      ]),
      const SizedBox(height: 20),

      // Bar chart
      Container(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
        decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Text('Biểu đồ CO₂ theo ngày', style: TextStyle(
                fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            Row(children: [
              Container(width: 10, height: 10, decoration: BoxDecoration(
                  color: _primaryGreen, borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 4),
              const Text('Thực tế', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 10, color: Color(0xFF9E9E9E))),
              const SizedBox(width: 8),
              Container(width: 10, height: 10, decoration: BoxDecoration(
                  color: const Color(0xFFFFCDD2), borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 4),
              const Text('Mục tiêu', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 10, color: Color(0xFF9E9E9E))),
            ]),
          ]),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _days.map((d) {
                final barH = (d.actual / _maxBar) * 140;
                final targetH = (d.target / _maxBar) * 140;
                final isGood = d.actual <= d.target;
                return Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('${d.actual}', style: TextStyle(fontFamily: 'Inter', fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: isGood ? _primaryGreen : const Color(0xFFE53935))),
                    const SizedBox(height: 2),
                    Stack(alignment: Alignment.bottomCenter, children: [
                      // Target line
                      Container(height: targetH, width: 28,
                          decoration: BoxDecoration(
                              color: const Color(0xFFFFCDD2),
                              borderRadius: BorderRadius.circular(6))),
                      // Actual bar
                      Container(height: barH, width: 20,
                          decoration: BoxDecoration(
                              color: isGood ? _primaryGreen : const Color(0xFFE53935),
                              borderRadius: BorderRadius.circular(5))),
                    ]),
                    const SizedBox(height: 6),
                    Text(d.label, style: const TextStyle(fontFamily: 'Inter',
                        fontSize: 10, color: Color(0xFF9E9E9E))),
                  ],
                ));
              }).toList(),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 16),

      // Streak & Highlights
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Điểm nổi bật', style: TextStyle(fontFamily: 'Inter',
              fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
          const SizedBox(height: 12),
          _highlight('🏆', 'Ngày tốt nhất', 'Chủ nhật – chỉ 1.8 kg CO₂'),
          _highlight('⚠️', 'Ngày cần cải thiện', 'Thứ 7 – 7.4 kg CO₂ (vượt mục tiêu)'),
          _highlight('🔥', 'Chuỗi ngày xanh', '4 ngày liên tiếp dưới mục tiêu'),
          _highlight('🌱', 'Hành động nhiều nhất', 'Đi xe đạp – 5 lần trong tuần'),
        ]),
      ),
    ]),
  );

  Widget _buildBreakdownTab() => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Donut-like visual
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Phân tích theo danh mục', style: TextStyle(fontFamily: 'Inter',
              fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
          const SizedBox(height: 14),
          ..._breakdown.map((c) {
            final pct = c.co2 / _totalBreakdown;
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(children: [
                Row(children: [
                  Text(c.emoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Expanded(child: Text(c.name, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen))),
                  Text('${c.co2} kg', style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 12, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const SizedBox(width: 8),
                  Text('${(pct * 100).round()}%', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 12, fontWeight: FontWeight.w500, color: c.color)),
                ]),
                const SizedBox(height: 6),
                ClipRRect(borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(value: pct, minHeight: 8,
                      backgroundColor: const Color(0xFFF0F0F0),
                      valueColor: AlwaysStoppedAnimation<Color>(c.color))),
              ]),
            );
          }),
        ]),
      ),
      const SizedBox(height: 16),

      // Tips from data
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
              begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('💡 Gợi ý từ dữ liệu của bạn', style: TextStyle(fontFamily: 'Inter',
              fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
          SizedBox(height: 10),
          Text('• Giao thông chiếm 39% — thử đi xe buýt 2 ngày/tuần\n'
              '• Thứ 7 vượt mục tiêu — hạn chế mua sắm cuối tuần\n'
              '• Chủ nhật tốt nhất — duy trì thói quen đó!',
              style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                  color: Colors.white, height: 1.6)),
        ]),
      ),
    ]),
  );

  Widget _summaryCard(String emoji, String val, String label, Color bg, Color textColor) =>
      Expanded(child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(val, style: TextStyle(fontFamily: 'Inter', fontSize: 16,
                fontWeight: FontWeight.w900, color: textColor)),
            Text(label, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 10, color: Color(0xFF9E9E9E))),
          ]),
        ]),
      ));

  Widget _highlight(String emoji, String title, String sub) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(emoji, style: const TextStyle(fontSize: 18)),
      const SizedBox(width: 10),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontFamily: 'Inter',
            fontSize: 12, fontWeight: FontWeight.w700, color: _darkGreen)),
        Text(sub, style: const TextStyle(fontFamily: 'Inter',
            fontSize: 11, color: Color(0xFF9E9E9E))),
      ]),
    ]),
  );
}

class _Day { final String label; final double actual, target;
  const _Day(this.label, this.actual, this.target); }
class _Category { final String emoji, name; final double co2; final Color color;
  const _Category(this.emoji, this.name, this.co2, this.color); }
