import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Followers / Following Screen (Screen 77)
// ============================================================

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key});
  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen>
    with SingleTickerProviderStateMixin {
  static const _green     = Color(0xFF386641);
  static const _darkGreen = Color(0xFF2D5236);
  static const _bgLight   = Color(0xFFF2F8F2);

  late final TabController _tab;
  final Set<int> _following = {0, 2, 4};

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  static const List<_User> _followers = [
    _User('Minh Khoa', '🚴', '4.2k điểm', 'Hà Nội'),
    _User('Hương Giang', '🥗', '3.8k điểm', 'TP.HCM'),
    _User('Tuấn Anh', '♻️', '2.3k điểm', 'Đà Nẵng'),
    _User('Lan Anh', '🌳', '1.9k điểm', 'Cần Thơ'),
    _User('Nam Hải', '💧', '1.5k điểm', 'Huế'),
    _User('Thu Thảo', '⚡', '980 điểm', 'Hà Nội'),
  ];

  static const List<_User> _followings = [
    _User('Phương Linh', '🌟', '4.8k điểm', 'Hà Nội'),
    _User('Minh Khoa', '🚴', '4.2k điểm', 'Hà Nội'),
    _User('Lan Anh', '🌳', '1.9k điểm', 'Cần Thơ'),
    _User('EcoTrack Official', '🌿', 'Tài khoản chính thức', 'Việt Nam'),
    _User('Nam Hải', '💧', '1.5k điểm', 'Huế'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _darkGreen, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Kết nối', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _darkGreen,
        )),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Container(
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFDCEDC8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(8)),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: _darkGreen,
                labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600),
                tabs: [
                  Tab(text: 'Người theo dõi  ${_followers.length}'),
                  Tab(text: 'Đang theo dõi  ${_followings.length}'),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          _buildList(context, _followers, isFollowers: true),
          _buildList(context, _followings, isFollowers: false),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, List<_User> users, {required bool isFollowers}) {
    return Column(children: [
      // Search bar
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: const Row(children: [
            SizedBox(width: 12),
            Icon(Icons.search, size: 18, color: Color(0xFF9E9E9E)),
            SizedBox(width: 8),
            Text('Tìm kiếm...', style: TextStyle(
              fontFamily: 'Inter', fontSize: 13, color: Color(0xFF9E9E9E),
            )),
          ]),
        ),
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          itemCount: users.length,
          itemBuilder: (_, i) {
            final u = users[i];
            final isFollowed = _following.contains(i);
            return GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/friend-profile'),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)],
                ),
                child: Row(children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFE8F5E9),
                    child: Text(u.emoji, style: const TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(u.name, style: const TextStyle(
                      fontFamily: 'Inter', fontSize: 13,
                      fontWeight: FontWeight.w700, color: _darkGreen,
                    )),
                    const SizedBox(height: 2),
                    Row(children: [
                      const Icon(Icons.location_on_rounded, size: 11, color: Color(0xFF9E9E9E)),
                      const SizedBox(width: 2),
                      Text(u.location, style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                      )),
                      const SizedBox(width: 8),
                      Text(u.points, style: const TextStyle(
                        fontFamily: 'Inter', fontSize: 11,
                        fontWeight: FontWeight.w600, color: _green,
                      )),
                    ]),
                  ])),
                  GestureDetector(
                    onTap: () => setState(() {
                      if (isFollowed) _following.remove(i); else _following.add(i);
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: isFollowed ? const Color(0xFFE8F5E9) : _green,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isFollowed ? _green : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        isFollowed ? 'Đang theo' : 'Theo dõi',
                        style: TextStyle(
                          fontFamily: 'Inter', fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isFollowed ? _green : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
    ]);
  }
}

class _User {
  final String name, emoji, points, location;
  const _User(this.name, this.emoji, this.points, this.location);
}
