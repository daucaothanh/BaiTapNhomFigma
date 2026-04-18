import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Edit Post Screen (Screen 72)
// Chỉnh sửa bài đăng đã publish
// ============================================================

class EditPostScreen extends StatefulWidget {
  const EditPostScreen({super.key});
  @override
  State<EditPostScreen> createState() => _EditPostScreenState();
}

class _EditPostScreenState extends State<EditPostScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);

  final _contentCtrl = TextEditingController(
    text: 'Hôm nay mình đạp xe đến công ty, tiết kiệm được 1.05 kg CO₂ cho hành tinh! 🚴🌿 #EcoTrack #SốngXanh',
  );
  int _selectedActivity = 0;
  final Set<String> _selectedTags = {'#EcoTrack', '#SốngXanh'};
  bool _isChanged = false;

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
    '#EcoTrack', '#SốngXanh', '#GiảmCO2', '#EcoLife',
    '#MẹoXanh', '#TáiChế', '#ĂnChay', '#XeĐạp',
  ];

  @override
  void dispose() { _contentCtrl.dispose(); super.dispose(); }

  void _onChanged() {
    if (!_isChanged) setState(() => _isChanged = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // ── Header ───────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(children: [
              GestureDetector(
                onTap: () => _confirmDiscard(context),
                child: const Text('Huỷ', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 14,
                  color: Color(0xFF9E9E9E), fontWeight: FontWeight.w500,
                )),
              ),
              const Spacer(),
              const Text('Chỉnh sửa bài đăng', style: TextStyle(
                fontFamily: 'Inter', fontSize: 16,
                fontWeight: FontWeight.w700, color: _darkGreen,
              )),
              const Spacer(),
              AnimatedOpacity(
                opacity: _isChanged ? 1.0 : 0.5,
                duration: const Duration(milliseconds: 200),
                child: GestureDetector(
                  onTap: _isChanged ? () => _saveChanges(context) : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _isChanged ? _primaryGreen : const Color(0xFFB0BEC5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Lưu', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13,
                      fontWeight: FontWeight.w700, color: Colors.white,
                    )),
                  ),
                ),
              ),
            ]),
          ),

          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // Edit notice banner
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFFCC02).withAlpha(100)),
                ),
                child: const Row(children: [
                  Icon(Icons.edit_note_rounded, color: Color(0xFFF9A825), size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text(
                    'Bài đăng đã được chỉnh sửa sẽ hiển thị nhãn "Đã chỉnh sửa"',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF795548)),
                  )),
                ]),
              ),
              const SizedBox(height: 16),

              // User row
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF4CAF50), width: 2),
                  ),
                  child: const Center(child: Text('👤', style: TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 12),
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Nguyễn Văn An', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.w700, color: _darkGreen,
                  )),
                  SizedBox(height: 2),
                  Row(children: [
                    Icon(Icons.public_rounded, size: 12, color: Color(0xFF9E9E9E)),
                    SizedBox(width: 3),
                    Text('Công khai', style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E))),
                  ]),
                ]),
              ]),
              const SizedBox(height: 16),

              // Text area
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE8F5E9), width: 1.2),
                ),
                child: Column(children: [
                  TextField(
                    controller: _contentCtrl,
                    maxLines: 6,
                    maxLength: 500,
                    onChanged: (_) { _onChanged(); setState(() {}); },
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: Color(0xFF444444)),
                    decoration: const InputDecoration(
                      hintText: 'Nội dung bài đăng...',
                      hintStyle: TextStyle(color: Color(0xFF9E9E9E)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(14),
                      counterText: '',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                    child: Row(children: [
                      Text(
                        '${_contentCtrl.text.length}/500',
                        style: TextStyle(
                          fontFamily: 'Inter', fontSize: 11,
                          color: _contentCtrl.text.length > 450 ? Colors.red : const Color(0xFF9E9E9E),
                        ),
                      ),
                    ]),
                  ),
                ]),
              ),
              const SizedBox(height: 20),

              // Activity selector
              const Text('Gắn thẻ hoạt động', style: TextStyle(
                fontFamily: 'Inter', fontSize: 13,
                fontWeight: FontWeight.w700, color: _darkGreen,
              )),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: List.generate(_activities.length, (i) {
                  final a = _activities[i];
                  final sel = _selectedActivity == i;
                  return GestureDetector(
                    onTap: () { setState(() => _selectedActivity = i); _onChanged(); },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: sel ? a.color.withAlpha(26) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: sel ? a.color : const Color(0xFFE0E0E0),
                          width: sel ? 1.8 : 1,
                        ),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text(a.emoji, style: const TextStyle(fontSize: 16)),
                        const SizedBox(width: 6),
                        Text(a.name, style: TextStyle(
                          fontFamily: 'Inter', fontSize: 12,
                          fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                          color: sel ? a.color : const Color(0xFF555555),
                        )),
                      ]),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),

              // Tags
              const Text('Hashtag', style: TextStyle(
                fontFamily: 'Inter', fontSize: 13,
                fontWeight: FontWeight.w700, color: _darkGreen,
              )),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: _tags.map((tag) {
                  final sel = _selectedTags.contains(tag);
                  return GestureDetector(
                    onTap: () {
                      setState(() { if (sel) _selectedTags.remove(tag); else _selectedTags.add(tag); });
                      _onChanged();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: sel ? const Color(0xFFE8F5E9) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: sel ? _primaryGreen : const Color(0xFFE0E0E0),
                          width: sel ? 1.5 : 1,
                        ),
                      ),
                      child: Text(tag, style: TextStyle(
                        fontFamily: 'Inter', fontSize: 12,
                        fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                        color: sel ? _primaryGreen : const Color(0xFF666666),
                      )),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              // Delete post option
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFEEEEEE)),
                ),
                child: InkWell(
                  onTap: () => _confirmDelete(context),
                  borderRadius: BorderRadius.circular(14),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(children: [
                      Icon(Icons.delete_outline_rounded, color: Color(0xFFE53935), size: 20),
                      SizedBox(width: 12),
                      Text('Xoá bài đăng', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        fontWeight: FontWeight.w500, color: Color(0xFFE53935),
                      )),
                      Spacer(),
                      Icon(Icons.chevron_right_rounded, color: Color(0xFFCCCCCC), size: 20),
                    ]),
                  ),
                ),
              ),
            ]),
          )),
        ]),
      ),
    );
  }

  void _saveChanges(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Bài đăng đã được cập nhật!'),
        backgroundColor: Color(0xFF386641),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(milliseconds: 500), () {
      Navigator.of(context).pop();
    });
  }

  void _confirmDiscard(BuildContext context) {
    if (!_isChanged) { Navigator.of(context).pop(); return; }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Huỷ chỉnh sửa?', style: TextStyle(
          fontFamily: 'Inter', fontWeight: FontWeight.w700, color: _darkGreen,
        )),
        content: const Text('Các thay đổi chưa được lưu sẽ bị mất.', style: TextStyle(
          fontFamily: 'Inter', fontSize: 14, color: Color(0xFF666666),
        )),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tiếp tục chỉnh sửa', style: TextStyle(
              fontFamily: 'Inter', color: _primaryGreen,
            )),
          ),
          TextButton(
            onPressed: () { Navigator.of(context).pop(); Navigator.of(context).pop(); },
            child: const Text('Huỷ bỏ', style: TextStyle(
              fontFamily: 'Inter', color: Colors.red,
            )),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Xoá bài đăng?', style: TextStyle(
          fontFamily: 'Inter', fontWeight: FontWeight.w700, color: _darkGreen,
        )),
        content: const Text('Bài đăng sẽ bị xoá vĩnh viễn và không thể khôi phục.', style: TextStyle(
          fontFamily: 'Inter', fontSize: 14, color: Color(0xFF666666),
        )),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Huỷ', style: TextStyle(fontFamily: 'Inter', color: _primaryGreen)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('🗑️ Bài đăng đã được xoá'),
                  backgroundColor: Color(0xFFE53935),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53935),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Xoá', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _Activity { final String emoji, name; final Color color;
  const _Activity(this.emoji, this.name, this.color); }
