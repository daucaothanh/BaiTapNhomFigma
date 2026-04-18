import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Log History Screen (Screen 42)
// ============================================================

class LogHistoryScreen extends StatefulWidget {
  const LogHistoryScreen({super.key});
  @override
  State<LogHistoryScreen> createState() => _LogHistoryScreenState();
}

class _LogHistoryScreenState extends State<LogHistoryScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  int _filterIdx = 0;
  static const List<String> _filters = ['Tất cả', '🚗 Di chuyển', '🍽 Ăn uống', '⚡ Năng lượng', '♻️ Tái chế'];

  static const List<_LogEntry> _logs = [
    _LogEntry('🚴','Đi xe đạp 5km','Hôm nay, 08:30','Di chuyển',-1.05,Color(0xFF29B6F6)),
    _LogEntry('🥗','Bữa trưa thuần chay','Hôm nay, 12:15','Ăn uống',-2.5,Color(0xFF66BB6A)),
    _LogEntry('♻️','Phân loại rác hữu cơ','Hôm nay, 18:00','Tái chế',-0.3,Color(0xFF7E57C2)),
    _LogEntry('⚡','Tắt đèn không dùng','Hôm qua, 22:00','Năng lượng',-0.05,Color(0xFFFDD835)),
    _LogEntry('🚌','Đi xe buýt 12km','Hôm qua, 07:45','Di chuyển',-1.07,Color(0xFF29B6F6)),
    _LogEntry('🥗','Không dùng ống hút nhựa','Hôm qua, 13:00','Ăn uống',-0.1,Color(0xFF66BB6A)),
    _LogEntry('🚴','Đi xe đạp 8km','16/04, 07:30','Di chuyển',-1.68,Color(0xFF29B6F6)),
    _LogEntry('🌱','Mang túi vải mua sắm','16/04, 15:00','Tái chế',-0.2,Color(0xFF7E57C2)),
    _LogEntry('⚡','Giảm điều hòa 1°C','15/04, 10:00','Năng lượng',-0.5,Color(0xFFFDD835)),
    _LogEntry('🥗','Bữa tối chay','15/04, 19:30','Ăn uống',-2.5,Color(0xFF66BB6A)),
  ];

  List<_LogEntry> get _filtered => _filterIdx == 0
      ? _logs
      : _logs.where((l) => l.category == _filters[_filterIdx].split(' ').last).toList();

  double get _totalCO2 => _filtered.fold(0.0, (s, l) => s + l.co2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/add-log'),
        backgroundColor: _primaryGreen,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('Thêm', style: TextStyle(fontFamily: 'Inter',
            fontWeight: FontWeight.w700, color: Colors.white)),
      ),
      body: SafeArea(child: Column(children: [
        // Header
        Container(color: _white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.of(context).pop(),
              child: const Row(children: [
                Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                SizedBox(width: 4),
                Text('Quay lại', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                    color: _primaryGreen, fontWeight: FontWeight.w500)),
              ])),
            const Spacer(),
            const Text('Lịch sử nhật ký', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            IconButton(icon: const Icon(Icons.calendar_month_rounded, color: _primaryGreen, size: 22),
              onPressed: () {}),
          ])),

        // Summary
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Row(children: [
            _summTile('📊', '${_filtered.length}', 'Hành động', const Color(0xFF1976D2)),
            const SizedBox(width: 12),
            _summTile('💚', '${_totalCO2.abs().toStringAsFixed(1)} kg', 'CO₂ tiết kiệm', _primaryGreen),
          ]),
        ),

        // Filter chips
        const SizedBox(height: 12),
        SizedBox(height: 36, child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: _filters.length,
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => setState(() => _filterIdx = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: _filterIdx == i ? _primaryGreen : _white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _filterIdx == i ? _primaryGreen : const Color(0xFFE0E0E0))),
              child: Text(_filters[i], style: TextStyle(fontFamily: 'Inter',
                  fontSize: 12, fontWeight: FontWeight.w600,
                  color: _filterIdx == i ? Colors.white : const Color(0xFF555555))),
            ),
          ),
        )),

        // Log list
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          itemCount: _filtered.length,
          itemBuilder: (_, i) {
            final l = _filtered[i];
            return GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/log-detail'),
              child: Dismissible(
                key: Key('log$i'),
                background: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(color: const Color(0xFFFFCDD2),
                      borderRadius: BorderRadius.circular(14)),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete_rounded, color: Color(0xFFE53935))),
                direction: DismissDirection.endToStart,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: _white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
                  child: Row(children: [
                    Container(width: 46, height: 46,
                      decoration: BoxDecoration(color: l.color.withAlpha(26),
                          borderRadius: BorderRadius.circular(12)),
                      child: Center(child: Text(l.emoji,
                          style: const TextStyle(fontSize: 24)))),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l.name, style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                      Row(children: [
                        Text(l.time, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 11, color: Color(0xFF9E9E9E))),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: l.color.withAlpha(26),
                              borderRadius: BorderRadius.circular(6)),
                          child: Text(l.category, style: TextStyle(fontFamily: 'Inter',
                              fontSize: 9, fontWeight: FontWeight.w700, color: l.color))),
                      ]),
                    ])),
                    Text('${l.co2.toStringAsFixed(2)} kg', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w800,
                        color: l.co2 < 0 ? _primaryGreen : const Color(0xFFE53935))),
                  ]),
                ),
              ),
            );
          },
        )),
      ])),
    );
  }

  Widget _summTile(String emoji, String val, String label, Color color) =>
      Expanded(child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: color.withAlpha(20),
            borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(val, style: TextStyle(fontFamily: 'Inter', fontSize: 16,
                fontWeight: FontWeight.w900, color: color)),
            Text(label, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 10, color: Color(0xFF9E9E9E))),
          ]),
        ]),
      ));
}

class _LogEntry {
  final String emoji, name, time, category;
  final double co2;
  final Color color;
  const _LogEntry(this.emoji, this.name, this.time, this.category, this.co2, this.color);
}
