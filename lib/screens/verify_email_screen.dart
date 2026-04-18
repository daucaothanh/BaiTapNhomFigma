import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Email Verification Screen
// Frame: 390 × 844px | iPhone 13 & 14 - 6
// ============================================================

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});
  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const Color _hintColor    = Color(0xFF9E9E9E);
  static const Color _fieldBg      = Color(0xFFF0F7F0);

  // 6 OTP digits
  final List<TextEditingController> _otpCtrl =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _otpCtrl) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _onOtpChanged(String val, int index) {
    if (val.length == 1 && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (val.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // ── Top Bar ────────────────────────────────────
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Row(children: [
                      Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                      SizedBox(width: 4),
                      Text('Quay lại',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                              color: _primaryGreen, fontWeight: FontWeight.w500)),
                    ]),
                  ),
                  const Spacer(),
                  const Text('Xác nhận email',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 16,
                          fontWeight: FontWeight.w700, color: _darkGreen)),
                  const Spacer(),
                  const SizedBox(width: 64),
                ],
              ),
              const SizedBox(height: 48),

              // ── Heading ────────────────────────────────────
              const Text('Xác Nhận Email',
                  style: TextStyle(fontFamily: 'Inter', fontSize: 26,
                      fontWeight: FontWeight.w900, color: _darkGreen)),
              const SizedBox(height: 8),
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                      color: _hintColor, height: 1.5),
                  children: [
                    TextSpan(text: 'Nhập mã 6 số đã gửi tới\n'),
                    TextSpan(
                      text: 'an.nguyen@email.com',
                      style: TextStyle(color: Color(0xFF386641), fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // ── OTP Boxes ──────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (i) {
                  final filled = _otpCtrl[i].text.isNotEmpty;
                  return SizedBox(
                    width: 48,
                    height: 56,
                    child: Container(
                      decoration: BoxDecoration(
                        color: filled ? const Color(0xFFE8F5E9) : _fieldBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: filled ? _primaryGreen : const Color(0xFFB2DFDB),
                          width: filled ? 2 : 1.2,
                        ),
                      ),
                      child: TextField(
                        controller: _otpCtrl[i],
                        focusNode: _focusNodes[i],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        onChanged: (val) => _onOtpChanged(val, i),
                        style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 22,
                          fontWeight: FontWeight.w700, color: _darkGreen,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          counterText: '',
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 40),

              // ── Confirm Button ─────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                    '/register-success', (route) => false),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryGreen,
                    foregroundColor: _white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  ),
                  child: const Text('Xác nhận',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(height: 20),

              // ── Resend ─────────────────────────────────────
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(fontFamily: 'Inter', fontSize: 14),
                      children: [
                        TextSpan(text: 'Gửi lại mã ', style: TextStyle(color: Color(0xFF9E9E9E))),
                        TextSpan(text: '(2:34)',
                            style: TextStyle(color: Color(0xFF386641), fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
