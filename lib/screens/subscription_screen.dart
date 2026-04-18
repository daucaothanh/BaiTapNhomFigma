import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Subscription Screen (Screen 61)
// ============================================================

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});
  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _selectedPlan = 1; // 0=monthly, 1=yearly

  static const _perks = [
    '✅ Không quảng cáo',
    '✅ Báo cáo CO₂ chi tiết nâng cao',
    '✅ Thử thách độc quyền Premium',
    '✅ Phân tích AI cá nhân hoá',
    '✅ Xuất dữ liệu PDF/Excel',
    '✅ Hỗ trợ ưu tiên 24/7',
    '✅ Huy hiệu Premium đặc biệt',
    '✅ Trồng cây tự động mỗi tháng',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B5E20),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: const Color(0xFF1B5E20),
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: const Text('EcoTrack Premium', style: TextStyle(
              fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white,
            )),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: Column(
                    children: [
                      const Text('🌟', style: TextStyle(fontSize: 56)),
                      const SizedBox(height: 8),
                      const Text('Nâng cấp trải nghiệm\nxanh của bạn', textAlign: TextAlign.center,
                          style: TextStyle(fontFamily: 'Inter', fontSize: 22,
                              fontWeight: FontWeight.w900, color: Colors.white, height: 1.3)),
                      const SizedBox(height: 12),
                      Text('Mở khóa toàn bộ tính năng EcoTrack Premium',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                              color: Colors.white.withAlpha(179))),
                    ],
                  ),
                ),

                // Plans
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(children: [
                    Expanded(child: GestureDetector(
                      onTap: () => setState(() => _selectedPlan = 0),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: _selectedPlan == 0 ? Colors.white : Colors.white.withAlpha(26),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _selectedPlan == 0 ? Colors.white : Colors.transparent, width: 2),
                        ),
                        child: Column(children: [
                          Text('Hàng tháng', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                            color: _selectedPlan == 0 ? _dark : Colors.white,
                          )),
                          const SizedBox(height: 4),
                          Text('49.000đ', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 20, fontWeight: FontWeight.w900,
                            color: _selectedPlan == 0 ? _green : Colors.white,
                          )),
                          Text('/tháng', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 10,
                            color: _selectedPlan == 0 ? const Color(0xFF9E9E9E) : Colors.white70,
                          )),
                        ]),
                      ),
                    )),
                    const SizedBox(width: 12),
                    Expanded(child: GestureDetector(
                      onTap: () => setState(() => _selectedPlan = 1),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: _selectedPlan == 1 ? Colors.white : Colors.white.withAlpha(26),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _selectedPlan == 1 ? Colors.white : Colors.transparent, width: 2),
                        ),
                        child: Column(children: [
                          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Text('Hàng năm', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
                              color: _selectedPlan == 1 ? _dark : Colors.white,
                            )),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF57C00),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('−33%', style: TextStyle(
                                fontFamily: 'Inter', fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white,
                              )),
                            ),
                          ]),
                          const SizedBox(height: 4),
                          Text('33.000đ', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 20, fontWeight: FontWeight.w900,
                            color: _selectedPlan == 1 ? _green : Colors.white,
                          )),
                          Text('/tháng', style: TextStyle(
                            fontFamily: 'Inter', fontSize: 10,
                            color: _selectedPlan == 1 ? const Color(0xFF9E9E9E) : Colors.white70,
                          )),
                        ]),
                      ),
                    )),
                  ]),
                ),

                // Perks
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Bao gồm tất cả', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w700, color: _dark,
                      )),
                      const SizedBox(height: 14),
                      ..._perks.map((p) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(p, style: const TextStyle(
                          fontFamily: 'Inter', fontSize: 13, color: Color(0xFF3D3D3D),
                        )),
                      )),
                    ],
                  ),
                ),

                // CTA
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(children: [
                    SizedBox(
                      width: double.infinity, height: 52,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: _green,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(
                          _selectedPlan == 0 ? 'Dùng thử 7 ngày miễn phí' : 'Đăng ký năm – Tiết kiệm 33%',
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 15, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _selectedPlan == 0 ? 'Sau đó 49.000đ/tháng · Hủy bất cứ lúc nào'
                          : '396.000đ/năm · Hủy bất cứ lúc nào',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: Colors.white.withAlpha(153)),
                    ),
                    const SizedBox(height: 24),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
