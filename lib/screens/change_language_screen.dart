import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Change Language Screen (Screen 46)
// ============================================================

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});
  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  String _selected = 'vi';

  static const List<_Language> _langs = [
    _Language('vi', '🇻🇳', 'Tiếng Việt', 'Vietnamese', true),
    _Language('en', '🇬🇧', 'English', 'Tiếng Anh', true),
    _Language('zh', '🇨🇳', '中文', 'Tiếng Trung', false),
    _Language('ja', '🇯🇵', '日本語', 'Tiếng Nhật', false),
    _Language('ko', '🇰🇷', '한국어', 'Tiếng Hàn', false),
    _Language('fr', '🇫🇷', 'Français', 'Tiếng Pháp', false),
    _Language('de', '🇩🇪', 'Deutsch', 'Tiếng Đức', false),
    _Language('es', '🇪🇸', 'Español', 'Tiếng Tây Ban Nha', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(child: Column(children: [
        // Header
        Container(color: _white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.of(context).pop(),
              child: const Row(children: [
                Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                SizedBox(width: 4),
                Text('Quay lại', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                    color: _primaryGreen, fontWeight: FontWeight.w500)),
              ])),
            const Spacer(),
            const Text('Ngôn ngữ', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Lưu', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 14, fontWeight: FontWeight.w700, color: _primaryGreen))),
          ])),

        const SizedBox(height: 8),

        // Note banner
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [
              Icon(Icons.info_outline_rounded, color: Color(0xFF1976D2), size: 18),
              SizedBox(width: 8),
              Expanded(child: Text('Ứng dụng sẽ khởi động lại sau khi thay đổi ngôn ngữ.',
                  style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF1976D2)))),
            ]),
          ),
        ),
        const SizedBox(height: 14),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(children: [
            Text('Ngôn ngữ đang hỗ trợ đầy đủ', style: TextStyle(
                fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w700,
                color: Color(0xFF9E9E9E), letterSpacing: 0.8)),
          ]),
        ),
        const SizedBox(height: 8),

        Expanded(child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: _langs.length,
          itemBuilder: (_, i) {
            final l = _langs[i];
            final sel = _selected == l.code;
            if (i == 2) return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: 16),
              const Text('Đang phát triển (beta)', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w700,
                  color: Color(0xFF9E9E9E), letterSpacing: 0.8)),
              const SizedBox(height: 8),
              _langTile(l, sel),
            ]);
            return _langTile(l, sel);
          },
        )),
      ])),
    );
  }

  Widget _langTile(_Language l, bool sel) => GestureDetector(
    onTap: () => setState(() => _selected = l.code),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: sel ? const Color(0xFFE8F5E9) : _white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: sel ? _primaryGreen : const Color(0xFFEEEEEE),
            width: sel ? 1.5 : 1),
        boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 4)],
      ),
      child: Row(children: [
        Text(l.flag, style: const TextStyle(fontSize: 28)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.name, style: TextStyle(fontFamily: 'Inter', fontSize: 14,
              fontWeight: FontWeight.w700,
              color: sel ? _darkGreen : const Color(0xFF3D3D3D))),
          Text(l.subName, style: const TextStyle(fontFamily: 'Inter',
              fontSize: 11, color: Color(0xFF9E9E9E))),
        ])),
        if (!l.available)
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFFFF9C4),
                borderRadius: BorderRadius.circular(8)),
            child: const Text('Beta', style: TextStyle(fontFamily: 'Inter', fontSize: 10,
                fontWeight: FontWeight.w700, color: Color(0xFFF9A825)))),
        const SizedBox(width: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 22, height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: sel ? _primaryGreen : _white,
            border: Border.all(color: sel ? _primaryGreen : const Color(0xFFCFCFCF), width: 2),
          ),
          child: sel ? const Icon(Icons.check_rounded, color: Colors.white, size: 13) : null,
        ),
      ]),
    ),
  );
}

class _Language {
  final String code, flag, name, subName;
  final bool available;
  const _Language(this.code, this.flag, this.name, this.subName, this.available);
}
