import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Carbon History Screen (Screen 53)
// ============================================================

class CarbonHistoryScreen extends StatefulWidget {
  const CarbonHistoryScreen({super.key});
  @override
  State<CarbonHistoryScreen> createState() => _CarbonHistoryScreenState();
}

class _CarbonHistoryScreenState extends State<CarbonHistoryScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _selectedYear = 2025;

  static const _months = ['T1','T2','T3','T4','T5','T6','T7','T8','T9','T10','T11','T12'];
  static const _values = [520.0,480.0,450.0,412.0,390.0,420.0,380.0,410.0,430.0,400.0,370.0,390.0];
  static const _categories = [
    _Cat('🚗 Giao thông', 0.38, Color(0xFFF57C00)),
    _Cat('🍽 Ăn uống',    0.29, Color(0xFF66BB6A)),
    _Cat('🛒 Mua sắm',    0.20, Color(0xFF29B6F6)),
    _Cat('🏠 Nhà cửa',    0.13, Color(0xFF7E57C2)),
  ];

  @override
  Widget build(BuildContext context) {
    final total = _values.reduce((a, b) => a + b);
    final avg = total / 12;
    final maxV = _values.reduce((a, b) => a > b ? a : b);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Lịch sử CO₂', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          DropdownButton<int>(
            value: _selectedYear,
            underline: const SizedBox(),
            style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: _green, fontWeight: FontWeight.w600),
            items: [2023, 2024, 2025].map((y) => DropdownMenuItem(value: y, child: Text('$y'))).toList(),
            onChanged: (y) => setState(() => _selectedYear = y!),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Summary row
            Row(children: [
              _SummCard('${total.round()} kg', 'Tổng năm', const Color(0xFFE8F5E9), _green),
              const SizedBox(width: 12),
              _SummCard('${avg.round()} kg', 'Trung bình/tháng', const Color(0xFFE3F2FD), const Color(0xFF1976D2)),
              const SizedBox(width: 12),
              _SummCard('-15%', 'So năm trước', const Color(0xFFE8F5E9), _green),
            ]),
            const SizedBox(height: 20),

            // Bar chart
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('CO₂ theo tháng (kg)', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 130,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(12, (i) {
                        final isNow = i == 3;
                        final h = (_values[i] / maxV) * 100;
                        return GestureDetector(
                          onTap: () {},
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (isNow) Text('${_values[i].round()}',
                                  style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: _green)),
                              const SizedBox(height: 2),
                              Container(
                                width: 20, height: h,
                                decoration: BoxDecoration(
                                  color: isNow ? _green : const Color(0xFFC8E6C9),
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(_months[i], style: TextStyle(
                                fontFamily: 'Inter', fontSize: 9,
                                fontWeight: isNow ? FontWeight.w700 : FontWeight.w400,
                                color: isNow ? _green : const Color(0xFF9E9E9E),
                              )),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Category breakdown
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Phân loại nguồn phát thải', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  const SizedBox(height: 16),
                  ..._categories.map((c) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Column(children: [
                      Row(children: [
                        Text(c.label, style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 13, color: Color(0xFF3D3D3D),
                        )),
                        const Spacer(),
                        Text('${(c.ratio * total / 12).round()} kg/th',
                            style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                                fontWeight: FontWeight.w700, color: c.color)),
                      ]),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: c.ratio, minHeight: 8,
                          backgroundColor: const Color(0xFFF0F0F0),
                          valueColor: AlwaysStoppedAnimation<Color>(c.color),
                        ),
                      ),
                    ]),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummCard extends StatelessWidget {
  final String value, label;
  final Color bg, color;
  const _SummCard(this.value, this.label, this.bg, this.color);
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: TextStyle(fontFamily: 'Inter', fontSize: 15,
                fontWeight: FontWeight.w800, color: color)),
            Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                color: Color(0xFF9E9E9E))),
          ],
        ),
      ),
    );
  }
}

class _Cat {
  final String label;
  final double ratio;
  final Color color;
  const _Cat(this.label, this.ratio, this.color);
}
