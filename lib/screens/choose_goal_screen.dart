import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Choose Goal Screen (Screen 11)
// Chọn mục tiêu xanh của bạn
// Frame: 390 × 844px | iPhone 13 & 14
// ============================================================

class ChooseGoalScreen extends StatefulWidget {
  const ChooseGoalScreen({super.key});
  @override
  State<ChooseGoalScreen> createState() => _ChooseGoalScreenState();
}

class _ChooseGoalScreenState extends State<ChooseGoalScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  final Set<int> _selected = {};

  final List<_GoalItem> _goals = const [
    _GoalItem(icon: Icons.directions_bike_rounded, emoji: '🚴',
        title: 'Di chuyển xanh', subtitle: 'Đi bộ, xe đạp, xe buýt thay vì ô tô'),
    _GoalItem(icon: Icons.restaurant_rounded, emoji: '🥗',
        title: 'Ăn uống bền vững', subtitle: 'Giảm thịt, ăn rau củ nhiều hơn'),
    _GoalItem(icon: Icons.bolt_rounded, emoji: '⚡',
        title: 'Tiết kiệm năng lượng', subtitle: 'Giảm điện, dùng thiết bị tiết kiệm'),
    _GoalItem(icon: Icons.recycling_rounded, emoji: '♻️',
        title: 'Phân loại rác', subtitle: 'Tái chế và giảm chất thải nhựa'),
    _GoalItem(icon: Icons.water_drop_rounded, emoji: '💧',
        title: 'Tiết kiệm nước', subtitle: 'Dùng nước hiệu quả hơn mỗi ngày'),
    _GoalItem(icon: Icons.forest_rounded, emoji: '🌳',
        title: 'Bảo vệ rừng', subtitle: 'Trồng cây và bảo tồn thiên nhiên'),
    _GoalItem(icon: Icons.shopping_bag_outlined, emoji: '🛍️',
        title: 'Mua sắm có ý thức', subtitle: 'Chọn sản phẩm bền vững, thân thiện môi trường'),
    _GoalItem(icon: Icons.co2_rounded, emoji: '🌍',
        title: 'Giảm carbon cá nhân', subtitle: 'Theo dõi & giảm dấu chân carbon'),
  ];

  bool get _canProceed => _selected.length >= 1;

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
                  const Text('Mục tiêu xanh', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(20)),
                    child: const Text('2/2', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 12, fontWeight: FontWeight.w600, color: _primaryGreen)),
                  ),
                ],
              ),
            ),

            // ── Progress Bar (full) ───────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: const LinearProgressIndicator(
                  value: 1.0,
                  backgroundColor: Color(0xFFDCEDC8),
                  valueColor: AlwaysStoppedAnimation<Color>(_primaryGreen),
                  minHeight: 4,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ── Heading ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Chọn mục tiêu\ncủa bạn', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 24, fontWeight: FontWeight.w900,
                    color: _darkGreen, height: 1.2,
                  )),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text('Chọn ít nhất 1 mục tiêu để bắt đầu hành trình',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                              color: Color(0xFF9E9E9E))),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _selected.isEmpty
                              ? const Color(0xFFEEEEEE)
                              : const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('${_selected.length} đã chọn',
                            style: TextStyle(
                              fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600,
                              color: _selected.isEmpty ? const Color(0xFF9E9E9E) : _primaryGreen,
                            )),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Goals Grid ────────────────────────────────────
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                itemCount: _goals.length,
                itemBuilder: (context, index) {
                  final goal = _goals[index];
                  final isSelected = _selected.contains(index);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selected.remove(index);
                        } else {
                          _selected.add(index);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFE8F5E9) : _white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? _primaryGreen : const Color(0xFFDCEDC8),
                          width: isSelected ? 2 : 1.2,
                        ),
                        boxShadow: isSelected
                            ? [const BoxShadow(color: Color(0x2038664120),
                            blurRadius: 12, offset: Offset(0, 4))]
                            : [const BoxShadow(color: Color(0x0A000000),
                            blurRadius: 4, offset: Offset(0, 2))],
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Icon in circle
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFFC8E6C9)
                                        : const Color(0xFFF0F7F0),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(goal.emoji,
                                        style: const TextStyle(fontSize: 20)),
                                  ),
                                ),

                                // Text
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(goal.title, style: TextStyle(
                                      fontFamily: 'Inter', fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected ? _darkGreen : const Color(0xFF3D3D3D),
                                    )),
                                    const SizedBox(height: 2),
                                    Text(goal.subtitle, maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontFamily: 'Inter', fontSize: 10,
                                          color: Color(0xFF9E9E9E), height: 1.4,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Check badge
                          if (isSelected)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: const BoxDecoration(
                                  color: _primaryGreen,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.check_rounded,
                                    color: Colors.white, size: 12),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // ── Bottom CTA ────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 36),
              decoration: const BoxDecoration(
                color: _white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, -4))],
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _canProceed
                          ? () => Navigator.of(context)
                          .pushNamedAndRemoveUntil('/home', (route) => false)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _canProceed ? _primaryGreen : const Color(0xFFCFCFCF),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Bắt đầu hành trình',
                              style: TextStyle(fontFamily: 'Inter',
                                  fontSize: 16, fontWeight: FontWeight.w700)),
                          if (_canProceed) ...[
                            const SizedBox(width: 8),
                            const Icon(Icons.eco_rounded, color: Colors.white, size: 18),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (!_canProceed)
                    const Text('Vui lòng chọn ít nhất 1 mục tiêu',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                            color: Color(0xFF9E9E9E))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalItem {
  final IconData icon;
  final String emoji;
  final String title;
  final String subtitle;
  const _GoalItem({
    required this.icon,
    required this.emoji,
    required this.title,
    required this.subtitle,
  });
}
