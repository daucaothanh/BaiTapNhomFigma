import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Add Log Action Screen (Screen 17)
// ============================================================

class AddLogScreen extends StatefulWidget {
  const AddLogScreen({super.key});
  @override
  State<AddLogScreen> createState() => _AddLogScreenState();
}

class _AddLogScreenState extends State<AddLogScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  int _selectedCategory = 0;
  int _selectedAction   = -1;
  final _noteCtrl = TextEditingController();
  double _quantity = 1.0;

  static const List<_Cat> _cats = [
    _Cat('🚗', 'Giao thông', Color(0xFFF57C00)),
    _Cat('🍽', 'Ăn uống',   Color(0xFF66BB6A)),
    _Cat('⚡', 'Năng lượng', Color(0xFFFDD835)),
    _Cat('♻️', 'Tái chế',   Color(0xFF29B6F6)),
    _Cat('💧', 'Nước',      Color(0xFF26C6DA)),
    _Cat('🛒', 'Mua sắm',   Color(0xFF7E57C2)),
  ];

  static const List<List<_Act>> _acts = [
    [_Act('🚴','Đi xe đạp',-1.5,'km'), _Act('🚌','Đi xe buýt',-0.8,'km'),
     _Act('🚶','Đi bộ',0.0,'km'), _Act('🚗','Đi ô tô',2.4,'km'), _Act('✈️','Đi máy bay',15.0,'chuyến')],
    [_Act('🥗','Bữa ăn chay',-0.8,'bữa'), _Act('🥩','Bữa có thịt',2.5,'bữa'),
     _Act('🐟','Bữa hải sản',1.2,'bữa'), _Act('☕','Uống cà phê',0.2,'ly')],
    [_Act('💡','Tắt đèn',-0.3,'giờ'), _Act('❄️','Bật điều hòa',1.2,'giờ'),
     _Act('🌞','Dùng điện mặt trời',-0.8,'kWh')],
    [_Act('📦','Tái chế giấy',-0.5,'kg'), _Act('🥫','Tái chế kim loại',-0.7,'kg'),
     _Act('🧴','Tái chế nhựa',-0.4,'kg')],
    [_Act('🚿','Tắm ngắn (<5 phút)',-0.4,'lần'), _Act('🛁','Tắm bồn',0.8,'lần')],
    [_Act('👕','Quần áo second-hand',-1.0,'món'), _Act('🛍️','Túi vải thay túi nhựa',-0.3,'lần')],
  ];

  @override
  void dispose() { _noteCtrl.dispose(); super.dispose(); }

  double get _co2Impact => _selectedAction < 0 ? 0
      : _acts[_selectedCategory][_selectedAction].co2 * _quantity;
  String get _unit => _selectedAction < 0 ? ''
      : _acts[_selectedCategory][_selectedAction].unit;

  @override
  Widget build(BuildContext context) {
    final acts = _acts[_selectedCategory];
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
              const Text('Ghi nhật ký', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          ),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // CO2 Preview card
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _co2Impact <= 0
                        ? [const Color(0xFF2E7D32), const Color(0xFF66BB6A)]
                        : [const Color(0xFFE65100), const Color(0xFFFF8F00)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Color(0x30000000),
                      blurRadius: 12, offset: Offset(0,4))],
                ),
                child: Row(children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Tác động CO₂', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 4),
                    Text('${_co2Impact >= 0 ? '+' : ''}${_co2Impact.toStringAsFixed(1)} kg',
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 32,
                            fontWeight: FontWeight.w900, color: Colors.white, height: 1)),
                  ]),
                  const Spacer(),
                  Text(_co2Impact <= 0 ? '🌿' : '⚠️',
                      style: const TextStyle(fontSize: 48)),
                ]),
              ),
              const SizedBox(height: 24),

              // Category row
              const Text('Danh mục', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              SizedBox(height: 72, child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _cats.length,
                itemBuilder: (_, i) {
                  final isActive = i == _selectedCategory;
                  return GestureDetector(
                    onTap: () => setState(() { _selectedCategory = i; _selectedAction = -1; }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 10),
                      width: 68,
                      decoration: BoxDecoration(
                        color: isActive ? _cats[i].color.withAlpha(30) : _white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isActive ? _cats[i].color : const Color(0xFFE0E0E0),
                            width: isActive ? 2 : 1.2),
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text(_cats[i].emoji, style: const TextStyle(fontSize: 22)),
                        const SizedBox(height: 4),
                        Text(_cats[i].name, textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: 'Inter', fontSize: 9,
                                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                                color: isActive ? _cats[i].color : const Color(0xFF777777))),
                      ]),
                    ),
                  );
                },
              )),
              const SizedBox(height: 20),

              // Action list
              const Text('Chọn hành động', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              ...List.generate(acts.length, (i) {
                final act = acts[i];
                final isActive = i == _selectedAction;
                return GestureDetector(
                  onTap: () => setState(() => _selectedAction = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isActive ? const Color(0xFFE8F5E9) : _white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: isActive ? _primaryGreen : const Color(0xFFE0E0E0),
                          width: isActive ? 1.8 : 1),
                    ),
                    child: Row(children: [
                      Text(act.emoji, style: const TextStyle(fontSize: 22)),
                      const SizedBox(width: 12),
                      Expanded(child: Text(act.name, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 13,
                          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                          color: isActive ? _darkGreen : const Color(0xFF444444)))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: act.co2 <= 0 ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('${act.co2 >= 0 ? '+' : ''}${act.co2}kg/${act.unit}',
                            style: TextStyle(fontFamily: 'Inter', fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: act.co2 <= 0 ? _primaryGreen : const Color(0xFFE65100))),
                      ),
                    ]),
                  ),
                );
              }),

              if (_selectedAction >= 0) ...[
                const SizedBox(height: 20),
                Row(children: [
                  Text('Số lượng ($_unit)', style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(10)),
                    child: Text('${_quantity.toStringAsFixed(1)} $_unit',
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                            fontWeight: FontWeight.w700, color: _primaryGreen)),
                  ),
                ]),
                Slider(
                  value: _quantity, min: 0.5, max: 10, divisions: 19,
                  activeColor: _primaryGreen, inactiveColor: const Color(0xFFDCEDC8),
                  onChanged: (v) => setState(() => _quantity = v),
                ),
              ],

              const SizedBox(height: 8),
              const Text('Ghi chú (tuỳ chọn)', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(color: _white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFB2DFDB), width: 1.2)),
                child: TextField(
                  controller: _noteCtrl, maxLines: 3,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: _darkGreen),
                  decoration: const InputDecoration(
                    hintText: 'Thêm mô tả cho hành động này...',
                    hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                    border: InputBorder.none, contentPadding: EdgeInsets.all(14),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ]),
          )),

          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            decoration: const BoxDecoration(color: _white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [BoxShadow(color: Color(0x12000000), blurRadius: 12, offset: Offset(0,-4))]),
            child: SizedBox(
              width: double.infinity, height: 56,
              child: ElevatedButton.icon(
                onPressed: _selectedAction >= 0 ? () => Navigator.of(context).pop() : null,
                icon: const Icon(Icons.check_rounded, color: Colors.white),
                label: const Text('Lưu hành động', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedAction >= 0 ? _primaryGreen : const Color(0xFFCFCFCF),
                  foregroundColor: Colors.white, elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Cat { final String emoji, name; final Color color;
  const _Cat(this.emoji, this.name, this.color); }
class _Act { final String emoji, name, unit; final double co2;
  const _Act(this.emoji, this.name, this.co2, this.unit); }
