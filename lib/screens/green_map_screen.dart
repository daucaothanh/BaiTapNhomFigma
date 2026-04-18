import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Map / Green Spots Screen (Screen 37)
// ============================================================

class GreenMapScreen extends StatefulWidget {
  const GreenMapScreen({super.key});
  @override
  State<GreenMapScreen> createState() => _GreenMapScreenState();
}

class _GreenMapScreenState extends State<GreenMapScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  int _selectedType = 0;
  _GreenSpot? _selectedSpot;

  static const List<String> _types = ['Tất cả','♻️ Tái chế','🚲 Xe đạp','🌳 Công viên','⚡ Sạc điện'];

  static const List<_GreenSpot> _spots = [
    _GreenSpot('♻️', 'Điểm thu gom rác tái chế Hoàn Kiếm',
        'Phố Đinh Tiên Hoàng, HK', '150m', '4.8', Color(0xFF7E57C2)),
    _GreenSpot('🚲', 'Trạm xe đạp công cộng Hồ Tây',
        'Đường Thanh Niên, Tây Hồ', '320m', '4.6', Color(0xFF29B6F6)),
    _GreenSpot('🌳', 'Vườn hoa Lý Thái Tổ',
        'Phố Đinh Tiên Hoàng, HK', '200m', '4.9', Color(0xFF4CAF50)),
    _GreenSpot('⚡', 'Trạm sạc xe điện VinFast',
        '72 Bà Triệu, Hai Bà Trưng', '580m', '4.5', Color(0xFFF57C00)),
    _GreenSpot('♻️', 'Điểm thu gom giấy & nhựa Ba Đình',
        '14 Nguyễn Thái Học, Ba Đình', '900m', '4.3', Color(0xFF7E57C2)),
    _GreenSpot('🚲', 'Xe đạp Grab – Điểm đỗ Hoàn Kiếm',
        'Gần Tháp Bút, Hoàn Kiếm', '250m', '4.7', Color(0xFF29B6F6)),
  ];

  List<_GreenSpot> get _filtered => _selectedType == 0
      ? _spots
      : _spots.where((s) => s.emoji == _types[_selectedType].split(' ').first).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          // Header
          Container(
            color: _white,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: _primaryGreen),
              ),
              const SizedBox(width: 12),
              Expanded(child: Container(
                height: 40,
                decoration: BoxDecoration(color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12)),
                child: const TextField(
                  style: TextStyle(fontFamily: 'Inter', fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Tìm điểm xanh gần bạn...',
                    hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                    prefixIcon: Icon(Icons.search_rounded, color: _primaryGreen, size: 20),
                    border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              )),
              const SizedBox(width: 8),
              Container(width: 40, height: 40,
                decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.tune_rounded, color: _primaryGreen, size: 20)),
            ]),
          ),

          // Type filter chips
          SizedBox(height: 44, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            itemCount: _types.length,
            itemBuilder: (_, i) => GestureDetector(
              onTap: () => setState(() { _selectedType = i; _selectedSpot = null; }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: _selectedType == i ? _primaryGreen : _white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _selectedType == i
                      ? _primaryGreen : const Color(0xFFE0E0E0)),
                  boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 4)],
                ),
                child: Text(_types[i], style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _selectedType == i ? Colors.white : const Color(0xFF555555))),
              ),
            ),
          )),

          // Map placeholder (real app: use google_maps_flutter or mapbox)
          Expanded(
            flex: 5,
            child: Stack(children: [
              Container(
                color: const Color(0xFFE8F5E9),
                child: CustomPaint(painter: _MapPainter(), child: Container()),
              ),
              // Spot pins
              ..._filtered.asMap().entries.map((e) {
                final s = e.value;
                final positions = [
                  const Offset(0.4, 0.35), const Offset(0.25, 0.2),
                  const Offset(0.6, 0.5),  const Offset(0.7, 0.28),
                  const Offset(0.35, 0.65), const Offset(0.55, 0.2),
                ];
                if (e.key >= positions.length) return const SizedBox.shrink();
                final pos = positions[e.key];
                return Positioned(
                  left: MediaQuery.of(context).size.width * pos.dx - 18,
                  top: (MediaQuery.of(context).size.height * 0.45) * pos.dy - 18,
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedSpot = s),
                    child: Column(children: [
                      Container(width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: _selectedSpot == s ? s.color : _white,
                          shape: BoxShape.circle,
                          border: Border.all(color: s.color, width: 2),
                          boxShadow: const [BoxShadow(color: Color(0x20000000), blurRadius: 8)],
                        ),
                        child: Center(child: Text(s.emoji, style: const TextStyle(fontSize: 16)))),
                    ]),
                  ),
                );
              }),

              // My location
              Positioned(
                left: MediaQuery.of(context).size.width * 0.5 - 14,
                top: (MediaQuery.of(context).size.height * 0.45) * 0.45 - 14,
                child: Container(width: 28, height: 28,
                  decoration: BoxDecoration(color: const Color(0xFF1976D2), shape: BoxShape.circle,
                      border: Border.all(color: _white, width: 3),
                      boxShadow: const [BoxShadow(color: Color(0x301976D2), blurRadius: 12)]),
                ),
              ),

              // Selected popup
              if (_selectedSpot != null)
                Positioned(left: 16, right: 16, bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: _white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [BoxShadow(color: Color(0x20000000), blurRadius: 16)]),
                    child: Row(children: [
                      Container(width: 50, height: 50,
                        decoration: BoxDecoration(color: _selectedSpot!.color.withAlpha(26),
                            borderRadius: BorderRadius.circular(12)),
                        child: Center(child: Text(_selectedSpot!.emoji,
                            style: const TextStyle(fontSize: 26)))),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(_selectedSpot!.name, maxLines: 2,
                            style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                                fontWeight: FontWeight.w700, color: _darkGreen)),
                        Text(_selectedSpot!.address, style: const TextStyle(
                            fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                        Row(children: [
                          const Icon(Icons.star_rounded, size: 13, color: Color(0xFFF9A825)),
                          Text(' ${_selectedSpot!.rating} · ${_selectedSpot!.distance}',
                              style: const TextStyle(fontFamily: 'Inter', fontSize: 11,
                                  color: Color(0xFF9E9E9E))),
                        ]),
                      ])),
                      Container(width: 40, height: 40,
                        decoration: BoxDecoration(color: _primaryGreen, shape: BoxShape.circle),
                        child: const Icon(Icons.directions_rounded, color: Colors.white, size: 20)),
                    ]),
                  ),
                ),
            ]),
          ),

          // Spot list
          Expanded(
            flex: 4,
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: Row(children: [
                  Text('${_filtered.length} điểm xanh gần bạn',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                          fontWeight: FontWeight.w700, color: _darkGreen)),
                ]),
              ),
              Expanded(child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filtered.length,
                itemBuilder: (_, i) {
                  final s = _filtered[i];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedSpot = s),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: _selectedSpot == s ? const Color(0xFFE8F5E9) : _white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedSpot == s ? _primaryGreen : const Color(0xFFF0F0F0)),
                        boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 4)],
                      ),
                      child: Row(children: [
                        Container(width: 36, height: 36,
                          decoration: BoxDecoration(color: s.color.withAlpha(26),
                              borderRadius: BorderRadius.circular(10)),
                          child: Center(child: Text(s.emoji,
                              style: const TextStyle(fontSize: 18)))),
                        const SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                                  fontWeight: FontWeight.w600, color: _darkGreen)),
                          Text(s.address, style: const TextStyle(fontFamily: 'Inter',
                              fontSize: 10, color: Color(0xFF9E9E9E))),
                        ])),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text(s.distance, style: const TextStyle(fontFamily: 'Inter',
                              fontSize: 11, fontWeight: FontWeight.w700, color: _primaryGreen)),
                          Row(children: [
                            const Icon(Icons.star_rounded, size: 11, color: Color(0xFFF9A825)),
                            Text(' ${s.rating}', style: const TextStyle(fontFamily: 'Inter',
                                fontSize: 10, color: Color(0xFF9E9E9E))),
                          ]),
                        ]),
                      ]),
                    ),
                  );
                },
              )),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _GreenSpot {
  final String emoji, name, address, distance, rating;
  final Color color;
  const _GreenSpot(this.emoji, this.name, this.address, this.distance, this.rating, this.color);
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final roadPaint = Paint()..color = const Color(0xFFD4E6D4)..strokeWidth = 12..style = PaintingStyle.stroke;
    final roadPaint2 = Paint()..color = const Color(0xFFD4E6D4)..strokeWidth = 8..style = PaintingStyle.stroke;
    // Simulate road network
    c.drawLine(Offset(0, s.height * 0.3), Offset(s.width, s.height * 0.3), roadPaint);
    c.drawLine(Offset(0, s.height * 0.6), Offset(s.width, s.height * 0.6), roadPaint);
    c.drawLine(Offset(s.width * 0.35, 0), Offset(s.width * 0.35, s.height), roadPaint2);
    c.drawLine(Offset(s.width * 0.65, 0), Offset(s.width * 0.65, s.height), roadPaint2);
    // Lake/park
    final lakePaint = Paint()..color = const Color(0xFFBBDEFB).withAlpha(128);
    c.drawOval(Rect.fromCenter(center: Offset(s.width * 0.2, s.height * 0.45),
        width: 80, height: 60), lakePaint);
    final parkPaint = Paint()..color = const Color(0xFFA5D6A7).withAlpha(128);
    c.drawOval(Rect.fromCenter(center: Offset(s.width * 0.75, s.height * 0.7),
        width: 70, height: 50), parkPaint);
  }
  @override bool shouldRepaint(_) => false;
}
