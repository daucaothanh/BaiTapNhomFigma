import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Friend Profile Screen (Screen 25)
// Trang cá nhân người khác
// ============================================================

class FriendProfileScreen extends StatefulWidget {
  const FriendProfileScreen({super.key});
  @override
  State<FriendProfileScreen> createState() => _FriendProfileScreenState();
}

class _FriendProfileScreenState extends State<FriendProfileScreen>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  late TabController _tab;
  bool _following = false;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  // Sample friend data
  static const String _name      = 'Hương Giang';
  static const String _username  = '@EcoGirl_Giang';
  static const String _location  = 'TP. Hồ Chí Minh';
  static const String _bio       = 'Ăn chay 2 năm 🥗 | Yêu thiên nhiên 🌿 | '
      'Giảm 3.2 tấn CO₂ năm nay! 💪';
  static const int    _followers = 892;
  static const int    _following_ = 214;
  static const int    _ecoPoints  = 4215;
  static const int    _rank       = 2;

  static const List<_FPost> _posts = [
    _FPost('🥗', 'Bữa trưa thuần chay hôm nay! Đậu hũ sốt cà chua + rau cải. '
        'Ngon và không tội lỗi 🌿 #Vegan #EcoLife', '2 giờ trước', 87, 14),
    _FPost('🌳', 'Vừa tham gia trồng cây ở Vườn Quốc gia Cát Tiên. '
        'Cảm giác thật tuyệt vời khi làm điều gì đó cho rừng! 💚', '1 ngày trước', 142, 23),
    _FPost('♻️', 'Đã phân loại xong 5kg rác tuần này. Tự hào ghê 😊 '
        'Ai muốn học cách phân loại đúng cách? Comment bên dưới nha!', '3 ngày trước', 56, 18),
  ];

  static const List<_FBadge> _badges = [
    _FBadge('🌱', 'Người mới xanh'), _FBadge('🚴', 'Người đạp xe'),
    _FBadge('🥗', 'Veggie Hero'),    _FBadge('♻️', 'Tái chế master'),
    _FBadge('🌳', 'Trồng rừng'),     _FBadge('🏆', 'EcoChampion'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          // ── App Bar ──────────────────────────────────────
          SliverAppBar(
            pinned: true,
            backgroundColor: _primaryGreen,
            leading: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const Padding(padding: EdgeInsets.all(8),
                child: CircleAvatar(backgroundColor: Colors.white24,
                  child: Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white))),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
                onPressed: _showOptions,
              ),
            ],
          ),

          // ── Profile Header ───────────────────────────────
          SliverToBoxAdapter(child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(children: [
              // Avatar + Follow
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFC8E6C9), shape: BoxShape.circle,
                    border: Border.all(color: _white, width: 3),
                    boxShadow: const [BoxShadow(color: Color(0x30000000),
                        blurRadius: 12, offset: Offset(0,4))],
                  ),
                  child: const Center(child: Text('🥗', style: TextStyle(fontSize: 38))),
                ),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_name, style: const TextStyle(fontFamily: 'Inter',
                      fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                  Text('$_username · $_location', style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 12, color: Colors.white70)),
                ])),
                GestureDetector(
                  onTap: () => setState(() => _following = !_following),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: _following ? Colors.white24 : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(_following ? '✓ Đang theo dõi' : 'Theo dõi',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _following ? Colors.white : _primaryGreen)),
                  ),
                ),
              ]),
              const SizedBox(height: 14),

              // Bio
              const Align(alignment: Alignment.centerLeft,
                child: Text(_bio, style: TextStyle(fontFamily: 'Inter',
                    fontSize: 13, color: Colors.white, height: 1.5))),
              const SizedBox(height: 16),

              // Stats
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _stat('${_ecoPoints.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',')}', 'EcoPoints'),
                _vdiv(),
                _stat('#$_rank', 'Xếp hạng'),
                _vdiv(),
                _stat('${_followers}', 'Theo dõi'),
                _vdiv(),
                _stat('${_following_}', 'Đang theo'),
              ]),
            ]),
          )),

          // ── Tab Bar ──────────────────────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: _StickyTabBarDelegate(
              TabBar(
                controller: _tab,
                indicator: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: _primaryGreen, width: 3))),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: const Color(0xFFEEEEEE),
                labelColor: _primaryGreen,
                unselectedLabelColor: const Color(0xFF9E9E9E),
                labelStyle: const TextStyle(fontFamily: 'Inter',
                    fontSize: 13, fontWeight: FontWeight.w700),
                tabs: const [Tab(text: 'Bài đăng'), Tab(text: 'Huy hiệu')],
              ),
            ),
          ),
        ],

        body: TabBarView(
          controller: _tab,
          children: [
            // Posts tab
            ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: _posts.length,
              itemBuilder: (_, i) {
                final p = _posts[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(color: _white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)]),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                      child: Row(children: [
                        Text(p.emoji, style: const TextStyle(fontSize: 20)),
                        const SizedBox(width: 10),
                        Text(_name, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 13, fontWeight: FontWeight.w700, color: _darkGreen)),
                        const Spacer(),
                        Text(p.time, style: const TextStyle(fontFamily: 'Inter',
                            fontSize: 11, color: Color(0xFF9E9E9E))),
                      ]),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(p.content, style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 14, color: Color(0xFF444444), height: 1.5)),
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFF0F0F0), height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      child: Row(children: [
                        _actionBtn(Icons.favorite_border_rounded, '${p.likes}', const Color(0xFF9E9E9E)),
                        _actionBtn(Icons.chat_bubble_outline_rounded, '${p.comments}', const Color(0xFF9E9E9E)),
                        _actionBtn(Icons.share_rounded, 'Chia sẻ', const Color(0xFF9E9E9E)),
                      ]),
                    ),
                  ]),
                );
              },
            ),

            // Badges tab
            GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 12,
                mainAxisSpacing: 12, childAspectRatio: 0.9,
              ),
              itemCount: _badges.length,
              itemBuilder: (_, i) {
                final b = _badges[i];
                return Container(
                  decoration: BoxDecoration(color: _white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFF4CAF50), width: 1.5),
                      boxShadow: const [BoxShadow(color: Color(0x1A4CAF50), blurRadius: 8)]),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Container(width: 52, height: 52,
                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                            shape: BoxShape.circle),
                        child: Center(child: Text(b.emoji,
                            style: const TextStyle(fontSize: 26)))),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(b.name, textAlign: TextAlign.center,
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                              fontWeight: FontWeight.w700, color: _darkGreen)),
                    ),
                    const SizedBox(height: 2),
                    const Text('✓ Đạt được', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 9, fontWeight: FontWeight.w600, color: Color(0xFF4CAF50))),
                  ]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String val, String label) => Column(children: [
    Text(val, style: const TextStyle(fontFamily: 'Inter', fontSize: 16,
        fontWeight: FontWeight.w900, color: Colors.white)),
    const SizedBox(height: 2),
    Text(label, style: const TextStyle(fontFamily: 'Inter',
        fontSize: 10, color: Colors.white70)),
  ]);

  Widget _vdiv() => Container(width: 1, height: 32, color: Colors.white24);

  Widget _actionBtn(IconData icon, String label, Color color) => Expanded(
    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, size: 16, color: color),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: color)),
    ]),
  );

  void _showOptions() {
    showModalBottomSheet(context: context, builder: (_) => Container(
      padding: const EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        _optionRow(Icons.block_rounded, 'Chặn người dùng', const Color(0xFFE53935)),
        _optionRow(Icons.report_outlined, 'Báo cáo', const Color(0xFFF57C00)),
        _optionRow(Icons.copy_rounded, 'Sao chép link hồ sơ', const Color(0xFF9E9E9E)),
      ]),
    ));
  }

  Widget _optionRow(IconData icon, String label, Color color) => InkWell(
    onTap: () => Navigator.pop(context),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 14),
        Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 15,
            fontWeight: FontWeight.w500, color: color)),
      ]),
    ),
  );
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _StickyTabBarDelegate(this.tabBar);
  @override double get minExtent => tabBar.preferredSize.height;
  @override double get maxExtent => tabBar.preferredSize.height;
  @override Widget build(_, __, ___) =>
      Container(color: Colors.white, child: tabBar);
  @override bool shouldRebuild(covariant _) => false;
}

class _FPost { final String emoji, content, time; final int likes, comments;
  const _FPost(this.emoji, this.content, this.time, this.likes, this.comments); }
class _FBadge { final String emoji, name;
  const _FBadge(this.emoji, this.name); }
