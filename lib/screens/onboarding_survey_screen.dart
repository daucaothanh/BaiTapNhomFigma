import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Onboarding Survey / Quiz Screen (Screen 47)
// ============================================================

class OnboardingSurveyScreen extends StatefulWidget {
  const OnboardingSurveyScreen({super.key});
  @override
  State<OnboardingSurveyScreen> createState() => _OnboardingSurveyScreenState();
}

class _OnboardingSurveyScreenState extends State<OnboardingSurveyScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  int _step = 0;
  final Map<int, dynamic> _answers = {};

  static const List<_Question> _questions = [
    _Question('Bạn quan tâm nhất đến điều gì?', _QType.single, [
      '🌱 Thay đổi lối sống', '🚗 Di chuyển xanh',
      '🍽 Ăn uống bền vững', '♻️ Tái chế & rác thải',
    ]),
    _Question('Mỗi ngày bạn đi bao xa bằng phương tiện cơ giới?', _QType.single, [
      '< 5km', '5-20km', '20-50km', '> 50km',
    ]),
    _Question('Bạn ăn chay bao nhiêu ngày/tuần?', _QType.single, [
      'Không bao giờ', '1-2 ngày', '3-5 ngày', 'Mỗi ngày',
    ]),
    _Question('Bạn muốn tham gia những hoạt động nào? (chọn nhiều)', _QType.multi, [
      '🌳 Trồng cây', '♻️ Tái chế', '🚴 Thử thách xe đạp',
      '🥗 Ăn chay', '💧 Tiết kiệm nước', '☀️ Năng lượng sạch',
    ]),
    _Question('Mục tiêu hàng ngày của bạn là?', _QType.single, [
      '< 3kg CO₂ (Xuất sắc)', '3-5kg CO₂ (Tốt)',
      '5-7kg CO₂ (Trung bình)', '> 7kg CO₂ (Cần cải thiện)',
    ]),
  ];

  bool get _canNext {
    if (_answers[_step] == null) return false;
    if (_questions[_step].type == _QType.multi) {
      return (_answers[_step] as Set).isNotEmpty;
    }
    return true;
  }

  void _next() {
    if (_step < _questions.length - 1) {
      setState(() => _step++);
    } else {
      Navigator.of(context).pushReplacementNamed('/choose-goal');
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_step];
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(child: Column(children: [
        // Progress
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Row(children: [
            if (_step > 0) GestureDetector(
              onTap: () => setState(() => _step--),
              child: const Icon(Icons.arrow_back_ios_new, size: 18, color: _primaryGreen)),
            Expanded(child: Padding(
              padding: EdgeInsets.only(left: _step > 0 ? 12 : 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Câu ${_step + 1}/${_questions.length}', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E))),
                  Text('${((_step + 1) / _questions.length * 100).round()}%',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                          fontWeight: FontWeight.w700, color: _primaryGreen)),
                ]),
                const SizedBox(height: 6),
                ClipRRect(borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (_step + 1) / _questions.length, minHeight: 6,
                    backgroundColor: const Color(0xFFDCEDC8),
                    valueColor: const AlwaysStoppedAnimation<Color>(_primaryGreen))),
              ]),
            )),
          ]),
        ),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('🌱', style: TextStyle(fontSize: 44)),
            const SizedBox(height: 16),
            Text(q.question, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 22, fontWeight: FontWeight.w900, color: _darkGreen, height: 1.3)),
            if (q.type == _QType.multi)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text('Có thể chọn nhiều đáp án', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13, color: Color(0xFF9E9E9E)))),
            const SizedBox(height: 28),

            // Answer options
            ...q.options.asMap().entries.map((e) {
              final i = e.key; final opt = e.value;
              bool selected;
              if (q.type == _QType.single) {
                selected = _answers[_step] == i;
              } else {
                selected = (_answers[_step] as Set? ?? {}).contains(i);
              }
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (q.type == _QType.single) {
                      _answers[_step] = i;
                    } else {
                      final set = (_answers[_step] as Set<int>? ?? <int>{});
                      if (set.contains(i)) set.remove(i); else set.add(i);
                      _answers[_step] = set;
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  decoration: BoxDecoration(
                    color: selected ? const Color(0xFFE8F5E9) : _white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: selected ? _primaryGreen : const Color(0xFFE0E0E0),
                      width: selected ? 2 : 1),
                    boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)],
                  ),
                  child: Row(children: [
                    Expanded(child: Text(opt, style: TextStyle(fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? _darkGreen : const Color(0xFF444444)))),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 22, height: 22,
                      decoration: BoxDecoration(
                        shape: q.type == _QType.single ? BoxShape.circle : BoxShape.rectangle,
                        borderRadius: q.type == _QType.multi ? BorderRadius.circular(6) : null,
                        color: selected ? _primaryGreen : _white,
                        border: Border.all(
                          color: selected ? _primaryGreen : const Color(0xFFCFCFCF), width: 2)),
                      child: selected ? const Icon(Icons.check_rounded,
                          color: Colors.white, size: 14) : null,
                    ),
                  ]),
                ),
              );
            }),
          ]),
        )),

        // CTA
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: SizedBox(width: double.infinity, height: 56,
            child: ElevatedButton(
              onPressed: _canNext ? _next : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _canNext ? _primaryGreen : const Color(0xFFCFCFCF),
                foregroundColor: _white, elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
              child: Text(_step == _questions.length - 1 ? 'Hoàn thành 🎉' : 'Tiếp theo',
                  style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 16, fontWeight: FontWeight.w700)),
            )),
        ),
      ])),
    );
  }
}

enum _QType { single, multi }
class _Question {
  final String question;
  final _QType type;
  final List<String> options;
  const _Question(this.question, this.type, this.options);
}
