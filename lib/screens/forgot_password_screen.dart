import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Forgot Password Screen (Screen 22)
// ============================================================

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const Color _fieldBg      = Color(0xFFF0F7F0);
  static const Color _borderColor  = Color(0xFFB2DFDB);

  final _emailCtrl = TextEditingController();
  int _step = 0; // 0=email, 1=sent
  bool _loading = false;

  @override
  void dispose() { _emailCtrl.dispose(); super.dispose(); }

  Future<void> _submit() async {
    if (_emailCtrl.text.isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() { _loading = false; _step = 1; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // Header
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
              const Text('Quên mật khẩu', style: TextStyle(fontFamily: 'Inter',
                  fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
              const Spacer(),
              const SizedBox(width: 64),
            ]),
          ),

          Expanded(child: _step == 0 ? _buildEmailStep() : _buildSuccessStep(context)),
        ]),
      ),
    );
  }

  Widget _buildEmailStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Icon
        Center(child: Container(
          width: 96, height: 96,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
            boxShadow: const [BoxShadow(color: Color(0x1A386641), blurRadius: 20, offset: Offset(0,6))],
          ),
          child: const Center(child: Text('🔐', style: TextStyle(fontSize: 46))),
        )),
        const SizedBox(height: 32),

        const Text('Đặt lại mật khẩu', style: TextStyle(fontFamily: 'Inter',
            fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF2D5236))),
        const SizedBox(height: 8),
        const Text('Nhập email đăng ký của bạn. Chúng tôi sẽ gửi liên kết để đặt lại mật khẩu.',
            style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                color: Color(0xFF9E9E9E), height: 1.6)),
        const SizedBox(height: 36),

        // Email field
        const Text('Địa chỉ email', style: TextStyle(fontFamily: 'Inter',
            fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(color: _fieldBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _borderColor, width: 1.2)),
          child: TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
            decoration: const InputDecoration(
              hintText: 'an.nguyen@email.com',
              hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              prefixIcon: Icon(Icons.email_outlined, color: _primaryGreen, size: 20),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
        const SizedBox(height: 32),

        // Submit button
        SizedBox(
          width: double.infinity, height: 56,
          child: ElevatedButton(
            onPressed: _loading ? null : _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryGreen, foregroundColor: _white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            ),
            child: _loading
                ? const SizedBox(width: 22, height: 22,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                : const Text('Gửi liên kết đặt lại', style: TextStyle(
                fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(height: 20),

        // Back to login
        Center(child: GestureDetector(
          onTap: () => Navigator.of(context).pushReplacementNamed('/login'),
          child: const Text.rich(TextSpan(
            style: TextStyle(fontFamily: 'Inter', fontSize: 14),
            children: [
              TextSpan(text: 'Nhớ mật khẩu rồi? ', style: TextStyle(color: Color(0xFF9E9E9E))),
              TextSpan(text: 'Đăng nhập', style: TextStyle(
                  color: _primaryGreen, fontWeight: FontWeight.w700)),
            ],
          )),
        )),
      ]),
    );
  }

  Widget _buildSuccessStep(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      child: Column(children: [
        // Success animation
        Container(
          width: 120, height: 120,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9), shape: BoxShape.circle,
            boxShadow: const [BoxShadow(color: Color(0x2038664120), blurRadius: 24, offset: Offset(0,8))],
          ),
          child: const Center(child: Text('✉️', style: TextStyle(fontSize: 56))),
        ),
        const SizedBox(height: 32),

        const Text('Email đã được gửi!', style: TextStyle(fontFamily: 'Inter',
            fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF2D5236))),
        const SizedBox(height: 12),
        Text.rich(TextSpan(
          style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
              color: Color(0xFF666666), height: 1.6),
          children: [
            const TextSpan(text: 'Chúng tôi đã gửi liên kết đặt lại mật khẩu tới\n'),
            TextSpan(text: _emailCtrl.text,
                style: const TextStyle(color: _primaryGreen, fontWeight: FontWeight.w700)),
            const TextSpan(text: '\n\nKiểm tra hộp thư đến (và thư mục spam) của bạn.'),
          ],
        ), textAlign: TextAlign.center),
        const SizedBox(height: 40),

        // Resend
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F7F0),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderColor, width: 1.2),
          ),
          child: Row(children: [
            const Icon(Icons.info_outline_rounded, color: _primaryGreen, size: 20),
            const SizedBox(width: 10),
            const Expanded(child: Text('Không nhận được email? Kiểm tra spam hoặc gửi lại sau 60 giây.',
                style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                    color: Color(0xFF555555), height: 1.4))),
          ]),
        ),
        const Spacer(),

        // Actions
        SizedBox(width: double.infinity, height: 56,
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil('/login', (r) => false),
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryGreen, foregroundColor: _white, elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            ),
            child: const Text('Về trang đăng nhập', style: TextStyle(
                fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: const Text('Gửi lại email', style: TextStyle(fontFamily: 'Inter',
              fontSize: 14, color: _primaryGreen, fontWeight: FontWeight.w600)),
        ),
      ]),
    );
  }
}
