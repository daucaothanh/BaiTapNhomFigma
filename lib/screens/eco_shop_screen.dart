import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Eco Shop / Rewards Store Screen (Screen 34)
// ============================================================

class EcoShopScreen extends StatefulWidget {
  const EcoShopScreen({super.key});
  @override
  State<EcoShopScreen> createState() => _EcoShopScreenState();
}

class _EcoShopScreenState extends State<EcoShopScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  late TabController _tab;
  static const int _myPoints = 2500;

  @override
  void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  static const List<_ShopItem> _vouchers = [
    _ShopItem('🍃', 'Giảm 20% The Coffee House', '800 điểm', 800, Color(0xFF66BB6A), true),
    _ShopItem('🌱', 'Tháng miễn phí EcoTrack Pro', '1500 điểm', 1500, Color(0xFF29B6F6), false),
    _ShopItem('🛒', 'Voucher Organic Food 50K', '600 điểm', 600, Color(0xFF7E57C2), true),
    _ShopItem('🚴', 'Thuê xe đạp 2 giờ miễn phí', '400 điểm', 400, Color(0xFFF57C00), true),
    _ShopItem('📚', 'Sách điện tử: Sống xanh', '300 điểm', 300, Color(0xFFEC407A), true),
  ];

  static const List<_ShopItem> _products = [
    _ShopItem('🌿', 'Túi vải EcoTrack', '1200 điểm', 1200, Color(0xFF4CAF50), true),
    _ShopItem('💧', 'Bình nước thân thiện MT', '2000 điểm', 2000, Color(0xFF29B6F6), false),
    _ShopItem('🌻', 'Hạt giống hoa dã quỳ', '500 điểm', 500, Color(0xFFFDD835), true),
    _ShopItem('☀️', 'Đèn năng lượng mặt trời', '3000 điểm', 3000, Color(0xFFFF7043), false),
  ];

  static const List<_ShopItem> _donations = [
    _ShopItem('🌳', 'Trồng 1 cây tại Cát Tiên', '200 điểm', 200, Color(0xFF2E7D32), true),
    _ShopItem('🐢', 'Bảo vệ rùa biển Côn Đảo', '500 điểm', 500, Color(0xFF26C6DA), true),
    _ShopItem('🌊', 'Dọn rác đại dương 1kg', '300 điểm', 300, Color(0xFF1976D2), true),
    _ShopItem('☁️', 'Bù đắp 10kg CO₂', '400 điểm', 400, Color(0xFF7E57C2), true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: Column(children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight)),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(children: [
              Row(children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.white)),
                const Spacer(),
                const Text('Eco Shop', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                const Spacer(),
                const Icon(Icons.card_giftcard_rounded, color: Colors.white70, size: 24),
              ]),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(color: Colors.white.withAlpha(26),
                    borderRadius: BorderRadius.circular(14)),
                child: Row(children: [
                  const Text('💎', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Điểm của bạn', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 12, color: Colors.white70)),
                    Text('$_myPoints EcoPoints', style: const TextStyle(fontFamily: 'Inter',
                        fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
                  ]),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white24,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Text('Lịch sử', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ]),
              ),
            ]),
          ),

          // Tabs
          Container(
            color: _white,
            child: TabBar(
              controller: _tab,
              indicatorColor: _primaryGreen,
              indicatorWeight: 3,
              labelColor: _primaryGreen,
              unselectedLabelColor: const Color(0xFF9E9E9E),
              labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                  fontWeight: FontWeight.w700),
              dividerColor: const Color(0xFFEEEEEE),
              tabs: const [Tab(text: 'Voucher'), Tab(text: 'Sản phẩm'), Tab(text: 'Quyên góp')],
            ),
          ),

          Expanded(child: TabBarView(
            controller: _tab,
            children: [
              _buildGrid(_vouchers),
              _buildGrid(_products),
              _buildGrid(_donations),
            ],
          )),
        ]),
      ),
    );
  }

  Widget _buildGrid(List<_ShopItem> items) => GridView.builder(
    padding: const EdgeInsets.all(16),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2, crossAxisSpacing: 12,
      mainAxisSpacing: 12, childAspectRatio: 0.75,
    ),
    itemCount: items.length,
    itemBuilder: (_, i) {
      final item = items[i];
      final canAfford = _myPoints >= item.cost;
      return Container(
        decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
        child: Column(children: [
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: item.color.withAlpha(26),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 50))),
          ),
          Expanded(child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                      fontWeight: FontWeight.w700, color: _darkGreen, height: 1.3)),
              const Spacer(),
              Row(children: [
                Text(item.points, style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: canAfford ? item.color : const Color(0xFF9E9E9E))),
              ]),
              const SizedBox(height: 6),
              SizedBox(width: double.infinity, height: 32,
                child: ElevatedButton(
                  onPressed: canAfford ? () => _showRedeem(item) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: canAfford ? item.color : const Color(0xFFEEEEEE),
                    foregroundColor: canAfford ? Colors.white : const Color(0xFF9E9E9E),
                    elevation: 0, padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(canAfford ? 'Đổi ngay' : 'Không đủ điểm',
                      style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
          )),
        ]),
      );
    },
  );

  void _showRedeem(_ShopItem item) {
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, builder: (_) =>
      Container(
        decoration: const BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(item.emoji, style: const TextStyle(fontSize: 60)),
          const SizedBox(height: 12),
          Text(item.title, textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: 'Inter', fontSize: 18,
                  fontWeight: FontWeight.w800, color: _darkGreen)),
          const SizedBox(height: 8),
          Text('Sử dụng ${item.points} để đổi phần thưởng này?',
              style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: Color(0xFF666666))),
          const SizedBox(height: 24),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFE0E0E0)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              child: const Text('Huỷ', style: TextStyle(fontFamily: 'Inter',
                  color: Color(0xFF9E9E9E), fontWeight: FontWeight.w600)))),
            const SizedBox(width: 12),
            Expanded(child: ElevatedButton(onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                  foregroundColor: Colors.white, elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              child: const Text('Xác nhận', style: TextStyle(fontFamily: 'Inter',
                  fontWeight: FontWeight.w700)))),
          ]),
        ]),
      ),
    );
  }
}

class _ShopItem {
  final String emoji, title, points;
  final int cost;
  final Color color;
  final bool available;
  const _ShopItem(this.emoji, this.title, this.points, this.cost, this.color, this.available);
}
