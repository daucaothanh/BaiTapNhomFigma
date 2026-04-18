import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Transport Calculator Screen (Screen 68)
// ============================================================

class TransportCalculatorScreen extends StatefulWidget {
  const TransportCalculatorScreen({super.key});
  @override
  State<TransportCalculatorScreen> createState() => _TransportCalculatorScreenState();
}

class _TransportCalculatorScreenState extends State<TransportCalculatorScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  int _selMode = 0;
  double _distance = 10;

  static const _modes = [
    _TransMode('🚗', 'Xe hơi (xăng)', 0.21, Color(0xFFE53935)),
    _TransMode('🛵', 'Xe máy', 0.09, Color(0xFFF57C00)),
    _TransMode('🚌', 'Xe buýt', 0.04, Color(0xFF29B6F6)),
    _TransMode('🚆', 'Tàu điện/MRT', 0.015, Color(0xFF9C27B0)),
    _TransMode('🚴', 'Xe đạp', 0.0, Color(0xFF4CAF50)),
    _TransMode('🚶', 'Đi bộ', 0.0, Color(0xFF4CAF50)),
    _TransMode('⚡', 'Xe điện', 0.05, Color(0xFF1976D2)),
  ];

  double get _co2 => _modes[_selMode].co2PerKm * _distance;
  double get _carCo2 => _modes[0].co2PerKm * _distance;
  double get _saved => (_carCo2 - _co2).clamp(0, double.infinity);

  @override
  Widget build(BuildContext context) {
    final mode = _modes[_selMode];
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Tính CO₂ giao thông', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Distance slider
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Khoảng cách di chuyển', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
                )),
                const SizedBox(height: 8),
                Row(children: [
                  Text('${_distance.round()} km', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 32, fontWeight: FontWeight.w900, color: _green,
                  )),
                  const Spacer(),
                  const Text('(một chiều)', style: TextStyle(fontFamily: 'Inter', fontSize: 11,
                      color: Color(0xFF9E9E9E))),
                ]),
                Slider(
                  value: _distance,
                  min: 1, max: 100,
                  activeColor: _green,
                  inactiveColor: const Color(0xFFE8F5E9),
                  onChanged: (v) => setState(() => _distance = v),
                ),
              ]),
            ),

            const SizedBox(height: 16),
            const Text('Phương tiện di chuyển', style: TextStyle(
              fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
            )),
            const SizedBox(height: 10),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10,
              childAspectRatio: 0.9,
              children: _modes.asMap().entries.map((e) {
                final sel = e.key == _selMode;
                final m = e.value;
                return GestureDetector(
                  onTap: () => setState(() => _selMode = e.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: sel ? m.color.withAlpha(26) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: sel ? m.color : const Color(0xFFE0E0E0), width: sel ? 2 : 1),
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(m.emoji, style: const TextStyle(fontSize: 24)),
                      const SizedBox(height: 4),
                      Text(m.name.split(' ').first, textAlign: TextAlign.center,
                          style: TextStyle(fontFamily: 'Inter', fontSize: 9,
                              fontWeight: FontWeight.w600, color: sel ? m.color : const Color(0xFF666666))),
                    ]),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),
            // Result card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [mode.color.withAlpha(204), mode.color],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(children: [
                Row(children: [
                  Text(mode.emoji, style: const TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(mode.name, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
                        fontWeight: FontWeight.w700, color: Colors.white)),
                    Text('${_distance.round()} km × ${mode.co2PerKm} kg CO₂/km', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                    )),
                  ])),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('${_co2.toStringAsFixed(2)} kg', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white,
                    )),
                    const Text('CO₂ thải ra', style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: Colors.white70)),
                  ]),
                ]),
                if (_saved > 0) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.eco_rounded, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text('Tiết kiệm ${_saved.toStringAsFixed(2)} kg CO₂ so với ô tô',
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                              fontWeight: FontWeight.w700, color: Colors.white)),
                    ]),
                  ),
                ],
              ]),
            ),

            const SizedBox(height: 16),
            // Comparison
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('So sánh phương tiện', style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                      fontWeight: FontWeight.w700, color: _dark)),
                  const SizedBox(height: 12),
                  ..._modes.map((m) {
                    final co2 = m.co2PerKm * _distance;
                    final maxCo2 = _modes[0].co2PerKm * _distance;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(children: [
                        Text(m.emoji, style: const TextStyle(fontSize: 16)),
                        const SizedBox(width: 8),
                        Expanded(child: ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: maxCo2 > 0 ? co2 / maxCo2 : 0,
                            minHeight: 8,
                            backgroundColor: const Color(0xFFF0F0F0),
                            valueColor: AlwaysStoppedAnimation<Color>(m.color),
                          ),
                        )),
                        const SizedBox(width: 8),
                        Text('${co2.toStringAsFixed(2)} kg', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 10, fontWeight: FontWeight.w700, color: m.color,
                        )),
                      ]),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransMode {
  final String emoji, name;
  final double co2PerKm;
  final Color color;
  const _TransMode(this.emoji, this.name, this.co2PerKm, this.color);
}
