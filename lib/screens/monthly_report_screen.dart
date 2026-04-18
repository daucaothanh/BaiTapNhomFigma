import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Monthly Report Screen (Screen 65)
// ============================================================

class MonthlyReportScreen extends StatefulWidget {
  const MonthlyReportScreen({super.key});
  @override
  State<MonthlyReportScreen> createState() => _MonthlyReportScreenState();
}

class _MonthlyReportScreenState extends State<MonthlyReportScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _selMonth = 3; // April index

  static const _months = ['T1', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'T8', 'T9', 'T10', 'T11', 'T12'];
  static const _co2 = [520.0, 480.0, 450.0, 412.0, 0, 0, 0, 0, 0, 0, 0, 0];

  static const _categories = [
    _CatData('🚗', 'Giao thông', 156, -18, Color(0xFFF57C00)),
    _CatData('🍽', 'Ăn uống', 120, -12, Color(0xFF66BB6A)),
    _CatData('🛒', 'Mua sắm', 82, -5, Color(0xFF29B6F6)),
    _CatData('🏠', 'Nhà cửa', 54, -22, Color(0xFF7E57C2)),
  ];

  @override
  Widget build(BuildContext context) {
    final total = _co2[_selMonth];
    final prev = _selMonth > 0 ? _co2[_selMonth - 1] : 520.0;
    final diff = total - prev;
    final pct = prev > 0 ? (diff / prev * 100).abs().toStringAsFixed(1) : '0.0';

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Báo cáo tháng', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_outlined, color: _green),
            onPressed: () => Navigator.of(context).pushNamed('/data-export'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Month selector
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 12,
                itemBuilder: (_, i) {
                  final hasDat = _co2[i] > 0;
                  final sel = i == _selMonth;
                  return GestureDetector(
                    onTap: hasDat ? () => setState(() => _selMonth = i) : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: sel ? _green : hasDat ? Colors.white : const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: sel ? _green : const Color(0xFFE0E0E0)),
                      ),
                      child: Text(_months[i], style: TextStyle(
                        fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600,
                        color: sel ? Colors.white : hasDat ? _dark : const Color(0xFFBDBDBD),
                      )),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Summary card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(children: [
                Text('Tháng ${_selMonth + 1}/2025', style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 12, color: Colors.white70,
                )),
                const SizedBox(height: 4),
                Text('${total.round()} kg CO₂', style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white,
                )),
                const SizedBox(height: 4),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(diff < 0 ? Icons.trending_down : Icons.trending_up,
                      color: diff < 0 ? const Color(0xFF69F0AE) : const Color(0xFFFF6B6B), size: 16),
                  const SizedBox(width: 4),
                  Text('$pct% ${diff < 0 ? "giảm" : "tăng"} so với tháng trước', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12,
                    color: diff < 0 ? const Color(0xFF69F0AE) : const Color(0xFFFF6B6B),
                    fontWeight: FontWeight.w600,
                  )),
                ]),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _MiniStat('🏆', 'Thứ hạng', '#4'),
                  _MiniStat('🌿', 'Mục tiêu', '82%'),
                  _MiniStat('⚡', 'EcoPoints', '+420'),
                ]),
              ]),
            ),

            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Chi tiết theo danh mục', style: TextStyle(
              fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
            ))),
            const SizedBox(height: 12),

            ..._categories.map((c) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    color: c.color.withAlpha(26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(child: Text(c.emoji, style: const TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(c.label, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                        fontWeight: FontWeight.w700, color: _dark)),
                    const Spacer(),
                    Text('${c.co2} kg', style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                        fontWeight: FontWeight.w700, color: c.color)),
                  ]),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: c.co2 / total,
                      minHeight: 6,
                      backgroundColor: const Color(0xFFF0F0F0),
                      valueColor: AlwaysStoppedAnimation<Color>(c.color),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('${c.change}% so với tháng trước', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 10,
                    color: c.change < 0 ? _green : const Color(0xFFE53935),
                    fontWeight: FontWeight.w600,
                  )),
                ])),
              ]),
            )),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity, height: 48,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pushNamed('/carbon-history'),
                icon: const Icon(Icons.history_rounded),
                label: const Text('Xem lịch sử CO₂'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _green,
                  side: const BorderSide(color: _green),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _MiniStat(String emoji, String label, String value) => Column(children: [
  Text(emoji, style: const TextStyle(fontSize: 20)),
  const SizedBox(height: 2),
  Text(value, style: const TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
  Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Colors.white70)),
]);

class _CatData {
  final String emoji, label;
  final int co2, change;
  final Color color;
  const _CatData(this.emoji, this.label, this.co2, this.change, this.color);
}
