import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Register Screen (Tạo Tài Khoản)
// Frame: 390 × 844px | iPhone 13 & 14 - 5
// ============================================================

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const Color _hintColor    = Color(0xFF9E9E9E);
  static const Color _borderColor  = Color(0xFFCFD8DC);
  static const Color _fieldBg      = Color(0xFFF0F7F0);

  final _nameCtrl     = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure       = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Row(
                      children: [
                        Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                        SizedBox(width: 4),
                        Text('Quay lại',
                            style: TextStyle(
                              fontFamily: 'Inter', fontSize: 14,
                              color: _primaryGreen, fontWeight: FontWeight.w500,
                            )),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const Text('Đăng ký',
                      style: TextStyle(
                        fontFamily: 'Inter', fontSize: 16,
                        fontWeight: FontWeight.w700, color: _darkGreen,
                      )),
                  const Spacer(),
                  const SizedBox(width: 64), // balance
                ],
              ),
            ),

            // ── Form Content ─────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Heading
                    const Text(
                      'TẠO TÀI KHOẢN',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: _darkGreen,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Bắt đầu hành trình xanh của bạn',
                      style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        color: _primaryGreen, fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // ── Họ và tên ─────────────────────────────
                    _fieldLabel('Họ và tên'),
                    const SizedBox(height: 8),
                    _inputField(
                      controller: _nameCtrl,
                      hint: 'Nguyễn Văn An',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 18),

                    // ── Email ─────────────────────────────────
                    _fieldLabel('Email'),
                    const SizedBox(height: 8),
                    _inputField(
                      controller: _emailCtrl,
                      hint: 'an.nguyen@email.com',
                      icon: Icons.email_outlined,
                      keyboard: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),

                    // ── Mật khẩu ──────────────────────────────
                    _fieldLabel('Mật khẩu'),
                    const SizedBox(height: 8),
                    _inputField(
                      controller: _passwordCtrl,
                      hint: '••••••••',
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),
                    const SizedBox(height: 32),

                    // ── Primary CTA ───────────────────────────
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pushNamed('/verify-email'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryGreen,
                          foregroundColor: _white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                        ),
                        child: const Text('Tạo tài khoản',
                            style: TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ── Divider ───────────────────────────────
                    Row(children: [
                      const Expanded(child: Divider(color: _borderColor)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text('hoặc',
                            style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: _hintColor)),
                      ),
                      const Expanded(child: Divider(color: _borderColor)),
                    ]),
                    const SizedBox(height: 20),

                    // ── Google ────────────────────────────────
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.g_mobiledata, size: 24, color: _darkGreen),
                        label: const Text('Tiếp tục với Google',
                            style: TextStyle(fontFamily: 'Inter', fontSize: 15,
                                fontWeight: FontWeight.w500, color: _darkGreen)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: _borderColor, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                          backgroundColor: _white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── Already have account ──────────────────
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/login'),
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(fontFamily: 'Inter', fontSize: 14),
                            children: [
                              TextSpan(text: 'Đã có tài khoản? ', style: TextStyle(color: Color(0xFF9E9E9E))),
                              TextSpan(text: 'Đăng nhập',
                                  style: TextStyle(color: Color(0xFF386641), fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) => Text(
    label,
    style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
        fontWeight: FontWeight.w600, color: _darkGreen),
  );

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: _fieldBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFB2DFDB), width: 1.2),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? _obscure : false,
        keyboardType: keyboard,
        style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _hintColor, fontSize: 14),
          prefixIcon: Icon(icon, color: _primaryGreen, size: 20),
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: _hintColor, size: 20),
            onPressed: () => setState(() => _obscure = !_obscure),
          )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}
