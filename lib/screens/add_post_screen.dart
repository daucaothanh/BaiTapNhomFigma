import 'package:flutter/material.dart';
import 'post_published_screen.dart';

// ============================================================
// EcoTrack – Add Post Screen (Screen 32)
// Tạo bài đăng cộng đồng
// ============================================================

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});
  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  final _contentCtrl = TextEditingController();
  int _selectedActivity = -1;
  final Set<String> _selectedTags = {};
  bool _addLocation = false;

  static const List<_Activity> _activities = [
    _Activity('🚴', 'Đi xe đạp',     Color(0xFF29B6F6)),
    _Activity('🥗', 'Ăn chay',        Color(0xFF66BB6A)),
    _Activity('♻️', 'Tái chế',        Color(0xFF7E57C2)),
    _Activity('🌳', 'Trồng cây',      Color(0xFF2E7D32)),
    _Activity('💧', 'Tiết kiệm nước', Color(0xFF00ACC1)),
    _Activity('⚡', 'Tiết kiệm điện', Color(0xFFFDD835)),
    _Activity('🚶', 'Đi bộ',          Color(0xFFFF7043)),
    _Activity('🛒', 'Mua đồ cũ',      Color(0xFFEC407A)),
  ];

  static const List<String> _tags = [
    '#SốngXanh', '#GiảmCO2', '#EcoLife', '#MẹoXanh',
    '#TáiChế', '#ĂnChay', '#XeĐạp', '#TiếtKiệmNước',
  ];

  int get _charCount => _contentCtrl.text.length;

  @override
  void dispose() { _contentCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // Header
          Container(
            color: _white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Text('Huỷ', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 14, color: Color(0xFF9E9E9E), fontWeight: FontWeight.w500)),
              ),
              const Spacer(),
              const Text('Tạo bài đăng', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  if (_contentCtrl.text.trim().isNotEmpty) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const PostPublishedScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('⚠️ Vui lòng nhập nội dung bài đăng'),
                        backgroundColor: Color(0xFFF57C00),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _contentCtrl.text.trim().isNotEmpty
                      ? _primaryGreen
                      : const Color(0xFFB0BEC5),
                  foregroundColor: Colors.white, elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: Text(
                  'Đăng',
                  style: TextStyle(
                    fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700,
                    color: _contentCtrl.text.trim().isNotEmpty
                        ? Colors.white
                        : const Color(0xFFEEEEEE),
                  ),
                ),
              ),
            ]),
          ),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // User avatar + content area
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(width: 44, height: 44,
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF4CAF50), width: 2)),
                  child: const Center(child: Text('👤', style: TextStyle(fontSize: 22)))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Nguyễn Văn An', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const SizedBox(height: 2),
                  Row(children: [
                    const Icon(Icons.public_rounded, size: 12, color: Color(0xFF9E9E9E)),
                    const SizedBox(width: 3),
                    const Text('Công khai', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 11, color: Color(0xFF9E9E9E))),
                  ]),
                ])),
              ]),
              const SizedBox(height: 16),

              // Text area
              Container(
                decoration: BoxDecoration(color: _white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE8F5E9), width: 1.2)),
                child: Column(children: [
                  TextField(
                    controller: _contentCtrl,
                    maxLines: 5,
                    maxLength: 500,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
                        color: Color(0xFF444444)),
                    decoration: const InputDecoration(
                      hintText: 'Chia sẻ hành động xanh hôm nay của bạn...',
                      hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(14),
                      counterText: '',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                    child: Row(children: [
                      Text('$_charCount/500', style: TextStyle(fontFamily: 'Inter',
                          fontSize: 11, color: _charCount > 450
                              ? const Color(0xFFE53935) : const Color(0xFF9E9E9E))),
                    ]),
                  ),
                ]),
              ),
              const SizedBox(height: 20),

              // Activity selector
              const Text('Gắn thẻ hoạt động', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8,
                children: List.generate(_activities.length, (i) {
                  final a = _activities[i];
                  final sel = _selectedActivity == i;
                  return GestureDetector(
                    onTap: () => setState(() =>
                    _selectedActivity = sel ? -1 : i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: sel ? a.color.withAlpha(26) : _white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: sel ? a.color : const Color(0xFFE0E0E0),
                            width: sel ? 1.8 : 1),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text(a.emoji, style: const TextStyle(fontSize: 16)),
                        const SizedBox(width: 6),
                        Text(a.name, style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                            fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                            color: sel ? a.color : const Color(0xFF555555))),
                      ]),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),

              // Tags
              const Text('Thêm hashtag', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8,
                children: _tags.map((tag) {
                  final sel = _selectedTags.contains(tag);
                  return GestureDetector(
                    onTap: () => setState(() {
                      if (sel) _selectedTags.remove(tag);
                      else _selectedTags.add(tag);
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: sel ? const Color(0xFFE8F5E9) : _white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: sel ? _primaryGreen : const Color(0xFFE0E0E0),
                          width: sel ? 1.5 : 1,
                        ),
                      ),
                      child: Text(tag, style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                          fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                          color: sel ? _primaryGreen : const Color(0xFF666666))),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Extra options
              Container(
                decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFEEEEEE))),
                child: Column(children: [
                  _optionTile(Icons.photo_library_outlined, 'Thêm ảnh', Colors.blue, () {}),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _toggleTile(Icons.location_on_outlined, 'Thêm vị trí',
                      Colors.red, _addLocation, (v) => setState(() => _addLocation = v)),
                ]),
              ),

              if (_addLocation) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Row(children: [
                    Icon(Icons.location_on_rounded, color: _primaryGreen, size: 18),
                    SizedBox(width: 8),
                    Text('Hoàn Kiếm, Hà Nội', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 13, fontWeight: FontWeight.w600, color: _primaryGreen)),
                  ]),
                ),
              ],
            ]),
          )),
        ]),
      ),
    );
  }

  Widget _optionTile(IconData icon, String label, Color color, VoidCallback onTap) =>
      InkWell(onTap: onTap, child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D))),
        ]),
      ));

  Widget _toggleTile(IconData icon, String label, Color color,
      bool value, ValueChanged<bool> onChanged) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D)))),
          Switch(value: value, onChanged: onChanged,
              activeThumbColor: _primaryGreen, activeTrackColor: const Color(0xFFA5D6A7)),
        ]),
      );
}

class _Activity { final String emoji, name; final Color color;
  const _Activity(this.emoji, this.name, this.color); }
