import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Search Screen (Screen 26)
// ============================================================

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  final _ctrl = TextEditingController();
  String _query = '';
  int _filterIdx = 0;

  static const List<String> _filters = ['Tất cả', 'Người dùng', 'Thử thách', 'Bài viết'];

  static const List<_SResult> _results = [
    _SResult('👤', 'Phương Linh', '@EcoQueen_Linh · 4,820 điểm', _SType.user),
    _SResult('🥗', '7 Ngày Thuần Chay', 'Thử thách · 1,248 người tham gia', _SType.challenge),
    _SResult('💡', '10 Thói Quen Nhỏ Giảm CO₂', 'Bài viết · 1.2K lượt xem', _SType.article),
    _SResult('👤', 'Minh Khoa', '@EcoHero_Khoa · 4,215 điểm', _SType.user),
    _SResult('🚴', 'Tour De Xanh', 'Thử thách · 890 người tham gia', _SType.challenge),
    _SResult('👤', 'Hương Giang', '@EcoGirl_Giang · 3,890 điểm', _SType.user),
    _SResult('🌳', 'Trồng cây cùng nhau', 'Thử thách · 320 người tham gia', _SType.challenge),
    _SResult('💡', 'Tái chế đúng cách như thế nào?', 'Bài viết · 876 lượt xem', _SType.article),
  ];

  static const List<String> _trending = [
    '#ĂnChay', '#GiảmCO2', '#XeĐạp', '#TáiChế', '#TiếtKiệmNước',
    '#SốngXanh', '#MẹoXanh', '#TrồngCây',
  ];

  static const List<String> _recentSearches = [
    'phương linh', '7 ngày thuần chay', 'tái chế',
  ];

  List<_SResult> get _filtered {
    final q = _query.toLowerCase();
    return _results.where((r) {
      final matchQuery = q.isEmpty || r.title.toLowerCase().contains(q)
          || r.subtitle.toLowerCase().contains(q);
      if (!matchQuery) return false;
      if (_filterIdx == 0) return true;
      if (_filterIdx == 1) return r.type == _SType.user;
      if (_filterIdx == 2) return r.type == _SType.challenge;
      if (_filterIdx == 3) return r.type == _SType.article;
      return true;
    }).toList();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // ── Search Bar Row ─────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.arrow_back_ios_new, size: 20, color: _primaryGreen),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: _white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFB2DFDB), width: 1.5),
                    boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 6)],
                  ),
                  child: TextField(
                    controller: _ctrl,
                    autofocus: true,
                    onChanged: (v) => setState(() => _query = v),
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: _darkGreen),
                    decoration: InputDecoration(
                      hintText: 'Tìm người dùng, thử thách...',
                      hintStyle: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                      prefixIcon: const Icon(Icons.search_rounded, color: _primaryGreen, size: 20),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.close_rounded, size: 18, color: Color(0xFF9E9E9E)),
                        onPressed: () { _ctrl.clear(); setState(() => _query = ''); },
                      ) : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
            ]),
          ),

          // ── Filter Chips ───────────────────────────────────
          if (_query.isNotEmpty) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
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
                      border: Border.all(
                        color: _filterIdx == i ? _primaryGreen : const Color(0xFFE0E0E0),
                      ),
                    ),
                    child: Text(_filters[i], style: TextStyle(
                      fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600,
                      color: _filterIdx == i ? Colors.white : const Color(0xFF555555),
                    )),
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 8),
          Expanded(child: _query.isEmpty ? _buildDiscover() : _buildResults()),
        ]),
      ),
    );
  }

  Widget _buildDiscover() => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Recent searches
      if (_recentSearches.isNotEmpty) ...[
        Row(children: [
          const Text('Tìm kiếm gần đây', style: TextStyle(fontFamily: 'Inter',
              fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
          const Spacer(),
          TextButton(onPressed: () {}, child: const Text('Xóa tất cả',
              style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: _primaryGreen))),
        ]),
        const SizedBox(height: 8),
        ..._recentSearches.map((s) => ListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.history_rounded, color: Color(0xFF9E9E9E), size: 20),
          title: Text(s, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
              color: Color(0xFF444444))),
          trailing: const Icon(Icons.north_west_rounded, size: 16, color: Color(0xFF9E9E9E)),
          onTap: () => setState(() { _ctrl.text = s; _query = s; }),
        )),
        const Divider(color: Color(0xFFEEEEEE)),
        const SizedBox(height: 8),
      ],

      // Trending
      const Text('Xu hướng', style: TextStyle(fontFamily: 'Inter',
          fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8,
        children: _trending.map((tag) => GestureDetector(
          onTap: () => setState(() { _ctrl.text = tag; _query = tag; }),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFDCEDC8), width: 1.2),
            ),
            child: Text(tag, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                fontWeight: FontWeight.w600, color: _primaryGreen)),
          ),
        )).toList(),
      ),
      const SizedBox(height: 24),

      // Suggested users
      const Text('Gợi ý theo dõi', style: TextStyle(fontFamily: 'Inter',
          fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
      const SizedBox(height: 10),
      ..._results.where((r) => r.type == _SType.user).map((r) => _buildResultTile(r)),
    ]),
  );

  Widget _buildResults() {
    final res = _filtered;
    if (res.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('🔍', style: TextStyle(fontSize: 48)),
      const SizedBox(height: 12),
      Text('Không tìm thấy "$_query"', style: const TextStyle(fontFamily: 'Inter',
          fontSize: 15, color: Color(0xFF9E9E9E))),
    ]));
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      itemCount: res.length,
      itemBuilder: (_, i) => _buildResultTile(res[i]),
    );
  }

  Widget _buildResultTile(_SResult r) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      leading: Container(
        width: 46, height: 46,
        decoration: BoxDecoration(color: r.type.bgColor, borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text(r.emoji, style: const TextStyle(fontSize: 22))),
      ),
      title: Text(r.title, style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
          fontWeight: FontWeight.w700, color: _darkGreen)),
      subtitle: Text(r.subtitle, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 11, color: Color(0xFF9E9E9E))),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: r.type.chipColor,
            borderRadius: BorderRadius.circular(8)),
        child: Text(r.type.label, style: TextStyle(fontFamily: 'Inter', fontSize: 10,
            fontWeight: FontWeight.w700, color: r.type.chipTextColor)),
      ),
      onTap: () {},
    ),
  );
}

enum _SType { user, challenge, article }
extension _STypeX on _SType {
  String get label {
    switch (this) {
      case _SType.user:      return 'Người dùng';
      case _SType.challenge: return 'Thử thách';
      case _SType.article:   return 'Bài viết';
    }
  }
  Color get bgColor {
    switch (this) {
      case _SType.user:      return const Color(0xFFE8F5E9);
      case _SType.challenge: return const Color(0xFFE3F2FD);
      case _SType.article:   return const Color(0xFFFFF9C4);
    }
  }
  Color get chipColor {
    switch (this) {
      case _SType.user:      return const Color(0xFFE8F5E9);
      case _SType.challenge: return const Color(0xFFE3F2FD);
      case _SType.article:   return const Color(0xFFFFF9C4);
    }
  }
  Color get chipTextColor {
    switch (this) {
      case _SType.user:      return const Color(0xFF386641);
      case _SType.challenge: return const Color(0xFF1976D2);
      case _SType.article:   return const Color(0xFFF9A825);
    }
  }
}

class _SResult {
  final String emoji, title, subtitle;
  final _SType type;
  const _SResult(this.emoji, this.title, this.subtitle, this.type);
}
