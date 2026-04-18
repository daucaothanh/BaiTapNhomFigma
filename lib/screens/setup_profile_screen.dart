import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Setup Profile Screen (Screen 10)
// Frame: 390 × 844px | iPhone 13 & 14
// ============================================================

class SetupProfileScreen extends StatefulWidget {
  const SetupProfileScreen({super.key});
  @override
  State<SetupProfileScreen> createState() => _SetupProfileScreenState();
}

class _SetupProfileScreenState extends State<SetupProfileScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);
  static const Color _hintColor    = Color(0xFF9E9E9E);
  static const Color _fieldBg      = Color(0xFFF0F7F0);
  static const Color _borderColor  = Color(0xFFB2DFDB);

  final _nameCtrl    = TextEditingController();
  final _displayCtrl = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  String? _selectedGender;
  DateTime? _selectedDate;

  final List<String> _genders = ['Nam', 'Nữ', 'Khác', 'Không muốn tiết lộ'];

  @override
  void dispose() {
    _nameCtrl.dispose(); _displayCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1930),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: _primaryGreen, onPrimary: Colors.white,
            surface: Colors.white, onSurface: _darkGreen,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  String get _dateLabel {
    if (_selectedDate == null) return 'DD/MM/YYYY';
    return '${_selectedDate!.day.toString().padLeft(2,'0')}/'
        '${_selectedDate!.month.toString().padLeft(2,'0')}/'
        '${_selectedDate!.year}';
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
                  const Text('Thiết lập hồ sơ', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(20)),
                    child: const Text('1/2', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 12, fontWeight: FontWeight.w600, color: _primaryGreen)),
                  ),
                ],
              ),
            ),

            // ── Progress bar ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: const LinearProgressIndicator(
                  value: 0.5,
                  backgroundColor: Color(0xFFDCEDC8),
                  valueColor: AlwaysStoppedAnimation<Color>(_primaryGreen),
                  minHeight: 4,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Scrollable Form ───────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar Picker
                    Center(
                      child: Stack(
                        children: [
                          Container(
                            width: 96, height: 96,
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCEDC8), shape: BoxShape.circle,
                              border: Border.all(color: _primaryGreen, width: 2.5),
                            ),
                            child: const Icon(Icons.person_rounded, size: 52, color: _primaryGreen),
                          ),
                          Positioned(
                            bottom: 0, right: 0,
                            child: Container(
                              width: 30, height: 30,
                              decoration: BoxDecoration(color: _primaryGreen, shape: BoxShape.circle,
                                  border: Border.all(color: _white, width: 2)),
                              child: const Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Center(child: Text('Thêm ảnh đại diện',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                            color: _primaryGreen, fontWeight: FontWeight.w500))),
                    const SizedBox(height: 28),

                    // Họ và tên
                    _fieldLabel('Họ và tên'),
                    const SizedBox(height: 8),
                    _inputField(controller: _nameCtrl, hint: 'Nguyễn Văn An',
                        icon: Icons.person_outline_rounded),
                    const SizedBox(height: 16),

                    // Tên hiển thị
                    _fieldLabel('Tên hiển thị'),
                    const SizedBox(height: 8),
                    _inputField(controller: _displayCtrl, hint: 'EcoHero_An',
                        icon: Icons.badge_outlined),
                    const SizedBox(height: 16),

                    // Số điện thoại
                    _fieldLabel('Số điện thoại'),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(color: _fieldBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: _borderColor, width: 1.2)),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                            decoration: const BoxDecoration(
                                border: Border(right: BorderSide(color: Color(0xFFB2DFDB), width: 1.2))),
                            child: const Row(children: [
                              Text('🇻🇳', style: TextStyle(fontSize: 18)),
                              SizedBox(width: 4),
                              Text('+84', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                                  color: _darkGreen, fontWeight: FontWeight.w600)),
                              SizedBox(width: 4),
                              Icon(Icons.keyboard_arrow_down, size: 16, color: _primaryGreen),
                            ]),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _phoneCtrl,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
                              decoration: const InputDecoration(
                                hintText: '0901 234 567',
                                hintStyle: TextStyle(color: _hintColor, fontSize: 14),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Giới tính
                    _fieldLabel('Giới tính'),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(color: _fieldBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: _borderColor, width: 1.2)),
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedGender,
                        hint: const Text('Chọn giới tính',
                            style: TextStyle(color: _hintColor, fontSize: 14, fontFamily: 'Inter')),
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.wc_rounded, color: _primaryGreen, size: 20),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                        ),
                        dropdownColor: _white,
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
                        icon: const Icon(Icons.keyboard_arrow_down, color: _primaryGreen),
                        items: _genders.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                        onChanged: (val) => setState(() => _selectedGender = val),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Ngày sinh
                    _fieldLabel('Ngày sinh'),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: _pickDate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(color: _fieldBg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: _borderColor, width: 1.2)),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined, color: _primaryGreen, size: 20),
                            const SizedBox(width: 12),
                            Text(_dateLabel, style: TextStyle(fontFamily: 'Inter', fontSize: 15,
                                color: _selectedDate == null ? _hintColor : _darkGreen)),
                            const Spacer(),
                            const Icon(Icons.keyboard_arrow_down, color: _primaryGreen, size: 20),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // ── Bottom CTA ────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 36),
              decoration: const BoxDecoration(
                color: _white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, -4))],
              ),
              child: SizedBox(
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed('/choose-goal'),
                  icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                  label: const Text('Tiếp theo',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w700)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryGreen, foregroundColor: Colors.white,
                    elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) => Text(label, style: const TextStyle(
      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600, color: _darkGreen));

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(color: _fieldBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _borderColor, width: 1.2)),
      child: TextField(
        controller: controller, keyboardType: keyboard,
        style: const TextStyle(fontFamily: 'Inter', fontSize: 15, color: _darkGreen),
        decoration: InputDecoration(
          hintText: hint, hintStyle: const TextStyle(color: _hintColor, fontSize: 14),
          prefixIcon: Icon(icon, color: _primaryGreen, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}
