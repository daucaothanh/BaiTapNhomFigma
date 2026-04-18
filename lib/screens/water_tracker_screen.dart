import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Water Tracker Screen (Screen 55)
// ============================================================

class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});
  @override
  State<WaterTrackerScreen> createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen> {
  static const _blue  = Color(0xFF1976D2);
  static const _dark  = Color(0xFF2D5236);
  int _cups = 4;
  static const _goal = 8;

  static const _logs = [
    _WLog('🚿 Tắm', '7 phút', 70, '08:00'),
    _WLog('🍽 Rửa bát', '5 phút', 50, '12:30'),
    _WLog('🌿 Tưới cây', '3 phút', 30, '17:00'),
    _WLog('👐 Rửa tay', '×6 lần', 12, '18:30'),
  ];

  @override
  Widget build(BuildContext context) {
    final totalLitres = _logs.fold<int>(0, (s, l) => s + l.litres);
    final drinkLitres = _cups * 0.25;
    final pct = (_cups / _goal).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Theo dõi nước', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Drink water card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text('💧 Uống nước hôm nay', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14, color: Colors.white70,
                  )),
                  const SizedBox(height: 8),
                  Text('${_cups * 250} / ${_goal * 250} ml', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white,
                  )),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: pct, minHeight: 10,
                      backgroundColor: Colors.white.withAlpha(51),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Cup icons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_goal, (i) => GestureDetector(
                      onTap: () => setState(() => _cups = i + 1),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(i < _cups ? '🥤' : '⬜', style: const TextStyle(fontSize: 24)),
                      ),
                    )),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: OutlinedButton(
                      onPressed: () => setState(() { if (_cups > 0) _cups--; }),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('-1 ly'),
                    )),
                    const SizedBox(width: 12),
                    Expanded(child: ElevatedButton(
                      onPressed: () => setState(() { if (_cups < _goal) _cups++; }),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: _blue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('+ Uống thêm', style: TextStyle(fontWeight: FontWeight.w700)),
                    )),
                  ]),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Sử dụng nước sinh hoạt', style: TextStyle(
                fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
              )),
              Text('$totalLitres L hôm nay', style: const TextStyle(
                fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E),
              )),
            ]),
            const SizedBox(height: 12),

            ..._logs.map((l) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)],
              ),
              child: Row(children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _blue.withAlpha(26),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(l.name.split(' ').first, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.name, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                      fontWeight: FontWeight.w600, color: Color(0xFF3D3D3D))),
                  Text('${l.duration} · ${l.time}', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                ])),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: _blue.withAlpha(26),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('${l.litres} L', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _blue,
                  )),
                ),
              ]),
            )),

            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                const Text('💧', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Uống đủ nước mỗi ngày', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _blue,
                  )),
                  Text('Hôm nay bạn đã uống ${drinkLitres.toStringAsFixed(2)} L. '
                      '${_cups >= _goal ? "✅ Đạt mục tiêu!" : "Cần thêm ${(_goal - _cups) * 250} ml nữa"}',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF1565C0))),
                ])),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _WLog {
  final String name, duration, time;
  final int litres;
  const _WLog(this.name, this.duration, this.litres, this.time);
}
