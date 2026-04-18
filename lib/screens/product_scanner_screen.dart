import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Product Scanner Screen (Screen 66)
// ============================================================

class ProductScannerScreen extends StatefulWidget {
  const ProductScannerScreen({super.key});
  @override
  State<ProductScannerScreen> createState() => _ProductScannerScreenState();
}

class _ProductScannerScreenState extends State<ProductScannerScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  bool _scanned = false;

  static const _history = [
    _ScannedProduct('Sữa tươi Vinamilk 1L', 'B:3.2 · 🟡 Trung bình', '0.8 kg CO₂', Color(0xFFFDD835)),
    _ScannedProduct('Bánh mì sandwich', 'B:7.5 · 🟢 Tốt', '0.2 kg CO₂', Color(0xFF4CAF50)),
    _ScannedProduct('Thịt bò 500g', 'B:2.1 · 🔴 Cao', '6.5 kg CO₂', Color(0xFFE53935)),
    _ScannedProduct('Dầu ô liu Bertolli', 'B:8.1 · 🟢 Rất tốt', '0.3 kg CO₂', Color(0xFF4CAF50)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Quét sản phẩm', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white,
        )),
        actions: [
          IconButton(icon: const Icon(Icons.flash_on_rounded, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.photo_library_outlined, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: Stack(
        children: [
          // Camera preview simulation
          Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFF111111),
            child: Column(
              children: [
                // Scanner viewport
                Expanded(
                  flex: 3,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Scan frame
                      Container(
                        width: 240, height: 180,
                        decoration: BoxDecoration(
                          border: Border.all(color: _green, width: 2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: _scanned
                            ? Container(
                                decoration: BoxDecoration(
                                  color: _green.withAlpha(77),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.check_circle_rounded, color: Colors.white, size: 48),
                                      SizedBox(height: 8),
                                      Text('Đã quét!', style: TextStyle(
                                        fontFamily: 'Inter', fontSize: 16,
                                        fontWeight: FontWeight.w700, color: Colors.white,
                                      )),
                                    ],
                                  ),
                                ),
                              )
                            : Stack(children: [
                                // Corner decorations
                                Positioned(top: 0, left: 0, child: _Corner()),
                                Positioned(top: 0, right: 0, child: _Corner(flipH: true)),
                                Positioned(bottom: 0, left: 0, child: _Corner(flipV: true)),
                                Positioned(bottom: 0, right: 0, child: _Corner(flipH: true, flipV: true)),
                                const Center(child: Text('📦', style: TextStyle(fontSize: 48, color: Colors.white30))),
                              ]),
                      ),
                      // Scan line animation
                      if (!_scanned)
                        Positioned(
                          top: 0, left: 0, right: 0,
                          child: Center(
                            child: Container(
                              width: 240, height: 2,
                              margin: const EdgeInsets.only(top: 90),
                              decoration: BoxDecoration(
                                color: _green,
                                boxShadow: [BoxShadow(color: _green.withAlpha(128), blurRadius: 8)],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Scan result / controls
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF2F8F2),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: _scanned ? _buildResult() : _buildScanPrompt(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanPrompt() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(width: 40, height: 4,
              decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          const Text('Hướng camera vào mã vạch sản phẩm', style: TextStyle(
            fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700, color: _dark,
          )),
          const SizedBox(height: 8),
          const Text('EcoTrack sẽ phân tích CO₂ và chỉ số Eco-Score', style: TextStyle(
            fontFamily: 'Inter', fontSize: 13, color: Color(0xFF9E9E9E),
          )),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => setState(() => _scanned = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Mô phỏng quét', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 20),
          const Align(alignment: Alignment.centerLeft, child: Text('Đã quét gần đây', style: TextStyle(
            fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: _dark,
          ))),
          const SizedBox(height: 10),
          ..._history.take(2).map((h) => _HistTile(h)),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        Container(width: 40, height: 4,
            decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        Row(children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(child: Text('🥛', style: TextStyle(fontSize: 28))),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Sữa tươi Vinamilk 1L', style: TextStyle(
              fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
            )),
            const Text('Vinamilk · Sữa & Sản phẩm từ sữa', style: TextStyle(
              fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
            )),
          ])),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          _ScoreCard('B', 'Eco-Score', const Color(0xFFFDD835), '7.2/10'),
          const SizedBox(width: 10),
          _ScoreCard('0.8', 'kg CO₂', _green, 'Trung bình'),
        ]),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF9C4),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(children: [
            Text('💡', style: TextStyle(fontSize: 20)),
            SizedBox(width: 10),
            Expanded(child: Text('Gợi ý: Chọn sữa thực vật để giảm 85% lượng CO₂',
                style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF5D4037)))),
          ]),
        ),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: OutlinedButton(
            onPressed: () => setState(() => _scanned = false),
            style: OutlinedButton.styleFrom(
              foregroundColor: _green,
              side: const BorderSide(color: _green),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Quét lại'),
          )),
          const SizedBox(width: 10),
          Expanded(child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _green,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Ghi log'),
          )),
        ]),
      ]),
    );
  }
}

class _Corner extends StatelessWidget {
  final bool flipH, flipV;
  const _Corner({this.flipH = false, this.flipV = false});
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scaleX: flipH ? -1 : 1,
      scaleY: flipV ? -1 : 1,
      child: CustomPaint(painter: _CornerPainter(), size: const Size(20, 20)),
    );
  }
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0xFF386641)..strokeWidth = 3..style = PaintingStyle.stroke;
    canvas.drawLine(Offset.zero, Offset(size.width, 0), p);
    canvas.drawLine(Offset.zero, Offset(0, size.height), p);
  }
  @override bool shouldRepaint(_) => false;
}

class _HistTile extends StatelessWidget {
  final _ScannedProduct p;
  const _HistTile(this.p);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(p.name, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
              fontWeight: FontWeight.w600, color: Color(0xFF3D3D3D))),
          Text(p.score, style: const TextStyle(fontFamily: 'Inter', fontSize: 10, color: Color(0xFF9E9E9E))),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: p.color.withAlpha(26), borderRadius: BorderRadius.circular(8)),
          child: Text(p.co2, style: TextStyle(fontFamily: 'Inter', fontSize: 10,
              fontWeight: FontWeight.w700, color: p.color)),
        ),
      ]),
    );
  }
}

Widget _ScoreCard(String value, String label, Color color, String sub) {
  return Expanded(child: Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: color.withAlpha(26), borderRadius: BorderRadius.circular(12)),
    child: Column(children: [
      Text(value, style: TextStyle(fontFamily: 'Inter', fontSize: 24,
          fontWeight: FontWeight.w900, color: color)),
      Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
      Text(sub, style: TextStyle(fontFamily: 'Inter', fontSize: 10, fontWeight: FontWeight.w600, color: color)),
    ]),
  ));
}

class _ScannedProduct {
  final String name, score, co2;
  final Color color;
  const _ScannedProduct(this.name, this.score, this.co2, this.color);
}
