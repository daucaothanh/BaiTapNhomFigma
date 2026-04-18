import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Community Tab (Screen 15)
// Cộng đồng – Social Feed & Leaderboard
// ============================================================

class CommunityTab extends StatefulWidget {
  const CommunityTab({super.key});
  @override
  State<CommunityTab> createState() => _CommunityTabState();
}

class _CommunityTabState extends State<CommunityTab>
    with SingleTickerProviderStateMixin {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);

  late TabController _tab;
  final Set<int> _liked = {};

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Column(
        children: [
          // ── Header ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Cộng đồng', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 22,
                      fontWeight: FontWeight.w800, color: _darkGreen,
                    )),
                    SizedBox(height: 2),
                    Text('Kết nối với những người xanh', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, color: Color(0xFF7BAD7B),
                    )),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/search'),
                  child: Container(
                    width: 40, height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F5E9), shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.search_rounded, color: _primaryGreen, size: 20),
                  ),
                ),
              ],
            ),
          ),

          // ── Tab Bar ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFDCEDC8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(
                  color: _primaryGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: _darkGreen,
                labelStyle: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600),
                tabs: const [Tab(text: 'Bảng tin'), Tab(text: 'Xếp hạng')],
              ),
            ),
          ),

          // ── Tab Content ──────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tab,
              children: [
                _FeedView(liked: _liked, onLike: (i) => setState(() {
                  if (_liked.contains(i)) _liked.remove(i); else _liked.add(i);
                })),
                const _LeaderboardView(),
              ],
            ),
          ),
        ],
      ),
          // FAB - Add Post
          Positioned(
            right: 16, bottom: 16,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/add-post'),
              child: Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: _primaryGreen,
                  shape: BoxShape.circle,
                  boxShadow: const [BoxShadow(color: Color(0x40386641), blurRadius: 12, offset: Offset(0,4))],
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Feed View ─────────────────────────────────────────────────
class _FeedView extends StatelessWidget {
  final Set<int> liked;
  final ValueChanged<int> onLike;

  const _FeedView({required this.liked, required this.onLike});

  static const List<_Post> _posts = [
    _Post('Minh Khoa', '🚴', 'Đã đạp xe 15km đến cơ quan hôm nay! Tiết kiệm được 2.1kg CO₂ 🌿', '5 phút trước', 42, 8),
    _Post('Hương Giang', '🥗', 'Thử ăn chay cả tuần - ngon bất ngờ luôn! Ai muốn thử không? 🌱', '23 phút trước', 87, 14),
    _Post('Tuấn Anh', '♻️', 'Vừa phân loại xong đống rác cũ. Có đến 3kg có thể tái chế được nhé mọi người ♻️', '1 giờ trước', 31, 5),
    _Post('Lan Anh', '🌳', 'Tham gia trồng cây ở Hồ Tây cuối tuần này! Ai cùng đi không? DM mình nhé 🌳', '2 giờ trước', 115, 22),
    _Post('Nam Hải', '💧', 'Vừa lắp vòi sen tiết kiệm nước mới. Ước tính giảm được 40% lượng nước dùng mỗi ngày! 💧', '3 giờ trước', 56, 9),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      itemCount: _posts.length,
      itemBuilder: (_, i) {
        final p = _posts[i];
        final isLiked = liked.contains(i);
        return GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/post-detail'),
          child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0,2))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Author row
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                child: Row(children: [
                   GestureDetector(
                    onTap: () => Navigator.of(context).pushNamed('/friend-profile'),
                    child: CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFFE8F5E9),
                    child: Text(p.emoji, style: const TextStyle(fontSize: 20)),
                  ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed('/friend-profile'),
                      child: Text(p.author, style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 13,
                        fontWeight: FontWeight.w700, color: Color(0xFF2D5236),
                      )),
                    ),
                    Text(p.time, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                    )),
                  ])),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Theo dõi', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 11,
                      fontWeight: FontWeight.w600, color: Color(0xFF386641),
                    )),
                  ),
                ]),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(p.content, style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 14, color: Color(0xFF3D3D3D), height: 1.5,
                )),
              ),

              const SizedBox(height: 12),
              const Divider(color: Color(0xFFF0F0F0), height: 1),

              // Actions row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(children: [
                  _ActionBtn(
                    icon: isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    label: '${p.likes + (isLiked ? 1 : 0)}',
                    color: isLiked ? Colors.redAccent : const Color(0xFF9E9E9E),
                    onTap: () => onLike(i),
                  ),
                  _ActionBtn(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: '${p.comments}',
                    color: const Color(0xFF9E9E9E),
                    onTap: () => Navigator.of(context).pushNamed('/post-detail'),
                  ),
                  _ActionBtn(
                    icon: Icons.share_rounded,
                    label: 'Chia sẻ',
                    color: const Color(0xFF9E9E9E),
                    onTap: () {},
                  ),
                ]),
              ),
            ],
          ),
        ),
        );
      },
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionBtn({required this.icon, required this.label,
    required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 5),
            Text(label, style: TextStyle(
              fontFamily: 'Inter', fontSize: 12,
              fontWeight: FontWeight.w500, color: color,
            )),
          ]),
        ),
      ),
    );
  }
}

