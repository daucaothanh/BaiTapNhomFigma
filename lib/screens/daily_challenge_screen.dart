import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Daily Challenge Screen (Screen 52)
// ============================================================

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({super.key});
  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  final Set<int> _done = {};

  static const _tasks = [
    _DTask('🚴', 'Đi xe đạp hoặc đi bộ đến nơi làm việc', '-1.8 kg CO₂', false),
    _DTask('🥗', 'Ăn ít nhất 1 bữa thuần chay hôm nay', '-0.9 kg CO₂', false),
    _DTask('💡', 'Tắt hết đèn khi ra khỏi phòng', '-0.3 kg CO₂', false),
    _DTask('🚿', 'Tắm không quá 5 phút', '-0.5 kg CO₂', false),
    _DTask('♻️', 'Phân loại rác trước khi bỏ vào thùng', '-0.2 kg CO₂', false),
  ];

  @override
  Widget build(BuildContext context) {
    final completed = _done.length;
    final total = _tasks.length;
    final pct = completed / total;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Thử thách hôm nay', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('🔥 Streak: 15', style: TextStyle(
              fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w700, color: _green,
            )),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Progress card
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Text('Tiến độ hôm nay', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 14, color: Colors.white70,
                    )),
                    const Spacer(),
                    Text('$completed/$total nhiệm vụ', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white,
                    )),
                  ]),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: pct, minHeight: 10,
                      backgroundColor: Colors.white.withAlpha(51),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Text('🌿 CO₂ tiết kiệm: ', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, color: Colors.white70,
                    )),
                    Text('-${(completed * 0.74).toStringAsFixed(1)} kg', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white,
                    )),
                  ]),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Nhiệm vụ trong ngày', style: TextStyle(
                fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
              )),
            ),
            const SizedBox(height: 12),

            ..._tasks.asMap().entries.map((e) {
              final i = e.key;
              final t = e.value;
              final done = _done.contains(i);
              return GestureDetector(
                onTap: () => setState(() {
                  if (done) _done.remove(i); else _done.add(i);
                }),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: done ? const Color(0xFFE8F5E9) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: done ? _green : const Color(0xFFE0E0E0),
                      width: 1.5,
                    ),
                  ),
                  child: Row(children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: done ? _green.withAlpha(26) : const Color(0xFFF5F5F5),
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: Text(t.emoji, style: const TextStyle(fontSize: 22))),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: done ? _dark : const Color(0xFF424242),
                          decoration: done ? TextDecoration.lineThrough : null,
                        )),
                        const SizedBox(height: 3),
                        Text(t.saving, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 11,
                          color: done ? _green : const Color(0xFF9E9E9E),
                          fontWeight: FontWeight.w600,
                        )),
                      ],
                    )),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 26, height: 26,
                      decoration: BoxDecoration(
                        color: done ? _green : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(color: done ? _green : const Color(0xFFBDBDBD), width: 2),
                      ),
                      child: done ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                    ),
                  ]),
                ),
              );
            }),

            const SizedBox(height: 20),
            if (completed == total)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Text('🎉', style: TextStyle(fontSize: 48)),
                    SizedBox(height: 8),
                    Text('Bạn đã hoàn thành hôm nay!', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white,
                    )),
                    SizedBox(height: 4),
                    Text('+50 EcoPoints được thêm vào tài khoản', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Colors.white70,
                    )),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DTask {
  final String emoji, name, saving;
  final bool defaultDone;
  const _DTask(this.emoji, this.name, this.saving, this.defaultDone);
}
