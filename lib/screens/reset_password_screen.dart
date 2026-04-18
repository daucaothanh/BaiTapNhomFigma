import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Reset Password Screen (Screen 29)
// Đặt lại mật khẩu (từ email link)
// ============================================================

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const Color _fieldBg      = Color(0xFFF0F7F0);
  static const Color _borderColor  = Color(0xFFB2DFDB);

  final _newPwCtrl    = TextEditingController();
  final _confirmCtrl  = TextEditingController();
  bool _showNew       = false;
  bool _showConfirm   = false;
  bool _loading       = false;
  bool _done          = false;

  int get _strength {
    final pw = _newPwCtrl.text;
    if (pw.isEmpty) return 0;
    int s = 0;
    if (pw.length >= 8)                      s++;
    if (pw.contains(RegExp(r'[A-Z]')))       s++;
    if (pw.contains(RegExp(r'[0-9]')))       s++;
    if (pw.contains(RegExp(r'[!@#\$%^&*]'))) s++;
    return s;
  }

  Color get _strengthColor {
    switch (_strength) {
      case 0: case 1: return const Color(0xFFE53935);
      case 2: return const Color(0xFFFFA000);
      case 3: return const Color(0xFF66BB6A);
      case 4: return _primaryGreen;
      default: return _primaryGreen;
    }
  }

  String get _strengthLabel {
    switch (_strength) {
      case 0: return '';
      case 1: return 'Yếu';
      case 2: return 'Trung bình';
      case 3: return 'Khá mạnh';
      case 4: return 'Rất mạnh';
      default: return '';
    }
  }

  bool get _canSubmit =>
      _newPwCtrl.text.length >= 8 &&
      _newPwCtrl.text == _confirmCtrl.text;

  @override
  void dispose() { _newPwCtrl.dispose(); _confirmCtrl.dispose(); super.dispose(); }

  Future<void> _submit() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() { _loading = false; _done = true; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
              const Text('Đặt lại mật khẩu', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          ),
          Expanded(child: _done ? _buildSuccess(context) : _buildForm()),
        ]),
      ),
    );
  }

  Widget _buildForm() => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Center(child: Container(
        width: 90, height: 90,
        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
            boxShadow: const [BoxShadow(color: Color(0x1A386641),
                blurRadius: 20, offset: Offset(0,6))]),
        child: const Center(child: Text('🔑', style: TextStyle(fontSize: 44))),
      )),
      const SizedBox(height: 28),

      const Text('Tạo mật khẩu mới', style: TextStyle(fontFamily: 'Inter',
          fontSize: 24, fontWeight: FontWeight.w900, color: _darkGreen)),
      const SizedBox(height: 6),
      const Text('Mật khẩu phải có ít nhất 8 ký tự, bao gồm chữ hoa, số và ký tự đặc biệt.',
          style: TextStyle(fontFamily: 'Inter', fontSize: 13,
              color: Color(0xFF9E9E9E), height: 1.5)),
      const SizedBox(height: 32),

      // New password
      const Text('Mật khẩu mới', style: TextStyle(fontFamily: 'Inter',
          fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen)),
      const SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(color: _fieldBg, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderColor, width: 1.2)),
        child: TextField(
          controller: _newPwCtrl,
          obscureText: !_showNew,
          onChanged: (_) => setState(() {}),
          style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
          decoration: InputDecoration(
            hintText: '••••••••',
            hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
            prefixIcon: const Icon(Icons.lock_outline_rounded, color: _primaryGreen, size: 20),
            suffixIcon: IconButton(
              icon: Icon(_showNew ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: const Color(0xFF9E9E9E), size: 20),
              onPressed: () => setState(() => _showNew = !_showNew),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ),

      // Strength bar
      if (_newPwCtrl.text.isNotEmpty) ...[
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: Row(children: List.generate(4, (i) => Expanded(
            child: Container(
              margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
              height: 4,
              decoration: BoxDecoration(
                color: i < _strength ? _strengthColor : const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          )))),
          const SizedBox(width: 10),
          Text(_strengthLabel, style: TextStyle(fontFamily: 'Inter', fontSize: 11,
              fontWeight: FontWeight.w600, color: _strengthColor)),
        ]),

        const SizedBox(height: 6),
        Wrap(spacing: 8, children: [
          _req('≥ 8 ký tự', _newPwCtrl.text.length >= 8),
          _req('Chữ hoa A-Z', _newPwCtrl.text.contains(RegExp(r'[A-Z]'))),
          _req('Số 0-9', _newPwCtrl.text.contains(RegExp(r'[0-9]'))),
          _req('Ký tự đặc biệt', _newPwCtrl.text.contains(RegExp(r'[!@#\$%^&*]'))),
        ]),
      ],

      const SizedBox(height: 20),

      // Confirm password
      const Text('Xác nhận mật khẩu', style: TextStyle(fontFamily: 'Inter',
          fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen)),
      const SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(
          color: _fieldBg, borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _confirmCtrl.text.isNotEmpty && _confirmCtrl.text != _newPwCtrl.text
                ? const Color(0xFFE53935) : _borderColor,
            width: 1.2,
          ),
        ),
        child: TextField(
          controller: _confirmCtrl,
          obscureText: !_showConfirm,
          onChanged: (_) => setState(() {}),
          style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
          decoration: InputDecoration(
            hintText: '••••••••',
            hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
            prefixIcon: const Icon(Icons.lock_outline_rounded, color: _primaryGreen, size: 20),
            suffixIcon: IconButton(
              icon: Icon(_showConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: const Color(0xFF9E9E9E), size: 20),
              onPressed: () => setState(() => _showConfirm = !_showConfirm),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ),
      if (_confirmCtrl.text.isNotEmpty && _confirmCtrl.text != _newPwCtrl.text)
        const Padding(
          padding: EdgeInsets.only(top: 6),
          child: Text('Mật khẩu không khớp', style: TextStyle(
              fontFamily: 'Inter', fontSize: 12, color: Color(0xFFE53935))),
        ),

      const SizedBox(height: 36),
      SizedBox(width: double.infinity, height: 56,
        child: ElevatedButton(
          onPressed: _canSubmit && !_loading ? _submit : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _canSubmit ? _primaryGreen : const Color(0xFFCFCFCF),
            foregroundColor: _white, elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          ),
          child: _loading
              ? const SizedBox(width: 22, height: 22,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
              : const Text('Đặt lại mật khẩu', style: TextStyle(
              fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
        ),
      ),
    ]),
  );

  Widget _buildSuccess(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
    child: Column(children: [
      Container(width: 120, height: 120,
        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
            boxShadow: const [BoxShadow(color: Color(0x2038664120),
                blurRadius: 24, offset: Offset(0,8))]),
        child: const Center(child: Text('✅', style: TextStyle(fontSize: 60)))),
      const SizedBox(height: 32),
      const Text('Thành công!', style: TextStyle(fontFamily: 'Inter',
          fontSize: 28, fontWeight: FontWeight.w900, color: _darkGreen)),
      const SizedBox(height: 12),
      const Text('Mật khẩu của bạn đã được đặt lại thành công. Bây giờ bạn có thể đăng nhập với mật khẩu mới.',
          textAlign: TextAlign.center,
          style: TextStyle(fontFamily: 'Inter', fontSize: 14,
              color: Color(0xFF666666), height: 1.6)),
      const Spacer(),
      SizedBox(width: double.infinity, height: 56,
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil('/login', (r) => false),
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryGreen, foregroundColor: _white, elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          ),
          child: const Text('Đăng nhập ngay', style: TextStyle(
              fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
        ),
      ),
    ]),
  );

  Widget _req(String label, bool met) => Container(
    margin: const EdgeInsets.only(bottom: 4),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: met ? const Color(0xFFE8F5E9) : const Color(0xFFF5F5F5),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(met ? Icons.check_rounded : Icons.circle_outlined,
          size: 12, color: met ? _primaryGreen : const Color(0xFF9E9E9E)),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 10,
          fontWeight: FontWeight.w500,
          color: met ? _primaryGreen : const Color(0xFF9E9E9E))),
    ]),
  );
}