// ── Leaderboard View ──────────────────────────────────────────
class _LeaderboardView extends StatelessWidget {
  const _LeaderboardView();

  static const List<_Leader> _leaders = [
    _Leader('Phương Linh',  '🌟', 4820, 1),
    _Leader('Minh Khoa',    '🚴', 4215, 2),
    _Leader('Hương Giang',  '🥗', 3890, 3),
    _Leader('Văn An (Bạn)', '🌱', 2500, 4),
    _Leader('Tuấn Anh',     '♻️', 2310, 5),
    _Leader('Lan Anh',      '🌳', 1950, 6),
    _Leader('Nam Hải',      '💧', 1720, 7),
  ];

  Color _medalColor(int rank) {
    if (rank == 1) return const Color(0xFFFFD700);
    if (rank == 2) return const Color(0xFFC0C0C0);
    if (rank == 3) return const Color(0xFFCD7F32);
    return const Color(0xFF9E9E9E);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Top 3 podium
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(children: [
              const Text('🏆 Bảng xếp hạng tuần này', style: TextStyle(
                fontFamily: 'Inter', fontSize: 14,
                fontWeight: FontWeight.w700, color: Colors.white,
              )),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _PodiumItem(_leaders[1], 80),   // #2
                  const SizedBox(width: 12),
                  _PodiumItem(_leaders[0], 104),  // #1
                  const SizedBox(width: 12),
                  _PodiumItem(_leaders[2], 64),   // #3
                ],
              ),
            ]),
          ),
        ),

        // My rank card
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF386641), width: 1.5),
              ),
              child: Row(children: [
                const Text('#4 Của bạn', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13,
                  fontWeight: FontWeight.w700, color: Color(0xFF2D5236),
                )),
                const Spacer(),
                const Text('2,500 điểm', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 13,
                  fontWeight: FontWeight.w700, color: Color(0xFF386641),
                )),
                const SizedBox(width: 8),
                const Text('↑ 2 bậc', style: TextStyle(
                  fontFamily: 'Inter', fontSize: 11,
                  color: Color(0xFF4CAF50), fontWeight: FontWeight.w600,
                )),
              ]),
            ),
          ),
        ),

        // Full list
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (_, i) {
              final l = _leaders[i];
              final isMe = l.rank == 4;
              return Container(
                margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isMe ? const Color(0xFFF0FFF0) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isMe ? const Color(0xFF4CAF50) : const Color(0xFFF0F0F0),
                    width: isMe ? 1.5 : 1,
                  ),
                  boxShadow: const [BoxShadow(color: Color(0x06000000), blurRadius: 6)],
                ),
                child: Row(children: [
                  SizedBox(width: 28,
                    child: Text('#${l.rank}', style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13,
                      fontWeight: FontWeight.w700, color: _medalColor(l.rank),
                    ))),
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: const Color(0xFFE8F5E9),
                    child: Text(l.emoji, style: const TextStyle(fontSize: 16)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(l.name, style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.w600, color: Color(0xFF3D3D3D),
                  ))),
                  Text('${l.points.toString().replaceAllMapped(
                    RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',')} điểm',
                    style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 12,
                      fontWeight: FontWeight.w700, color: Color(0xFF386641),
                    )),
                ]),
              );
            },
            childCount: _leaders.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

class _PodiumItem extends StatelessWidget {
  final _Leader leader;
  final double height;
  const _PodiumItem(this.leader, this.height);

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(leader.emoji, style: const TextStyle(fontSize: 28)),
      const SizedBox(height: 4),
      Text(leader.name.split(' ').first, style: const TextStyle(
        fontFamily: 'Inter', fontSize: 11,
        fontWeight: FontWeight.w600, color: Colors.white,
      )),
      const SizedBox(height: 6),
      Container(
        width: 72,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(38),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        ),
        child: Text('#${leader.rank}', style: const TextStyle(
          fontFamily: 'Inter', fontSize: 18,
          fontWeight: FontWeight.w900, color: Colors.white,
        )),
      ),
    ]);
  }
}

// Data models
class _Post {
  final String author, emoji, content, time;
  final int likes, comments;
  const _Post(this.author, this.emoji, this.content, this.time, this.likes, this.comments);
}

class _Leader {
  final String name, emoji;
  final int points, rank;
  const _Leader(this.name, this.emoji, this.points, this.rank);
}
