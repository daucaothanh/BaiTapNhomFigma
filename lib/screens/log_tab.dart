import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Log Tab (Screen 13)
// Ghi nhật ký hành động xanh – So sánh CO₂
// ============================================================

class LogTab extends StatefulWidget {
  const LogTab({super.key});
  @override
  State<LogTab> createState() => _LogTabState();
}

class _LogTabState extends State<LogTab> with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  late TabController _tabCtrl;
  int _selectedPeriod = 1; // 0=Tuần, 1=Tháng, 2=Năm

  static const _periods = ['Tuần', 'Tháng', 'Năm'];

  // Monthly data for bar chart
  static const List<double> _monthBars = [420, 380, 460, 320, 510, 280, 350, 410, 390, 330, 280, 412];
  static const List<String> _monthLabels = ['T1','T2','T3','T4','T5','T6','T7','T8','T9','T10','T11','T12'];

  // Category breakdown
  static const List<_CatData> _cats = [
    _CatData('🚗 Giao thông', 0.38, Color(0xFFF57C00)),
    _CatData('🍽 Ăn uống',    0.29, Color(0xFF66BB6A)),
    _CatData('🛒 Mua sắm',    0.20, Color(0xFF29B6F6)),
    _CatData('🏠 Nhà cửa',    0.13, Color(0xFF7E57C2)),
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // ── Header ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nhật ký xanh', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 22,
                        fontWeight: FontWeight.w800, color: _darkGreen,
                      )),
                      SizedBox(height: 2),
                      Text('Theo dõi hành động của bạn', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 13, color: Color(0xFF7BAD7B),
                      )),
                    ],
                  ),
                  const Spacer(),
                  // Add action button
                  GestureDetector(
                    onTap: () => _showAddActionSheet(context),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: _primaryGreen,
                        shape: BoxShape.circle,
                        boxShadow: const [BoxShadow(color: Color(0x30386641), blurRadius: 10, offset: Offset(0,4))],
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Period selector ──────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCEDC8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: List.generate(_periods.length, (i) {
                    final active = i == _selectedPeriod;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedPeriod = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: active ? _primaryGreen : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(_periods[i], style: TextStyle(
                            fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600,
                            color: active ? Colors.white : _darkGreen,
                          )),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/weekly-report'),
                child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Color(0x40386641), blurRadius: 16, offset: Offset(0,6))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tháng 4/2025', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13,
                      color: Colors.white70, fontWeight: FontWeight.w500,
                    )),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('412', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 44, fontWeight: FontWeight.w900,
                              color: Colors.white, height: 1,
                            )),
                            Text('kg CO₂', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 14,
                              color: Colors.white70, fontWeight: FontWeight.w500,
                            )),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(51),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(children: [
                                Icon(Icons.trending_down, color: Color(0xFF69F0AE), size: 16),
                                SizedBox(width: 4),
                                Text('-15%', style: TextStyle(
                                  fontFamily: 'Inter', fontSize: 14,
                                  fontWeight: FontWeight.w700, color: Color(0xFF69F0AE),
                                )),
                              ]),
                            ),
                            const SizedBox(height: 4),
                            const Text('so với tháng trước', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                            )),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                ),
              ),
            ),
          ),

          // ── Bar Chart ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0D000000), blurRadius: 10)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Biểu đồ CO₂ theo tháng', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen,
                    )),
                    const SizedBox(height: 4),
                    const Text('kg/tháng trong năm 2025', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E),
                    )),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 120,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(12, (i) {
                          final isActive = i == 3; // Tháng 4
                          final maxVal = _monthBars.reduce((a, b) => a > b ? a : b);
                          final h = (_monthBars[i] / maxVal) * 90;
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (isActive)
                                Text('${_monthBars[i].round()}',
                                    style: const TextStyle(fontFamily: 'Inter', fontSize: 8, color: _primaryGreen)),
                              const SizedBox(height: 3),
                              Container(
                                width: 18, height: h,
                                decoration: BoxDecoration(
                                  color: isActive ? _primaryGreen : const Color(0xFFC8E6C9),
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(_monthLabels[i], style: TextStyle(
                                fontFamily: 'Inter', fontSize: 9,
                                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                                color: isActive ? _primaryGreen : const Color(0xFF9E9E9E),
                              )),
                            ],
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Category Breakdown ───────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0D000000), blurRadius: 10)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Phân tích theo danh mục', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen,
                    )),
                    const SizedBox(height: 16),
                    ..._cats.map((c) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        children: [
                          Row(children: [
                            Text(c.label, style: const TextStyle(
                              fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w500,
                              color: Color(0xFF3D3D3D),
                            )),
                            const Spacer(),
                            Text('${(c.ratio * 412).round()} kg',
                                style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                                    fontWeight: FontWeight.w700, color: c.color)),
                            const SizedBox(width: 6),
                            Text('${(c.ratio * 100).round()}%',
                                style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                                    color: Color(0xFF9E9E9E))),
                          ]),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: c.ratio,
                              minHeight: 8,
                              backgroundColor: const Color(0xFFF0F0F0),
                              valueColor: AlwaysStoppedAnimation<Color>(c.color),
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ),

          // ── Recent Logs ──────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Hoạt động gần đây', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen,
                  )),
                  const SizedBox(height: 10),
                  ..._recentLogs.map((log) => GestureDetector(
                    onTap: () => Navigator.of(context).pushNamed('/log-detail'),
                    child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: _white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE8F5E9), width: 1.2),
                      boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)],
                    ),
                    child: Row(children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: log.color.withAlpha(26),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(child: Text(log.emoji, style: const TextStyle(fontSize: 22))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(log.title, style: const TextStyle(
                            fontFamily: 'Inter', fontSize: 13,
                            fontWeight: FontWeight.w600, color: Color(0xFF3D3D3D),
                          )),
                          Text(log.time, style: const TextStyle(
                            fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                          )),
                        ],
                      )),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: log.isPositive ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          log.isPositive ? '-${log.co2}kg' : '+${log.co2}kg',
                          style: TextStyle(
                            fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w700,
                            color: log.isPositive ? _primaryGreen : const Color(0xFFF57C00),
                          ),
                        ),
                      ),
                    ]),
                    ),
                  )),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  void _showAddActionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4,
                decoration: BoxDecoration(color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            const Text('Thêm hành động', style: TextStyle(
              fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF2D5236),
            )),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 4, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12, crossAxisSpacing: 12,
              children: const [
                _QuickAction('🚴', 'Đi xe đạp'),
                _QuickAction('🥗', 'Ăn chay'),
                _QuickAction('♻️', 'Tái chế'),
                _QuickAction('💡', 'Tắt đèn'),
                _QuickAction('🚌', 'Xe buýt'),
                _QuickAction('🌱', 'Trồng cây'),
                _QuickAction('💧', 'Tiết kiệm nước'),
                _QuickAction('🛍️', 'Túi vải'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Quick Action chip ─────────────────────────────────────────
class _QuickAction extends StatelessWidget {
  final String emoji;
  final String label;
  const _QuickAction(this.emoji, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        width: 52, height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
      ),
      const SizedBox(height: 4),
      Text(label, textAlign: TextAlign.center, maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Color(0xFF555555))),
    ]);
  }
}

// ── Data Models ───────────────────────────────────────────────
class _CatData {
  final String label;
  final double ratio;
  final Color color;
  const _CatData(this.label, this.ratio, this.color);
}

class _LogEntry {
  final String emoji, title, time;
  final double co2;
  final bool isPositive;
  final Color color;
  const _LogEntry(this.emoji, this.title, this.time, this.co2, this.isPositive, this.color);
}

const _recentLogs = [
  _LogEntry('🚌', 'Đi xe buýt đến cơ quan', 'Hôm nay · 08:30', 1.2, true, Color(0xFF66BB6A)),
  _LogEntry('🥗', 'Ăn trưa chay', 'Hôm nay · 12:15', 0.8, true, Color(0xFF4CAF50)),
  _LogEntry('🚗', 'Đi ô tô về nhà', 'Hôm qua · 18:00', 2.4, false, Color(0xFFF57C00)),
  _LogEntry('♻️', 'Phân loại rác tái chế', 'Hôm qua · 19:30', 0.5, true, Color(0xFF29B6F6)),
  _LogEntry('💡', 'Tắt đèn khi không dùng', 'Thứ 3 · 22:00', 0.3, true, Color(0xFFFDD835)),
];
