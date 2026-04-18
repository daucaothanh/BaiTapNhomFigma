import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Profile Tab (Screen 16)
// Hồ sơ cá nhân – Stats, Settings, Goals Progress
// ============================================================

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _white        = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // ── Header with Avatar ───────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Hồ sơ', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 20,
                        fontWeight: FontWeight.w800, color: Colors.white,
                      )),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/settings'),
                        child: const Icon(Icons.settings_outlined,
                            color: Colors.white70, size: 24),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Avatar
                  Stack(
                    children: [
                      Container(
                        width: 88, height: 88,
                        decoration: BoxDecoration(
                          color: const Color(0xFFC8E6C9),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: const Center(
                          child: Text('👤', style: TextStyle(fontSize: 42)),
                        ),
                      ),
                      Positioned(
                        bottom: 0, right: 0,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).pushNamed('/edit-profile'),
                          child: Container(
                            width: 26, height: 26,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFF66BB6A), width: 1.5),
                            ),
                            child: const Icon(Icons.edit_rounded,
                                size: 14, color: _primaryGreen),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Nguyễn Văn An', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 18,
                    fontWeight: FontWeight.w800, color: Colors.white,
                  )),
                  const SizedBox(height: 2),
                  const Text('@EcoHero_An · Hà Nội, Việt Nam', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 12, color: Colors.white70,
                  )),
                  const SizedBox(height: 16),
                  // Stats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/leaderboard'),
                        child: _StatPill('2,500', 'EcoPoints'),
                      ),
                      _vDivider(),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/badge-detail'),
                        child: _StatPill('3', 'Huy hiệu'),
                      ),
                      _vDivider(),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/streak'),
                        child: _StatPill('15', 'Ngày streak'),
                      ),
                      _vDivider(),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/search'),
                        child: _StatPill('128', 'Bạn bè'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ── CO2 Summary ──────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tổng quan CO₂', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15,
                    fontWeight: FontWeight.w700, color: _darkGreen,
                  )),
                  const SizedBox(height: 12),
                  Row(children: [
                    _SummaryCard('🌿', '412 kg', 'CO₂ tháng này', const Color(0xFFE8F5E9), _primaryGreen),
                    const SizedBox(width: 12),
                    _SummaryCard('📉', '-15%', 'So với tháng trước', const Color(0xFFE3F2FD), const Color(0xFF1976D2)),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    _SummaryCard('🏆', 'Hạng 4', 'Cộng đồng', const Color(0xFFFFF9C4), const Color(0xFFF9A825)),
                    const SizedBox(width: 12),
                    _SummaryCard('🌳', '3 cây', 'Đã trồng', const Color(0xFFE8F5E9), const Color(0xFF388E3C)),
                  ]),
                ],
              ),
            ),
          ),

          // ── Goals Progress ───────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      const Text('Mục tiêu đã chọn', style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14,
                        fontWeight: FontWeight.w700, color: _darkGreen,
                      )),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed('/goal-progress'),
                        child: const Text('Chi tiết →', style: TextStyle(
                          fontFamily: 'Inter', fontSize: 12,
                          fontWeight: FontWeight.w600, color: Color(0xFF386641))),
                      ),
                    ]),
                    const SizedBox(height: 14),
                    ..._goals.map((g) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        children: [
                          Row(children: [
                            Text(g.emoji, style: const TextStyle(fontSize: 18)),
                            const SizedBox(width: 8),
                            Expanded(child: Text(g.title, style: const TextStyle(
                              fontFamily: 'Inter', fontSize: 13,
                              fontWeight: FontWeight.w600, color: Color(0xFF3D3D3D),
                            ))),
                            Text('${(g.progress * 100).round()}%', style: TextStyle(
                              fontFamily: 'Inter', fontSize: 13,
                              fontWeight: FontWeight.w700, color: g.color,
                            )),
                          ]),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: g.progress, minHeight: 8,
                              backgroundColor: const Color(0xFFF0F0F0),
                              valueColor: AlwaysStoppedAnimation<Color>(g.color),
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ),

          // ── Settings Menu ────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Cài đặt', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15,
                    fontWeight: FontWeight.w700, color: _darkGreen,
                  )),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: _white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
                    ),
                    child: Column(
                      children: [
                        ..._menuItems.map((item) => _MenuItem(item: item)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Logout ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context)
                      .pushNamedAndRemoveUntil('/', (r) => false),
                  icon: const Icon(Icons.logout_rounded,
                      color: Color(0xFFE53935), size: 18),
                  label: const Text('Đăng xuất', style: TextStyle(
                    fontFamily: 'Inter', fontSize: 15,
                    fontWeight: FontWeight.w600, color: Color(0xFFE53935),
                  )),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE53935), width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ── Widgets ───────────────────────────────────────────────────
class _StatPill extends StatelessWidget {
  final String value, label;
  const _StatPill(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value, style: const TextStyle(
        fontFamily: 'Inter', fontSize: 16,
        fontWeight: FontWeight.w900, color: Colors.white,
      )),
      const SizedBox(height: 2),
      Text(label, style: const TextStyle(
        fontFamily: 'Inter', fontSize: 10, color: Colors.white70,
      )),
    ]);
  }
}

