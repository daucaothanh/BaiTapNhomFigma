import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Save Post Screen (Screen 74)
// Bài viết đã lưu / Bookmark
// ============================================================

class SavedPostsScreen extends StatefulWidget {
  const SavedPostsScreen({super.key});
  @override
  State<SavedPostsScreen> createState() => _SavedPostsScreenState();
}

class _SavedPostsScreenState extends State<SavedPostsScreen>
    with SingleTickerProviderStateMixin {
  static const _green     = Color(0xFF386641);
  static const _darkGreen = Color(0xFF2D5236);
  static const _bgLight   = Color(0xFFF2F8F2);

  late final TabController _tab;
  final Set<int> _liked = {};
  final Set<int> _saved = {0, 1, 2, 3};

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  static const List<_SavedPost> _posts = [
    _SavedPost('Minh Khoa', '🚴',
        'Bí quyết đạp xe an toàn trong thành phố – 5 mẹo mình áp dụng mỗi ngày 🚴🌿',
        '2 ngày trước', 142, 24, '#XeĐạp'),
    _SavedPost('Hương Giang', '🥗',
        'Công thức cơm chay ngon tuyệt mà chỉ tốn 15 phút! Share cho mọi người 🌱',
        '1 tuần trước', 289, 47, '#ĂnChay'),
    _SavedPost('Lan Anh', '🌳',
        'Hướng dẫn tự làm phân bón hữu cơ từ vỏ rau củ tại nhà! Tiết kiệm và thân thiện 🌿',
        '2 tuần trước', 78, 12, '#TáiChế'),
    _SavedPost('Nam Hải', '💧',
        'Top 7 cách tiết kiệm nước đơn giản mình đã thử và thấy hiệu quả thực sự 💧',
        '1 tháng trước', 56, 8, '#TiếtKiệmNước'),
  ];

  static const List<_Collection> _collections = [
    _Collection('🌿', 'Mẹo sống xanh', 12),
    _Collection('🥗', 'Công thức chay', 8),
    _Collection('🚴', 'Di chuyển xanh', 5),
    _Collection('♻️', 'Tái chế sáng tạo', 7),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _darkGreen, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Đã lưu', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18,
          fontWeight: FontWeight.w800, color: _darkGreen,
        )),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, color: _green, size: 24),
            onPressed: () => _showNewCollectionDialog(context),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Container(
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFDCEDC8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(
                  color: _green, borderRadius: BorderRadius.circular(8),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: _darkGreen,
                labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600),
                tabs: const [Tab(text: 'Tất cả bài lưu'), Tab(text: 'Bộ sưu tập')],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          _buildAllSaved(context),
          _buildCollections(context),
        ],
      ),
    );
  }

  Widget _buildAllSaved(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      itemCount: _posts.length,
      itemBuilder: (_, i) {
        final p = _posts[i];
        final isSaved = _saved.contains(i);
        final isLiked = _liked.contains(i);
        return GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/post-detail'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                child: Row(children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: const Color(0xFFE8F5E9),
                    child: Text(p.emoji, style: const TextStyle(fontSize: 18)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.author, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 13,
                      fontWeight: FontWeight.w700, color: _darkGreen,
                    )),
                    Text(p.time, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                    )),
                  ])),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _green.withAlpha(26),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(p.tag, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 10,
                      fontWeight: FontWeight.w600, color: _green,
                    )),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => setState(() {
                      if (isSaved) _saved.remove(i); else _saved.add(i);
                    }),
                    child: Icon(
                      isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      color: isSaved ? _green : const Color(0xFF9E9E9E),
                      size: 20,
                    ),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(p.content, style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 14,
                  color: Color(0xFF3D3D3D), height: 1.5,
                ), maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(height: 10),
              const Divider(color: Color(0xFFF0F0F0), height: 1),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(children: [
                  _actionBtn(
                    isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    '${p.likes + (isLiked ? 1 : 0)}',
                    isLiked ? Colors.redAccent : const Color(0xFF9E9E9E),
                    () => setState(() { if (isLiked) _liked.remove(i); else _liked.add(i); }),
                  ),
                  _actionBtn(Icons.chat_bubble_outline_rounded, '${p.comments}',
                      const Color(0xFF9E9E9E),
                      () => Navigator.of(context).pushNamed('/post-detail')),
                  _actionBtn(Icons.share_rounded, 'Chia sẻ',
                      const Color(0xFF9E9E9E), () {}),
                ]),
              ),
            ]),
          ),
        );
      },
    );
  }

  Widget _buildCollections(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.1,
      ),
      itemCount: _collections.length + 1,
      itemBuilder: (_, i) {
        if (i == _collections.length) {
          return GestureDetector(
            onTap: () => _showNewCollectionDialog(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE0E0E0), style: BorderStyle.solid, width: 1.5),
              ),
              child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.add_rounded, size: 32, color: Color(0xFF9E9E9E)),
                SizedBox(height: 6),
                Text('Tạo bộ mới', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 12,
                  fontWeight: FontWeight.w600, color: Color(0xFF9E9E9E),
                )),
              ]),
            ),
          );
        }
        final c = _collections[i];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
          ),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(c.emoji, style: const TextStyle(fontSize: 36)),
            const SizedBox(height: 8),
            Text(c.name, style: const TextStyle(
              fontFamily: 'Inter', fontSize: 13,
              fontWeight: FontWeight.w700, color: _darkGreen,
            )),
            const SizedBox(height: 4),
            Text('${c.count} bài', style: const TextStyle(
              fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
            )),
          ]),
        );
      },
    );
  }

  Widget _actionBtn(IconData icon, String label, Color color, VoidCallback onTap) =>
    Expanded(child: GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: color)),
        ]),
      ),
    ));

  void _showNewCollectionDialog(BuildContext context) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Tạo bộ sưu tập mới', style: TextStyle(
          fontFamily: 'Inter', fontWeight: FontWeight.w700, color: _darkGreen,
        )),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: const TextStyle(fontFamily: 'Inter', fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Tên bộ sưu tập...',
            filled: true, fillColor: const Color(0xFFF5F5F5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Huỷ', style: TextStyle(fontFamily: 'Inter', color: Color(0xFF9E9E9E))),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: _green, foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Tạo', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _SavedPost {
  final String author, emoji, content, time, tag;
  final int likes, comments;
  const _SavedPost(this.author, this.emoji, this.content, this.time, this.likes, this.comments, this.tag);
}

class _Collection {
  final String emoji, name;
  final int count;
  const _Collection(this.emoji, this.name, this.count);
}
