import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Team Challenge Screen (Screen 64)
// ============================================================

class TeamChallengeScreen extends StatefulWidget {
  const TeamChallengeScreen({super.key});
  @override
  State<TeamChallengeScreen> createState() => _TeamChallengeScreenState();
}

class _TeamChallengeScreenState extends State<TeamChallengeScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);

  static const _members = [
    _Member('Văn An (Bạn)', '🌱', 520, true),
    _Member('Minh Khoa', '🚴', 840, false),
    _Member('Hương Giang', '🥗', 670, false),
    _Member('Lan Anh', '🌳', 430, false),
    _Member('Tuấn Hải', '💧', 280, false),
  ];

  static const _tasks = [
    _TTask('🚴 Đi xe đạp 50km/tuần', 38, 50, Color(0xFF29B6F6)),
    _TTask('🥗 Ăn chay ít nhất 3 ngày/tuần', 12, 15, Color(0xFF66BB6A)),
    _TTask('♻️ Tái chế 20 lần trong tháng', 14, 20, Color(0xFF7E57C2)),
    _TTask('💡 Giảm điện 15% so với tháng trước', 8, 15, Color(0xFFFDD835)),
  ];

  @override
  Widget build(BuildContext context) {
    final totalPts = _members.fold(0, (s, m) => s + m.points);
    final myPts = _members.first.points;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Thử thách nhóm', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          IconButton(icon: const Icon(Icons.person_add_outlined, color: _green), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Team stats
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text('🌿 Team Xanh Việt', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white,
                  )),
                  const SizedBox(height: 4),
                  const Text('5 thành viên · Rank #12 toàn quốc', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                  )),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                    _StCol(totalPts.toString(), 'Tổng điểm'),
                    Container(width: 1, height: 36, color: Colors.white24),
                    _StCol('$myPts', 'Điểm của bạn'),
                    Container(width: 1, height: 36, color: Colors.white24),
                    _StCol('12 ngày', 'Còn lại'),
                  ]),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: 0.62, minHeight: 10,
                      backgroundColor: Colors.white.withAlpha(51),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text('62% mục tiêu nhóm đã đạt', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 11, color: Colors.white70,
                  )),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Thành viên', style: TextStyle(
              fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
            ))),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: _members.asMap().entries.map((e) {
                  final i = e.key;
                  final m = e.value;
                  final maxPts = _members.map((x) => x.points).reduce((a, b) => a > b ? a : b);
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(children: [
                      SizedBox(width: 24, child: Text('#${i + 1}', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                        color: i == 0 ? const Color(0xFFFFD700) : const Color(0xFF9E9E9E),
                      ))),
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color(0xFFE8F5E9),
                        child: Text(m.emoji, style: const TextStyle(fontSize: 16)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(m.name, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                          color: m.isMe ? _green : const Color(0xFF3D3D3D),
                        )),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: m.points / maxPts, minHeight: 4,
                            backgroundColor: const Color(0xFFF0F0F0),
                            valueColor: AlwaysStoppedAnimation<Color>(m.isMe ? _green : const Color(0xFFC8E6C9)),
                          ),
                        ),
                      ])),
                      const SizedBox(width: 10),
                      Text('${m.points}pt', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                        color: m.isMe ? _green : const Color(0xFF666666),
                      )),
                    ]),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Nhiệm vụ nhóm', style: TextStyle(
              fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
            ))),
            const SizedBox(height: 12),

            ..._tasks.map((t) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(t.name, style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600, color: _dark,
                  ))),
                  Text('${t.current}/${t.target}', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w700, color: t.color,
                  )),
                ]),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (t.current / t.target).clamp(0.0, 1.0),
                    minHeight: 6,
                    backgroundColor: const Color(0xFFF0F0F0),
                    valueColor: AlwaysStoppedAnimation<Color>(t.color),
                  ),
                ),
              ]),
            )),
          ],
        ),
      ),
    );
  }
}

Widget _StCol(String v, String l) => Column(children: [
  Text(v, style: const TextStyle(fontFamily: 'Inter', fontSize: 18,
      fontWeight: FontWeight.w900, color: Colors.white)),
  Text(l, style: const TextStyle(fontFamily: 'Inter', fontSize: 10, color: Colors.white70)),
]);

class _Member {
  final String name, emoji;
  final int points;
  final bool isMe;
  const _Member(this.name, this.emoji, this.points, this.isMe);
}

class _TTask {
  final String name;
  final int current, target;
  final Color color;
  const _TTask(this.name, this.current, this.target, this.color);
}
