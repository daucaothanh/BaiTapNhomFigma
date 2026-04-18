import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Feedback Screen (Screen 60)
// ============================================================

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});
  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _rating = 0;
  int _selCategory = 0;
  final _msgCtrl = TextEditingController();
  bool _submitted = false;

  static const _categories = ['🐛 Lỗi', '💡 Gợi ý', '❤️ Yêu thích', '❓ Câu hỏi', '📦 Khác'];

  @override
  void dispose() { _msgCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return Scaffold(
        backgroundColor: const Color(0xFFF2F8F2),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 72)),
              const SizedBox(height: 16),
              const Text('Cảm ơn bạn!', style: TextStyle(
                fontFamily: 'Inter', fontSize: 24, fontWeight: FontWeight.w800, color: _dark,
              )),
              const SizedBox(height: 8),
              const Text('Phản hồi của bạn giúp EcoTrack\ntốt hơn mỗi ngày 🌿', textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 14, color: Color(0xFF666666))),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Về trang chủ', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Phản hồi & Góp ý', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Rating
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  const Text('Bạn đánh giá EcoTrack thế nào?', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
                  )),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) => GestureDetector(
                      onTap: () => setState(() => _rating = i + 1),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Icon(
                          i < _rating ? Icons.star_rounded : Icons.star_border_rounded,
                          color: const Color(0xFFFDD835),
                          size: 40,
                        ),
                      ),
                    )),
                  ),
                  if (_rating > 0) ...[
                    const SizedBox(height: 8),
                    Text(['', 'Không tốt 😞', 'Tạm được 😐', 'Khá tốt 🙂', 'Tốt 😊', 'Tuyệt vời! 🤩'][_rating],
                        style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                            color: _rating >= 4 ? _green : const Color(0xFF9E9E9E),
                            fontWeight: FontWeight.w600)),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),
            const Text('Loại phản hồi', style: TextStyle(
              fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
            )),
            const SizedBox(height: 10),

            Wrap(
              spacing: 8, runSpacing: 8,
              children: _categories.asMap().entries.map((e) {
                final sel = e.key == _selCategory;
                return GestureDetector(
                  onTap: () => setState(() => _selCategory = e.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? _green : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: sel ? _green : const Color(0xFFE0E0E0)),
                    ),
                    child: Text(e.value, style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600,
                      color: sel ? Colors.white : const Color(0xFF666666),
                    )),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),
            const Text('Chi tiết', style: TextStyle(
              fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: _dark,
            )),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: TextField(
                controller: _msgCtrl,
                maxLines: 5,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 14),
                decoration: const InputDecoration(
                  hintText: 'Chia sẻ ý kiến của bạn để giúp chúng tôi cải thiện EcoTrack...',
                  hintStyle: TextStyle(fontFamily: 'Inter', fontSize: 13, color: Color(0xFFBDBDBD)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity, height: 52,
              child: ElevatedButton(
                onPressed: _rating == 0 ? null : () => setState(() => _submitted = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _green,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: const Color(0xFFBDBDBD),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Gửi phản hồi', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
                )),
              ),
            ),
            if (_rating == 0)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Center(child: Text('Vui lòng chọn số sao trước', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E),
                ))),
              ),
          ],
        ),
      ),
    );
  }
}
