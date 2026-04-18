import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Carbon Calculator Screen (Screen 24)
// Máy tính dấu chân carbon cá nhân
// ============================================================

class CarbonCalculatorScreen extends StatefulWidget {
  const CarbonCalculatorScreen({super.key});
  @override
  State<CarbonCalculatorScreen> createState() => _CarbonCalculatorScreenState();
}

class _CarbonCalculatorScreenState extends State<CarbonCalculatorScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  late TabController _tab;

  // Transport
  double _carKmPerWeek     = 50;
  double _busKmPerWeek     = 20;
  double _bikeKmPerWeek    = 10;
  int    _flightsPerYear   = 2;

  // Diet
  int _meatDaysPerWeek     = 4;
  int _vegDaysPerWeek      = 3;

  // Home
  double _electricKwhMonth = 200;
  bool   _hasSolar         = false;
  int    _peopleInHome     = 3;

  // Shopping
  int    _newClothesPerYear = 12;
  bool   _buysSecondHand    = false;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 4, vsync: this);
    _tab.addListener(() => setState(() {}));
  }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  // ── CO2 Calculations ─────────────────────────────────────
  double get _transportCO2 {
    final car   = _carKmPerWeek * 52 * 0.21;
    final bus   = _busKmPerWeek * 52 * 0.089;
    final bike  = _bikeKmPerWeek * 52 * 0.0;
    final fly   = _flightsPerYear * 500.0;
    return (car + bus + bike + fly) / 1000;
  }

  double get _dietCO2 {
    final meat = _meatDaysPerWeek * 52 * 2.5;
    final veg  = _vegDaysPerWeek  * 52 * 0.8;
    return (meat + veg) / 1000;
  }

  double get _homeCO2 {
    final electric = _electricKwhMonth * 12 * 0.5 * (_hasSolar ? 0.4 : 1.0);
    return (electric / _peopleInHome) / 1000;
  }

  double get _shoppingCO2 {
    final clothes = _newClothesPerYear * 10.0 * (_buysSecondHand ? 0.3 : 1.0);
    return clothes / 1000;
  }

  double get _totalCO2 => _transportCO2 + _dietCO2 + _homeCO2 + _shoppingCO2;

  Color get _levelColor {
    if (_totalCO2 < 3) return const Color(0xFF4CAF50);
    if (_totalCO2 < 6) return const Color(0xFFFFA000);
    return const Color(0xFFE53935);
  }

  String get _levelLabel {
    if (_totalCO2 < 3) return 'Tốt 🌟';
    if (_totalCO2 < 6) return 'Trung bình ⚠️';
    return 'Cần cải thiện 🔴';
  }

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
              const Text('Máy tính CO₂', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          ),

          // Result Card
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_levelColor, _levelColor.withAlpha(180)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: _levelColor.withAlpha(77),
                    blurRadius: 16, offset: const Offset(0, 6))],
              ),
              child: Row(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Tổng CO₂/năm của bạn', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 12,
                      color: Colors.white70, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text('${_totalCO2.toStringAsFixed(1)} tấn',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 32,
                          fontWeight: FontWeight.w900, color: Colors.white, height: 1)),
                  const SizedBox(height: 4),
                  Text(_levelLabel, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 13, color: Colors.white, fontWeight: FontWeight.w600)),
                ]),
                const Spacer(),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  _miniStat('🚗', '${_transportCO2.toStringAsFixed(1)}t'),
                  _miniStat('🍽', '${_dietCO2.toStringAsFixed(1)}t'),
                  _miniStat('🏠', '${_homeCO2.toStringAsFixed(1)}t'),
                  _miniStat('🛒', '${_shoppingCO2.toStringAsFixed(1)}t'),
                ]),
              ]),
            ),
          ),

          // Tabs
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFDCEDC8), borderRadius: BorderRadius.circular(10)),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(color: _primaryGreen,
                    borderRadius: BorderRadius.circular(8)),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: _darkGreen,
                labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 11,
                    fontWeight: FontWeight.w700),
                tabs: const [
                  Tab(text: '🚗 Di chuyển'),
                  Tab(text: '🍽 Ăn uống'),
                  Tab(text: '🏠 Nhà ở'),
                  Tab(text: '🛒 Mua sắm'),
                ],
              ),
            ),
          ),

          // Tab content
          Expanded(child: TabBarView(
            controller: _tab,
            children: [
              _buildTransportTab(),
              _buildDietTab(),
              _buildHomeTab(),
              _buildShoppingTab(),
            ],
          )),
        ]),
      ),
    );
  }

  Widget _miniStat(String emoji, String val) => Padding(
    padding: const EdgeInsets.only(bottom: 2),
    child: Text('$emoji $val', style: const TextStyle(
        fontFamily: 'Inter', fontSize: 11, color: Colors.white70)),
  );

  // ── Transport Tab ─────────────────────────────────────────
  Widget _buildTransportTab() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
    children: [
      _sliderCard('🚗 Đi ô tô/tuần', '${_carKmPerWeek.round()} km',
          _carKmPerWeek, 0, 300, (v) => setState(() => _carKmPerWeek = v)),
      _sliderCard('🚌 Đi xe buýt/tuần', '${_busKmPerWeek.round()} km',
          _busKmPerWeek, 0, 150, (v) => setState(() => _busKmPerWeek = v)),
      _sliderCard('🚴 Đi xe đạp/tuần', '${_bikeKmPerWeek.round()} km',
          _bikeKmPerWeek, 0, 100, (v) => setState(() => _bikeKmPerWeek = v)),
      _sliderCard('✈️ Chuyến bay/năm', '$_flightsPerYear chuyến',
          _flightsPerYear.toDouble(), 0, 20,
          (v) => setState(() => _flightsPerYear = v.round()), divisions: 20),
    ],
  );

  // ── Diet Tab ──────────────────────────────────────────────
  Widget _buildDietTab() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
    children: [
      _sliderCard('🥩 Ngày ăn thịt/tuần', '$_meatDaysPerWeek ngày',
          _meatDaysPerWeek.toDouble(), 0, 7,
          (v) => setState(() {
            _meatDaysPerWeek = v.round();
            _vegDaysPerWeek = (7 - _meatDaysPerWeek).clamp(0, 7);
          }), divisions: 7),
      _sliderCard('🥗 Ngày ăn chay/tuần', '$_vegDaysPerWeek ngày',
          _vegDaysPerWeek.toDouble(), 0, 7,
          (v) => setState(() {
            _vegDaysPerWeek = v.round();
            _meatDaysPerWeek = (7 - _vegDaysPerWeek).clamp(0, 7);
          }), divisions: 7),
      _infoCard('💡 Biết không?',
          'Mỗi bữa ăn chay tiết kiệm trung bình 1.5-2.5kg CO₂ so với bữa có thịt bò.'),
    ],
  );

  // ── Home Tab ──────────────────────────────────────────────
  Widget _buildHomeTab() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
    children: [
      _sliderCard('⚡ Điện dùng/tháng', '${_electricKwhMonth.round()} kWh',
          _electricKwhMonth, 50, 500, (v) => setState(() => _electricKwhMonth = v)),
      _sliderCard('👥 Người trong nhà', '$_peopleInHome người',
          _peopleInHome.toDouble(), 1, 8,
          (v) => setState(() => _peopleInHome = v.round()), divisions: 7),
      _toggleCard('☀️ Có điện mặt trời?', 'Giảm tới 60% CO₂ từ điện',
          _hasSolar, (v) => setState(() => _hasSolar = v)),
    ],
  );

  // ── Shopping Tab ──────────────────────────────────────────
  Widget _buildShoppingTab() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
    children: [
      _sliderCard('👕 Quần áo mới/năm', '$_newClothesPerYear món',
          _newClothesPerYear.toDouble(), 0, 50,
          (v) => setState(() => _newClothesPerYear = v.round()), divisions: 50),
      _toggleCard('♻️ Mua đồ second-hand?', 'Giảm 70% CO₂ so với mua mới',
          _buysSecondHand, (v) => setState(() => _buysSecondHand = v)),
      _infoCard('💡 Biết không?',
          'Sản xuất 1 chiếc áo phông bông thải ra khoảng 6-7kg CO₂. Second-hand = lựa chọn thông minh!'),
    ],
  );

  Widget _sliderCard(String label, String value, double v, double min, double max,
      ValueChanged<double> onChanged, {int? divisions}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
      child: Column(children: [
        Row(children: [
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(10)),
            child: Text(value, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 12, fontWeight: FontWeight.w700, color: _primaryGreen)),
          ),
        ]),
        Slider(
          value: v.clamp(min, max), min: min, max: max,
          divisions: divisions,
          activeColor: _primaryGreen, inactiveColor: const Color(0xFFDCEDC8),
          onChanged: onChanged,
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('$min', style: const TextStyle(fontFamily: 'Inter',
              fontSize: 10, color: Color(0xFF9E9E9E))),
          Text('$max', style: const TextStyle(fontFamily: 'Inter',
              fontSize: 10, color: Color(0xFF9E9E9E))),
        ]),
      ]),
    );
  }

  Widget _toggleCard(String label, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen)),
          Text(subtitle, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 11, color: Color(0xFF9E9E9E))),
        ])),
        Switch(
          value: value, onChanged: onChanged,
          activeThumbColor: _primaryGreen,
          activeTrackColor: const Color(0xFFA5D6A7),
        ),
      ]),
    );
  }

  Widget _infoCard(String title, String body) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFA5D6A7), width: 1)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 13, fontWeight: FontWeight.w700, color: _primaryGreen)),
      const SizedBox(height: 4),
      Text(body, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 12, color: Color(0xFF555555), height: 1.5)),
    ]),
  );
}
