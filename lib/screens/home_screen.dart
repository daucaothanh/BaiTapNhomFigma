import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'log_tab.dart';
import 'challenge_tab.dart';
import 'community_tab.dart';
import 'profile_tab.dart';

// ============================================================
// EcoTrack – Home Screen (Dashboard)
// Gồm: greeting, CO2 stat card, weekly chart, categories,
//       5-day roadmap, bottom navigation bar
// ============================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

  // Tabs: Home, Log, Thử thách, Cộng đồng, Profile
  static const List<_NavItem> _tabs = [
    _NavItem(icon: Icons.home_rounded,           label: 'Home'),
    _NavItem(icon: Icons.edit_note_rounded,      label: 'Log'),
    _NavItem(icon: Icons.emoji_events_rounded,   label: 'Thử thách'),
    _NavItem(icon: Icons.people_rounded,         label: 'Cộng đồng'),
    _NavItem(icon: Icons.person_rounded,         label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      body: IndexedStack(
        index: _selectedTab,
        children: const [
          _HomeTab(),
          LogTab(),
          ChallengeTab(),
          CommunityTab(),
          ProfileTab(),
        ],
      ),
      bottomNavigationBar: _BottomNavBar(
        selectedIndex: _selectedTab,
        items: _tabs,
        onTap: (i) => setState(() => _selectedTab = i),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// HOME TAB
// ─────────────────────────────────────────────────────────────
class _HomeTab extends StatelessWidget {
  const _HomeTab();

  // Data
  static const String _userName   = 'Văn An';
  static const String _date       = 'Thứ Năm, 5.10/4';
  static const double _co2Today   = 2.5;
  static const double _co2Goal    = 5.0;
  static const double _co2Week    = 22.4;
  static const double _co2PrevWeek = 28.1;

  // Weekly bars: T2–T6
  static const List<double> _weeklyBars = [4.2, 3.8, 5.1, 2.5, 6.8];
  static const List<String> _weekLabels = ['T2', 'T3', 'T4', 'T5', 'T6'];

  // CO2 categories
  static const List<_Category> _categories = [
    _Category('Đi lại',    0.40, Color(0xFFF57C00)),
    _Category('Ăn uống',   0.35, Color(0xFF66BB6A)),
    _Category('Điện',      0.15, Color(0xFFA5D6A7)),
    _Category('Khác',      0.10, Color(0xFF2E7D32)),
  ];

  // 5-day roadmap tasks
  static const List<_Task> _tasks = [
    _Task('Đi xe buýt đến công ty',   true,  'Nhẹ — giảm 10%'),
    _Task('Ăn chay trưa',             true,  'Đã hoàn thành'),
    _Task('Tắt đèn khi ra ngoài',     false, 'Chưa log'),
    _Task('Hạn chế dùng túi nhựa',   false, 'Chưa log'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          SliverToBoxAdapter(child: _buildCo2Card(context)),
          SliverToBoxAdapter(child: _buildWeeklySection(context)),
          SliverToBoxAdapter(child: _buildCategories(context)),
          SliverToBoxAdapter(child: _buildRoadmap(context)),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  // ── Header ──────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chào $_userName 👋',
                  style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 22,
                    fontWeight: FontWeight.w800, color: Color(0xFF2D5236),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Hôm nay $_date',
                  style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 13, color: Color(0xFF7BAD7B),
                  ),
                ),
              ],
            ),
          ),
          // Notification bell
          GestureDetector(
            onTap: () => Navigator.of(context).pushNamed('/notifications'),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 8)],
              ),
              child: const Icon(Icons.notifications_outlined, color: Color(0xFF386641), size: 20),
            ),
          ),
        ],
      ),
    );
  }

  // ── Main CO2 Card ────────────────────────────────────────────
  Widget _buildCo2Card(BuildContext context) {
    final pct = (_co2Today / _co2Goal).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pushNamed('/weekly-report'),
        child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: const Color(0xFF386641).withAlpha(77),
                blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('CO₂ hôm nay',
                style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                    color: Colors.white70, fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '$_co2Today',
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 44,
                      fontWeight: FontWeight.w900, color: Colors.white, height: 1),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 8, left: 4),
                  child: Text('kg CO₂',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 16,
                          color: Colors.white70, fontWeight: FontWeight.w500)),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(51),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Mục tiêu: $_co2Goal kg',
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 8,
                backgroundColor: Colors.white.withAlpha(64),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Gần đạt mục tiêu hôm nay! 🌿',
              style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Colors.white.withAlpha(230)),
            ),
          ],
        ),
      ),
      ),
    );
  }

  // ── Weekly Chart Section ─────────────────────────────────────
  Widget _buildWeeklySection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(children: [
              const Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('CO₂ tuần này', style: TextStyle(fontFamily: 'Inter',
                      fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF2D5236))),
                  SizedBox(height: 2),
                  Text('22.4 kg — giảm 20% so với tuần trước',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF7BAD7B))),
                ]),
              ),
              _statChip('${_co2Week}kg', 'Tuần này'),
              const SizedBox(width: 8),
              _statChip('${_co2PrevWeek}kg', 'Tuần trước', dim: true),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/weekly-report'),
                child: const Text('Xem →',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                        fontWeight: FontWeight.w600, color: Color(0xFF386641))),
              ),
            ]),
            const SizedBox(height: 18),
            // Bar chart
            SizedBox(
              height: 100,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(_weeklyBars.length, (i) {
                  final isToday = i == 3; // T5 = today
                  final maxVal  = _weeklyBars.reduce(math.max);
                  final barH    = (_weeklyBars[i] / maxVal) * 80;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('${_weeklyBars[i]}',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 9,
                              color: isToday ? const Color(0xFF386641) : const Color(0xFF9E9E9E))),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOut,
                        width: 32, height: barH,
                        decoration: BoxDecoration(
                          color: isToday ? const Color(0xFF386641) : const Color(0xFFC8E6C9),
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(_weekLabels[i],
                          style: TextStyle(fontFamily: 'Inter', fontSize: 11,
                              fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                              color: isToday ? const Color(0xFF386641) : const Color(0xFF9E9E9E))),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statChip(String value, String label, {bool dim = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: dim ? const Color(0xFFF5F5F5) : const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(children: [
        Text(value, style: TextStyle(fontFamily: 'Inter', fontSize: 13,
            fontWeight: FontWeight.w700, color: dim ? const Color(0xFF9E9E9E) : const Color(0xFF2E7D32))),
        Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: Color(0xFF9E9E9E))),
      ]),
    );
  }

  // ── CO2 Categories ───────────────────────────────────────────
  Widget _buildCategories(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pushNamed('/carbon-calculator'),
        child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Phân loại CO₂',
                style: TextStyle(fontFamily: 'Inter', fontSize: 15,
                    fontWeight: FontWeight.w700, color: Color(0xFF2D5236))),
            const SizedBox(height: 14),
            // Stacked bar
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                height: 14,
                child: Row(
                  children: _categories.map((c) => Expanded(
                    flex: (c.ratio * 100).round(),
                    child: Container(color: c.color),
                  )).toList(),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Legend
            Wrap(
              spacing: 12, runSpacing: 8,
              children: _categories.map((c) => Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 10, height: 10,
                    decoration: BoxDecoration(color: c.color, borderRadius: BorderRadius.circular(2))),
                const SizedBox(width: 5),
                Text('${c.name} ${(c.ratio * 100).round()}%',
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF666666))),
              ])).toList(),
            ),
            const SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/carbon-calculator'),
                child: const Text('Tính toán chi tiết →',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                        fontWeight: FontWeight.w600, color: Color(0xFF386641))),
              ),
            ]),
          ],
        ),
      ),
      ),
    );
  }

  // ── 5-day Roadmap ────────────────────────────────────────────
  Widget _buildRoadmap(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Lộ trình hôm nay',
                  style: TextStyle(fontFamily: 'Inter', fontSize: 15,
                      fontWeight: FontWeight.w700, color: Color(0xFF2D5236))),
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/log-history'),
                child: const Text('Xem lịch sử →',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                        fontWeight: FontWeight.w600, color: Color(0xFF386641))),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ..._tasks.map((t) => _buildTaskCard(context, t)),
        ],
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, _Task task) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(
        task.done ? '/log-history' : '/add-log',
      ),
      child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: task.done ? const Color(0xFFE8F5E9) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: task.done ? const Color(0xFFA5D6A7) : const Color(0xFFE0E0E0),
          width: 1.2,
        ),
      ),
      child: Row(children: [
        Container(
          width: 24, height: 24,
          decoration: BoxDecoration(
            color: task.done ? const Color(0xFF386641) : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: task.done ? const Color(0xFF386641) : const Color(0xFFBDBDBD),
              width: 2,
            ),
          ),
          child: task.done
              ? const Icon(Icons.check, size: 14, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(task.name,
              style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: task.done ? const Color(0xFF2D5236) : const Color(0xFF424242),
                  decoration: task.done ? TextDecoration.lineThrough : null)),
          Text(task.sub,
              style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: Color(0xFF9E9E9E))),
        ])),
        Icon(task.done ? Icons.check_circle : Icons.add_circle_outline,
            color: task.done ? const Color(0xFF386641) : const Color(0xFFBDBDBD),
            size: 20),
      ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Bottom Navigation Bar
// ─────────────────────────────────────────────────────────────
class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final List<_NavItem> items;
  final ValueChanged<int> onTap;

  const _BottomNavBar({
    required this.selectedIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 16, offset: const Offset(0, -2))],
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          final isSelected = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE8F5E9) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(items[i].icon, size: 22,
                      color: isSelected ? const Color(0xFF386641) : const Color(0xFFBDBDBD)),
                ),
                const SizedBox(height: 3),
                Text(items[i].label,
                    style: TextStyle(fontFamily: 'Inter', fontSize: 10,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                        color: isSelected ? const Color(0xFF386641) : const Color(0xFFBDBDBD))),
              ]),
            ),
          );
        }),
      ),
    );
  }
}

// _PlaceholderTab removed – all tabs now use real implementations

// ─────────────────────────────────────────────────────────────
// Data models
// ─────────────────────────────────────────────────────────────
class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

class _Category {
  final String name;
  final double ratio;
  final Color color;
  const _Category(this.name, this.ratio, this.color);
}

class _Task {
  final String name;
  final bool done;
  final String sub;
  const _Task(this.name, this.done, this.sub);
}
