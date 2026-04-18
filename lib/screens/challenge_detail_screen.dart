import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Challenge Detail Screen (Screen 18)
// ============================================================

class ChallengeDetailScreen extends StatefulWidget {
  const ChallengeDetailScreen({super.key});
  @override
  State<ChallengeDetailScreen> createState() => _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends State<ChallengeDetailScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  bool _joined = false;

  // Sample challenge data
  static const String _title    = '7 Ngày Thuần Chay';
  static const String _emoji    = '🥗';
  static const Color  _color    = Color(0xFF66BB6A);
  static const String _desc     = 'Ăn chay liên tiếp trong 7 ngày để giảm tới 17.5kg CO₂ '
      '— tương đương với việc không lái xe 80km. Mỗi bữa ăn chay giúp tiết kiệm trung bình 2.5kg CO₂ so với bữa ăn có thịt bò.';
  static const int    _current  = 3;
  static const int    _target   = 7;
  static const String _reward   = '+150 điểm';
  static const int    _joined_count = 1248;
  static const String _deadline = 'Còn 4 ngày';

  static const List<_DayItem> _days = [
    _DayItem(1, 'Ngày 1', '🥗 Bữa sáng chay', true),
    _DayItem(2, 'Ngày 2', '🥦 Bữa trưa rau củ', true),
    _DayItem(3, 'Ngày 3', '🍜 Mì chay tối nay', true),
    _DayItem(4, 'Ngày 4', '🥑 Bữa ăn hôm nay', false),
    _DayItem(5, 'Ngày 5', '🌽 Ngô & đậu hũ', false),
    _DayItem(6, 'Ngày 6', '🥕 Salad rau củ', false),
    _DayItem(7, 'Ngày 7', 'Bữa cuối cùng! 🎉', false),
  ];

  static const List<_Tip> _tips = [
    _Tip('🛒', 'Mua rau tươi vào đầu tuần để luôn có nguyên liệu'),
    _Tip('📱', 'Chụp ảnh mỗi bữa ăn chay để chia sẻ với cộng đồng'),
    _Tip('🍳', 'Thử đậu phụ, tempeh, đậu lăng thay thế đạm động vật'),
    _Tip('💊', 'Bổ sung B12 nếu ăn chay dài hạn'),
  ];

  @override
  Widget build(BuildContext context) {
    final pct = _current / _target;
    return Scaffold(
      backgroundColor: _bgLight,
      body: CustomScrollView(
        slivers: [
          // ── Hero Header ────────────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: _primaryGreen,
            leading: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 60),
                    Text(_emoji, style: const TextStyle(fontSize: 64)),
                    const SizedBox(height: 8),
                    const Text(_title, style: TextStyle(
                      fontFamily: 'Inter', fontSize: 22,
                      fontWeight: FontWeight.w900, color: Colors.white,
                    )),
                    const SizedBox(height: 6),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      _chip(Icons.people_rounded, '$_joined_count người tham gia'),
                      const SizedBox(width: 8),
                      _chip(Icons.timer_outlined, _deadline),
                    ]),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // ── Progress ──────────────────────────────────
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: _white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Text('Tiến độ', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen)),
                    const Spacer(),
                    Text('$_current / $_target ngày', style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        fontWeight: FontWeight.w700, color: _primaryGreen)),
                  ]),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: pct, minHeight: 12,
                      backgroundColor: const Color(0xFFF0F0F0),
                      valueColor: const AlwaysStoppedAnimation<Color>(_color),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('${(pct * 100).round()}% hoàn thành', style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Text(_reward, style: TextStyle(fontFamily: 'Inter',
                          fontSize: 12, fontWeight: FontWeight.w700, color: _primaryGreen)),
                    ),
                  ]),
                ]),
              ),
              const SizedBox(height: 16),

              // ── Description ──────────────────────────────
              const Text('Mô tả thử thách', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 8),
              const Text(_desc, style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                  color: Color(0xFF555555), height: 1.6)),
              const SizedBox(height: 16),

              // ── Daily checklist ───────────────────────────
              const Text('Lộ trình 7 ngày', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              ...List.generate(_days.length, (i) {
                final d = _days[i];
                final isToday = d.day == _current + 1;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: d.done ? const Color(0xFFE8F5E9) : isToday
                        ? const Color(0xFFF0FFF0) : _white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: d.done ? _primaryGreen : isToday
                          ? const Color(0xFF66BB6A) : const Color(0xFFEEEEEE),
                      width: d.done || isToday ? 1.5 : 1,
                    ),
                  ),
                  child: Row(children: [
                    Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(
                        color: d.done ? _primaryGreen : isToday
                            ? const Color(0xFFC8E6C9) : const Color(0xFFF5F5F5),
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: d.done
                          ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                          : Text('${d.day}', style: TextStyle(fontFamily: 'Inter',
                          fontSize: 12, fontWeight: FontWeight.w700,
                          color: isToday ? _primaryGreen : const Color(0xFF9E9E9E)))),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(d.label, style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                          color: d.done ? _primaryGreen : const Color(0xFF9E9E9E),
                          fontWeight: FontWeight.w600)),
                      Text(d.task, style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                          fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                          color: d.done ? _darkGreen : isToday ? _darkGreen : const Color(0xFF888888))),
                    ])),
                    if (isToday)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(8)),
                        child: const Text('Hôm nay', style: TextStyle(fontFamily: 'Inter',
                            fontSize: 10, fontWeight: FontWeight.w700, color: _primaryGreen)),
                      ),
                  ]),
                );
              }),
              const SizedBox(height: 16),

              // ── Tips ─────────────────────────────────────
              const Text('Mẹo hay', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 14, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              ..._tips.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(width: 36, height: 36,
                      decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(10)),
                      child: Center(child: Text(t.emoji, style: const TextStyle(fontSize: 18)))),
                  const SizedBox(width: 10),
                  Expanded(child: Padding(padding: const EdgeInsets.only(top: 8),
                    child: Text(t.tip, style: const TextStyle(fontFamily: 'Inter',
                        fontSize: 13, color: Color(0xFF555555), height: 1.4)))),
                ]),
              )),
              const SizedBox(height: 32),
            ]),
          )),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        decoration: const BoxDecoration(color: _white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [BoxShadow(color: Color(0x12000000), blurRadius: 12, offset: Offset(0,-4))]),
        child: SizedBox(
          width: double.infinity, height: 56,
          child: ElevatedButton(
            onPressed: () => setState(() => _joined = !_joined),
            style: ElevatedButton.styleFrom(
              backgroundColor: _joined ? const Color(0xFFE8F5E9) : _primaryGreen,
              foregroundColor: _joined ? _primaryGreen : Colors.white,
              elevation: 0,
              side: _joined ? const BorderSide(color: _primaryGreen, width: 1.5) : null,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            ),
            child: Text(_joined ? '✓ Đã tham gia thử thách' : 'Tham gia thử thách',
                style: const TextStyle(fontFamily: 'Inter',
                    fontSize: 16, fontWeight: FontWeight.w700)),
          ),
        ),
      ),
    );
  }

  Widget _chip(IconData icon, String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: Colors.white, size: 13),
      const SizedBox(width: 4),
      Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 11,
          fontWeight: FontWeight.w600, color: Colors.white)),
    ]),
  );
}

class _DayItem {
  final int day; final String label, task; final bool done;
  const _DayItem(this.day, this.label, this.task, this.done);
}
class _Tip { final String emoji, tip; const _Tip(this.emoji, this.tip); }
