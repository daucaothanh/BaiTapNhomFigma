import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Tips & Articles List Screen (Screen 31)
// ============================================================

class TipsListScreen extends StatefulWidget {
  const TipsListScreen({super.key});
  @override
  State<TipsListScreen> createState() => _TipsListScreenState();
}

class _TipsListScreenState extends State<TipsListScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  int _selectedCat = 0;
  static const List<String> _cats = ['Tất cả', '🌱 Lối sống', '🚗 Di chuyển', '🍽 Ăn uống', '⚡ Năng lượng'];

  static const List<_Article> _articles = [
    _Article('10 Thói Quen Nhỏ Giảm CO₂', '🌱 Lối sống', '5 phút', '1.2K', true, Color(0xFF4CAF50)),
    _Article('Đạp xe thay ô tô: Thực tế hay lý tưởng?', '🚗 Di chuyển', '4 phút', '867', false, Color(0xFF29B6F6)),
    _Article('Ăn chay 1 ngày/tuần ảnh hưởng như thế nào?', '🍽 Ăn uống', '6 phút', '2.1K', true, Color(0xFF66BB6A)),
    _Article('Tắt standby: Tiết kiệm 10% hoá đơn điện', '⚡ Năng lượng', '3 phút', '543', false, Color(0xFFFDD835)),
    _Article('Hướng dẫn phân loại rác đúng cách', '🌱 Lối sống', '7 phút', '1.8K', false, Color(0xFF7E57C2)),
    _Article('Xe buýt điện Hà Nội: Trải nghiệm thực tế', '🚗 Di chuyển', '5 phút', '934', false, Color(0xFF29B6F6)),
    _Article('Top 5 siêu thực phẩm xanh cho người bận rộn', '🍽 Ăn uống', '4 phút', '1.4K', true, Color(0xFF66BB6A)),
    _Article('Pin mặt trời có thực sự đáng đầu tư?', '⚡ Năng lượng', '8 phút', '702', false, Color(0xFFFDD835)),
  ];

  List<_Article> get _filtered => _selectedCat == 0
      ? _articles
      : _articles.where((a) => a.category == _cats[_selectedCat]).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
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
              const Text('Bài viết & Mẹo', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/search'),
                child: const Icon(Icons.search_rounded, color: _primaryGreen, size: 24),
              ),
            ]),
          ),

          // Featured banner
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/article-detail'),
              child: Container(
                height: 140,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.all(18),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center, children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: Colors.white24,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Text('✨ Nổi bật tuần này', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 10,
                          fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                    const SizedBox(height: 8),
                    const Text('10 Thói Quen Nhỏ\nGiảm CO₂ Hiệu Quả', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w800,
                        color: Colors.white, height: 1.2)),
                    const SizedBox(height: 6),
                    const Text('5 phút đọc · 1.2K lượt xem', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 11, color: Colors.white70)),
                  ])),
                  const Text('🌿', style: TextStyle(fontSize: 64)),
                ]),
              ),
            ),
          ),

          // Category filter
          const SizedBox(height: 14),
          SizedBox(height: 36, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _cats.length,
            itemBuilder: (_, i) => GestureDetector(
              onTap: () => setState(() => _selectedCat = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: _selectedCat == i ? _primaryGreen : _white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _selectedCat == i ? _primaryGreen : const Color(0xFFE0E0E0)),
                ),
                child: Text(_cats[i], style: TextStyle(
                  fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600,
                  color: _selectedCat == i ? Colors.white : const Color(0xFF555555))),
              ),
            ),
          )),

          // Article list
          Expanded(child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            itemCount: _filtered.length,
            itemBuilder: (_, i) {
              final a = _filtered[i];
              return GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/article-detail'),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(color: _white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
                  child: Row(children: [
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        color: a.color.withAlpha(30),
                        borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text(a.category.split(' ').first, style: const TextStyle(fontSize: 28)),
                        if (a.featured)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                            decoration: BoxDecoration(color: a.color,
                                borderRadius: BorderRadius.circular(4)),
                            child: const Text('HOT', style: TextStyle(fontFamily: 'Inter',
                                fontSize: 8, fontWeight: FontWeight.w800, color: Colors.white)),
                          ),
                      ]),
                    ),
                    Expanded(child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(a.category, style: TextStyle(fontFamily: 'Inter',
                            fontSize: 10, fontWeight: FontWeight.w600, color: a.color)),
                        const SizedBox(height: 3),
                        Text(a.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                                fontWeight: FontWeight.w700, color: _darkGreen, height: 1.3)),
                        const SizedBox(height: 6),
                        Row(children: [
                          Icon(Icons.access_time_rounded, size: 12, color: Colors.grey.shade400),
                          const SizedBox(width: 3),
                          Text(a.readTime, style: const TextStyle(fontFamily: 'Inter',
                              fontSize: 10, color: Color(0xFF9E9E9E))),
                          const SizedBox(width: 10),
                          Icon(Icons.remove_red_eye_outlined, size: 12, color: Colors.grey.shade400),
                          const SizedBox(width: 3),
                          Text(a.views, style: const TextStyle(fontFamily: 'Inter',
                              fontSize: 10, color: Color(0xFF9E9E9E))),
                        ]),
                      ]),
                    )),
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(Icons.chevron_right_rounded,
                          color: Color(0xFFBDBDBD), size: 20)),
                  ]),
                ),
              );
            },
          )),
        ]),
      ),
    );
  }
}

class _Article {
  final String title, category, readTime, views;
  final bool featured;
  final Color color;
  const _Article(this.title, this.category, this.readTime, this.views, this.featured, this.color);
}
