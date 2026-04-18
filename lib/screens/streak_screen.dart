import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Streak / Daily Check-in Screen (Screen 36)
// ============================================================

class StreakScreen extends StatefulWidget {
  const StreakScreen({super.key});
  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  late AnimationController _ctrl;
  late Animation<double> _pulse;
  bool _checkedIn = false;

  static const int _currentStreak = 15;
  static const int _longestStreak = 23;
  static const int _thisMonth = 22;

  // This month's check-in map (day -> checked)
  final Map<int, bool> _monthData = {
    1:true, 2:true, 3:true, 4:true, 5:true, 6:false,
    7:true, 8:true, 9:true, 10:true, 11:true, 12:false,
    13:true, 14:true, 15:true, 16:true, 17:true, 18:true,
  };

  static const List<_Milestone> _milestones = [
    _Milestone(7,  '🌱', '7 ngày',  true),
    _Milestone(15, '🌿', '15 ngày', true),
    _Milestone(30, '🌲', '30 ngày', false),
    _Milestone(60, '🏆', '60 ngày', false),
    _Milestone(100,'🌍', '100 ngày',false),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1200))..repeat(reverse: true);
    _pulse = Tween<double>(begin: 1.0, end: 1.08).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: CustomScrollView(slivers: [
          SliverToBoxAdapter(child: Column(children: [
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
                const Text('Chuỗi ngày xanh', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
                const Spacer(),
                const SizedBox(width: 64),
              ]),
            ),

            // Streak hero
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [BoxShadow(color: Color(0x3038664180),
                    blurRadius: 20, offset: Offset(0,8))],
              ),
              child: Column(children: [
                ScaleTransition(
                  scale: _pulse,
                  child: Container(
                    width: 110, height: 110,
                    decoration: BoxDecoration(color: Colors.white.withAlpha(38),
                        shape: BoxShape.circle),
                    child: const Center(child: Text('🔥', style: TextStyle(fontSize: 58))),
                  ),
                ),
                const SizedBox(height: 16),
                Text('$_currentStreak', style: const TextStyle(fontFamily: 'Inter',
                    fontSize: 60, fontWeight: FontWeight.w900,
                    color: Colors.white, height: 1)),
                const Text('ngày liên tiếp', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 16, color: Colors.white70, fontWeight: FontWeight.w500)),
                const SizedBox(height: 20),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _statCol('🏆', '$_longestStreak', 'Kỷ lục'),
                  Container(width: 1, height: 40, color: Colors.white24),
                  _statCol('📅', '$_thisMonth', 'Tháng này'),
                  Container(width: 1, height: 40, color: Colors.white24),
                  _statCol('⭐', '250', 'Điểm streak'),
                ]),
              ]),
            ),
            const SizedBox(height: 20),

            // Check-in button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(width: double.infinity, height: 56,
                child: ElevatedButton.icon(
                  onPressed: _checkedIn ? null : () => setState(() => _checkedIn = true),
                  icon: Icon(_checkedIn ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                      color: Colors.white),
                  label: Text(_checkedIn ? '✓ Đã điểm danh hôm nay!' : 'Điểm danh hôm nay',
                      style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _checkedIn ? const Color(0xFF4CAF50) : _primaryGreen,
                    foregroundColor: Colors.white, elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Calendar this month
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Tháng 4/2025', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const SizedBox(height: 12),
                  // Day headers
                  Row(children: ['T2','T3','T4','T5','T6','T7','CN']
                      .map((d) => Expanded(child: Center(child: Text(d,
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                              color: Color(0xFF9E9E9E), fontWeight: FontWeight.w600)))))
                      .toList()),
                  const SizedBox(height: 8),
                  // Days grid (April starts on Tuesday = offset 1)
                  GridView.builder(
                    shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7, mainAxisSpacing: 4, crossAxisSpacing: 4,
                        childAspectRatio: 1),
                    itemCount: 30 + 1, // offset 1 for Tuesday start
                    itemBuilder: (_, i) {
                      if (i == 0) return const SizedBox.shrink();
                      final day = i;
                      final checked = _monthData[day] ?? false;
                      final isToday = day == 18;
                      return Container(
                        decoration: BoxDecoration(
                          color: checked ? _primaryGreen
                              : isToday ? const Color(0xFFDCEDC8)
                              : const Color(0xFFF5F5F5),
                          shape: BoxShape.circle,
                          border: isToday && !checked
                              ? Border.all(color: _primaryGreen, width: 1.5)
                              : null,
                        ),
                        child: Center(child: Text('$day', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: checked ? Colors.white
                              : isToday ? _primaryGreen
                              : const Color(0xFF9E9E9E),
                        ))),
                      );
                    },
                  ),
                ]),
              ),
            ),
            const SizedBox(height: 20),

            // Milestones
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Cột mốc', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                const SizedBox(height: 10),
                ..._milestones.map((m) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: m.achieved ? const Color(0xFFE8F5E9) : _white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: m.achieved ? const Color(0xFF4CAF50) : const Color(0xFFEEEEEE),
                      width: m.achieved ? 1.5 : 1,
                    ),
                  ),
                  child: Row(children: [
                    Text(m.emoji, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 10),
                    Expanded(child: Text('Chuỗi ${m.days} ngày',
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                            fontWeight: FontWeight.w600, color: _darkGreen))),
                    if (m.achieved)
                      const Icon(Icons.check_circle_rounded, color: Color(0xFF4CAF50), size: 20)
                    else
                      Text('${m.days - _currentStreak} ngày nữa',
                          style: const TextStyle(fontFamily: 'Inter',
                              fontSize: 11, color: Color(0xFF9E9E9E))),
                  ]),
                )),
              ]),
            ),
            const SizedBox(height: 32),
          ])),
        ]),
      ),
    );
  }

  Widget _statCol(String emoji, String val, String label) => Column(children: [
    Text(emoji, style: const TextStyle(fontSize: 20)),
    const SizedBox(height: 2),
    Text(val, style: const TextStyle(fontFamily: 'Inter', fontSize: 18,
        fontWeight: FontWeight.w900, color: Colors.white)),
    Text(label, style: const TextStyle(fontFamily: 'Inter',
        fontSize: 10, color: Colors.white70)),
  ]);
}

class _Milestone { final int days; final String emoji, label; final bool achieved;
  const _Milestone(this.days, this.emoji, this.label, this.achieved); }