Widget _vDivider() => Container(
  width: 1, height: 32, color: Colors.white24,
);

class _SummaryCard extends StatelessWidget {
  final String emoji, value, label;
  final Color bg, textColor;
  const _SummaryCard(this.emoji, this.value, this.label, this.bg, this.textColor);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(
              fontFamily: 'Inter', fontSize: 15,
              fontWeight: FontWeight.w800, color: textColor,
            )),
            Text(label, style: const TextStyle(
              fontFamily: 'Inter', fontSize: 10, color: Color(0xFF9E9E9E),
            )),
          ]),
        ]),
      ),
    );
  }
}

class _GoalData {
  final String emoji, title;
  final double progress;
  final Color color;
  const _GoalData(this.emoji, this.title, this.progress, this.color);
}

const _goals = [
  _GoalData('🚴', 'Di chuyển xanh', 0.72, Color(0xFF29B6F6)),
  _GoalData('🥗', 'Ăn uống bền vững', 0.43, Color(0xFF66BB6A)),
  _GoalData('♻️', 'Phân loại rác', 0.60, Color(0xFF7E57C2)),
];

class _MenuItemData {
  final IconData icon;
  final String label;
  final Color color;
  final bool showDivider;
  final String route;
  const _MenuItemData(this.icon, this.label, this.color, this.route, {this.showDivider = true});
}

const _menuItems = [
  _MenuItemData(Icons.person_outline_rounded, 'Chỉnh sửa hồ sơ', Color(0xFF386641), '/edit-profile'),
  _MenuItemData(Icons.notifications_outlined, 'Thông báo', Color(0xFF1976D2), '/notifications'),
  _MenuItemData(Icons.privacy_tip_outlined, 'Quyền riêng tư', Color(0xFF7E57C2), '/privacy-policy'),
  _MenuItemData(Icons.language_rounded, 'Ngôn ngữ', Color(0xFF009688), '/change-language'),
  _MenuItemData(Icons.help_outline_rounded, 'Trợ giúp & Phản hồi', Color(0xFFF57C00), '/help-support',
      showDivider: false),
];

class _MenuItem extends StatelessWidget {
  final _MenuItemData item;
  const _MenuItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => Navigator.of(context).pushNamed(item.route),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: item.color.withAlpha(26),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, color: item.color, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(item.label, style: const TextStyle(
                fontFamily: 'Inter', fontSize: 14,
                fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D),
              ))),
              const Icon(Icons.chevron_right_rounded,
                  color: Color(0xFFBDBDBD), size: 20),
            ]),
          ),
        ),
        if (item.showDivider)
          const Divider(color: Color(0xFFF5F5F5), height: 1, indent: 64),
      ],
    );
  }
}
