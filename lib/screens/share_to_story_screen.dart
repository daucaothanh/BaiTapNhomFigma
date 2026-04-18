import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Share to Story Screen (Screen 76)
// Chia sẻ lên Story / Trạng thái ngắn
// ============================================================

class ShareToStoryScreen extends StatefulWidget {
  const ShareToStoryScreen({super.key});
  @override
  State<ShareToStoryScreen> createState() => _ShareToStoryScreenState();
}

class _ShareToStoryScreenState extends State<ShareToStoryScreen> {
  static const _green     = Color(0xFF386641);

  int _selectedBg = 0;
  int _selectedEmoji = 0;
  bool _shared = false;

  static const List<List<Color>> _bgs = [
    [Color(0xFF1B5E20), Color(0xFF4CAF50)],
    [Color(0xFF0D47A1), Color(0xFF42A5F5)],
    [Color(0xFF4A148C), Color(0xFFCE93D8)],
    [Color(0xFFB71C1C), Color(0xFFEF9A9A)],
    [Color(0xFFE65100), Color(0xFFFFCC80)],
    [Color(0xFF1A237E), Color(0xFF7C4DFF)],
  ];

  static const List<String> _emojis = ['🌿','🚴','🥗','♻️','🌳','💧','⚡','🛒'];
  static const List<String> _texts  = [
    'Hành tinh cần bạn! 🌍',
    'Sống xanh từ hôm nay ♻️',
    'Mỗi hành động nhỏ – tác động lớn 🌱',
    'Cùng nhau vì Trái Đất xanh 💚',
  ];
  int _selectedText = 0;

  @override
  Widget build(BuildContext context) {
    if (_shared) return _buildSuccess(context);
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white, size: 22),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Tạo Story', style: TextStyle(
          fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white,
        )),
        actions: [
          TextButton(
            onPressed: () => setState(() => _shared = true),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: _green, borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Đăng Story', style: TextStyle(
                fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white,
              )),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(children: [
        // ── Story Preview ────────────────────────────────────
        Expanded(
          child: Center(
            child: AspectRatio(
              aspectRatio: 9 / 16,
              child: Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _bgs[_selectedBg],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(
                    color: _bgs[_selectedBg][0].withAlpha(102),
                    blurRadius: 24, offset: const Offset(0, 8),
                  )],
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(_emojis[_selectedEmoji], style: const TextStyle(fontSize: 72)),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(_texts[_selectedText],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 22,
                        fontWeight: FontWeight.w900, color: Colors.white, height: 1.3,
                      )),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('via EcoTrack 🌱', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, color: Colors.white, fontWeight: FontWeight.w600,
                    )),
                  ),
                ]),
              ),
            ),
          ),
        ),

        // ── Customization panel ──────────────────────────────
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1A1A1A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            // Background picker
            const Align(alignment: Alignment.centerLeft,
              child: Text('Nền', style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white60))),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _bgs.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => setState(() => _selectedBg = i),
                  child: Container(
                    width: 44, height: 44,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: _bgs[i]),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _selectedBg == i ? Colors.white : Colors.transparent, width: 2.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Emoji picker
            const Align(alignment: Alignment.centerLeft,
              child: Text('Biểu tượng', style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white60))),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _emojis.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => setState(() => _selectedEmoji = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 44, height: 44,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: _selectedEmoji == i ? Colors.white.withAlpha(51) : Colors.white.withAlpha(20),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _selectedEmoji == i ? Colors.white60 : Colors.transparent, width: 1.5,
                      ),
                    ),
                    child: Center(child: Text(_emojis[i], style: const TextStyle(fontSize: 22))),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Text picker
            const Align(alignment: Alignment.centerLeft,
              child: Text('Văn bản', style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white60))),
            const SizedBox(height: 8),
            SizedBox(
              height: 36,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _texts.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => setState(() => _selectedText = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: _selectedText == i ? _green : Colors.white.withAlpha(20),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: Text(_texts[i], style: TextStyle(
                      fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w600,
                      color: _selectedText == i ? Colors.white : Colors.white60,
                    ))),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _buildSuccess(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF111111),
    body: Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          width: 90, height: 90,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: _bgs[_selectedBg]),
            shape: BoxShape.circle,
          ),
          child: const Center(child: Text('✓', style: TextStyle(
            fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white,
          ))),
        ),
        const SizedBox(height: 20),
        const Text('Story đã được đăng!', style: TextStyle(
          fontFamily: 'Inter', fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white,
        )),
        const SizedBox(height: 8),
        const Text('Story của bạn sẽ hiển thị trong 24 giờ', style: TextStyle(
          fontFamily: 'Inter', fontSize: 13, color: Colors.white60,
        )),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          style: ElevatedButton.styleFrom(
            backgroundColor: _green, foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          ),
          child: const Text('Xong', style: TextStyle(
            fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700,
          )),
        ),
      ]),
    ),
  );
}
