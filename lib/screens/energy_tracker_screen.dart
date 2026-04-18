import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Energy Tracker Screen (Screen 54)
// ============================================================

class EnergyTrackerScreen extends StatefulWidget {
  const EnergyTrackerScreen({super.key});
  @override
  State<EnergyTrackerScreen> createState() => _EnergyTrackerScreenState();
}

class _EnergyTrackerScreenState extends State<EnergyTrackerScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  static const _appliances = [
    _Appliance('💡', 'Đèn LED', 'Phòng khách', 0.04, true),
    _Appliance('🌀', 'Điều hòa', 'Phòng ngủ', 1.5, true),
    _Appliance('📺', 'TV 55"', 'Phòng khách', 0.2, false),
    _Appliance('🧊', 'Tủ lạnh', 'Bếp', 0.15, true),
    _Appliance('💻', 'Máy tính', 'Văn phòng', 0.065, false),
    _Appliance('🫧', 'Máy giặt', 'Nhà kho', 0.5, false),
  ];

  final Set<int> _on = {0, 1, 3};

  double get _totalkW => _appliances.asMap().entries
      .where((e) => _on.contains(e.key))
      .fold(0, (sum, e) => sum + e.value.kw);

  @override
  Widget build(BuildContext context) {
    final co2 = _totalkW * 0.6;
    final cost = _totalkW * 2400;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Theo dõi điện năng', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Live stats card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Đang tiêu thụ', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Colors.white70,
                    )),
                    const SizedBox(height: 4),
                    Text('${_totalkW.toStringAsFixed(2)} kW', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 36, fontWeight: FontWeight.w900,
                      color: Colors.white, height: 1,
                    )),
                    const SizedBox(height: 8),
                    Text('≈ ${co2.toStringAsFixed(2)} kg CO₂/h · ${cost.round()}đ/h',
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white70)),
                  ],
                )),
                const Text('⚡', style: TextStyle(fontSize: 56)),
              ]),
            ),

            const SizedBox(height: 20),
            Row(children: [
              const Text('Thiết bị trong nhà', style: TextStyle(
                fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
              )),
              const Spacer(),
              Text('${_on.length}/${_appliances.length} bật', style: const TextStyle(
                fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E),
              )),
            ]),
            const SizedBox(height: 12),

            ..._appliances.asMap().entries.map((e) {
              final i = e.key;
              final a = e.value;
              final isOn = _on.contains(i);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isOn ? const Color(0xFFE8F5E9) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isOn ? _green.withAlpha(77) : const Color(0xFFE0E0E0),
                  ),
                ),
                child: Row(children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: isOn ? _green.withAlpha(26) : const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(child: Text(a.emoji, style: const TextStyle(fontSize: 22))),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.name, style: TextStyle(
                        fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                        color: isOn ? _dark : const Color(0xFF666666),
                      )),
                      Text('${a.location} · ${a.kw} kW', style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                      )),
                    ],
                  )),
                  Switch(
                    value: isOn,
                    activeColor: _green,
                    onChanged: (v) => setState(() {
                      if (v) _on.add(i); else _on.remove(i);
                    }),
                  ),
                ]),
              );
            }),

            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF9C4),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                const Text('💡', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                const Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mẹo tiết kiệm điện', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                      color: Color(0xFF5D4037),
                    )),
                    SizedBox(height: 4),
                    Text('Tắt điều hòa khi nhiệt độ dưới 26°C – tiết kiệm 30% hóa đơn điện',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF795548))),
                  ],
                )),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _Appliance {
  final String emoji, name, location;
  final double kw;
  final bool defaultOn;
  const _Appliance(this.emoji, this.name, this.location, this.kw, this.defaultOn);
}
