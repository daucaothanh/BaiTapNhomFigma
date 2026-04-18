import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Carbon Offset Screen (Screen 56)
// ============================================================

class CarbonOffsetScreen extends StatefulWidget {
  const CarbonOffsetScreen({super.key});
  @override
  State<CarbonOffsetScreen> createState() => _CarbonOffsetScreenState();
}

class _CarbonOffsetScreenState extends State<CarbonOffsetScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _selectedPkg = 1;

  static const _packages = [
    _Pkg('🌱', 'Cơ bản', 1, 'Trồng 1 cây xanh', 50000, 20),
    _Pkg('🌳', 'Phổ biến', 5, 'Trồng 5 cây xanh', 200000, 100),
    _Pkg('🌲', 'Cao cấp', 20, 'Trồng 20 cây rừng', 700000, 400),
    _Pkg('🌏', 'Doanh nghiệp', 100, 'Tài trợ 1 ha rừng', 3000000, 2000),
  ];

  static const _history = [
    _OffHist('Tháng 4/2025', 5, 100, '15/04/2025', 'Rừng ngập mặn Cần Giờ'),
    _OffHist('Tháng 3/2025', 1, 20, '20/03/2025', 'Rừng thông Đà Lạt'),
    _OffHist('Tháng 2/2025', 5, 100, '10/02/2025', 'Rừng tràm Cà Mau'),
  ];

  @override
  Widget build(BuildContext context) {
    final pkg = _packages[_selectedPkg];
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Bù đắp CO₂', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // CO2 balance card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text('Lượng CO₂ cần bù đắp', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13, color: Colors.white70,
                  )),
                  const SizedBox(height: 8),
                  const Text('412 kg CO₂', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 36, fontWeight: FontWeight.w900, color: Colors.white,
                  )),
                  const SizedBox(height: 4),
                  const Text('Tháng 4/2025 · Đã bù đắp: 120 kg (29%)', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12, color: Colors.white70,
                  )),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: 0.29, minHeight: 8,
                      backgroundColor: Colors.white.withAlpha(51),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Chọn gói bù đắp', style: TextStyle(
              fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
            ))),
            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12, crossAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: _packages.asMap().entries.map((e) {
                final i = e.key;
                final p = e.value;
                final sel = i == _selectedPkg;
                return GestureDetector(
                  onTap: () => setState(() => _selectedPkg = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: sel ? const Color(0xFFE8F5E9) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: sel ? _green : const Color(0xFFE0E0E0), width: sel ? 2 : 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.emoji, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 4),
                        Text(p.name, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                          color: sel ? _dark : const Color(0xFF3D3D3D),
                        )),
                        Text('${p.trees} cây · ${p.kg} kg CO₂', style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 10, color: Color(0xFF9E9E9E),
                        )),
                        const Spacer(),
                        Text('${(p.price / 1000).round()}K₫', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w800,
                          color: sel ? _green : const Color(0xFF3D3D3D),
                        )),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE8F5E9)),
              ),
              child: Row(children: [
                Text(pkg.emoji, style: const TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Gói ${pkg.name}: ${pkg.desc}', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  Text('Bù đắp được ${pkg.kg} kg CO₂', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                  )),
                ])),
              ]),
            ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text('Đóng góp ${(pkg.price / 1000).round()}K₫ ngay',
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700)),
              ),
            ),

            const SizedBox(height: 24),
            const Align(alignment: Alignment.centerLeft, child: Text('Lịch sử đóng góp', style: TextStyle(
              fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
            ))),
            const SizedBox(height: 12),

            ..._history.map((h) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                const Text('🌳', style: TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(h.month, style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  Text('${h.trees} cây · ${h.location}', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                  )),
                ])),
                Text('${h.kg} kg', style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _green,
                )),
              ]),
            )),
          ],
        ),
      ),
    );
  }
}

class _Pkg {
  final String emoji, name, desc;
  final int trees, price, kg;
  const _Pkg(this.emoji, this.name, this.trees, this.desc, this.price, this.kg);
}

class _OffHist {
  final String month, date, location;
  final int trees, kg;
  const _OffHist(this.month, this.trees, this.kg, this.date, this.location);
}
