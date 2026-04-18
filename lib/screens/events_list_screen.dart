import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Events List Screen (Screen 57)
// ============================================================

class EventsListScreen extends StatefulWidget {
  const EventsListScreen({super.key});
  @override
  State<EventsListScreen> createState() => _EventsListScreenState();
}

class _EventsListScreenState extends State<EventsListScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _selFilter = 0;
  final Set<int> _saved = {};

  static const _filters = ['Tất cả', 'Sắp tới', 'Đã tham gia', 'Gần tôi'];

  static const _events = [
    _Event('🌳', 'Trồng cây Hồ Tây', '20/04/2025 · 7:00 SA', 'Hồ Tây, Hà Nội', 128, 'Miễn phí', Color(0xFF4CAF50)),
    _Event('♻️', 'Ngày Hội Tái Chế', '25/04/2025 · 8:00 SA', 'Công viên Thống Nhất', 254, 'Miễn phí', Color(0xFF29B6F6)),
    _Event('🚴', 'Đạp xe xanh Hà Nội', '27/04/2025 · 6:00 SA', 'Hồ Hoàn Kiếm', 412, 'Miễn phí', Color(0xFFF57C00)),
    _Event('🌱', 'Hội thảo Sống Xanh', '02/05/2025 · 2:00 CH', 'Trung tâm Hội nghị', 89, '50,000đ', Color(0xFF9C27B0)),
    _Event('💧', 'Làm sạch bờ sông', '05/05/2025 · 7:00 SA', 'Bờ sông Hồng, Hà Nội', 67, 'Miễn phí', Color(0xFF26C6DA)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Sự kiện xanh', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded, color: _green), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _filters.length,
              itemBuilder: (_, i) {
                final sel = i == _selFilter;
                return GestureDetector(
                  onTap: () => setState(() => _selFilter = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: sel ? _green : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: sel ? _green : const Color(0xFFE0E0E0)),
                    ),
                    child: Text(_filters[i], style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600,
                      color: sel ? Colors.white : const Color(0xFF666666),
                    )),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              itemCount: _events.length,
              itemBuilder: (_, i) {
                final e = _events[i];
                final isSaved = _saved.contains(i);
                return GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/event-detail'),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 120,
                          decoration: BoxDecoration(
                            color: e.color,
                            borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [
                                Text(e.emoji, style: const TextStyle(fontSize: 28)),
                                const SizedBox(width: 8),
                                SizedBox(
                                  width: 200,
                                  child: Text(e.name, style: const TextStyle(
                                    fontFamily: 'Inter', fontSize: 14,
                                    fontWeight: FontWeight.w700, color: _dark,
                                  ), maxLines: 1, overflow: TextOverflow.ellipsis),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () => setState(() {
                                    if (isSaved) _saved.remove(i); else _saved.add(i);
                                  }),
                                  child: Icon(
                                    isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                                    color: isSaved ? _green : const Color(0xFFBDBDBD),
                                    size: 22,
                                  ),
                                ),
                              ]),
                              const SizedBox(height: 6),
                              Row(children: [
                                const Icon(Icons.calendar_today_outlined, size: 13, color: Color(0xFF9E9E9E)),
                                const SizedBox(width: 4),
                                Text(e.date, style: const TextStyle(
                                  fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                                )),
                              ]),
                              const SizedBox(height: 4),
                              Row(children: [
                                const Icon(Icons.location_on_outlined, size: 13, color: Color(0xFF9E9E9E)),
                                const SizedBox(width: 4),
                                Text(e.location, style: const TextStyle(
                                  fontFamily: 'Inter', fontSize: 11, color: Color(0xFF9E9E9E),
                                )),
                              ]),
                              const SizedBox(height: 10),
                              Row(children: [
                                Icon(Icons.people_outline, size: 13, color: e.color),
                                const SizedBox(width: 4),
                                Text('${e.participants} người tham gia', style: TextStyle(
                                  fontFamily: 'Inter', fontSize: 11,
                                  color: e.color, fontWeight: FontWeight.w600,
                                )),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: e.fee == 'Miễn phí'
                                        ? const Color(0xFFE8F5E9)
                                        : const Color(0xFFFFF3E0),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(e.fee, style: TextStyle(
                                    fontFamily: 'Inter', fontSize: 10, fontWeight: FontWeight.w700,
                                    color: e.fee == 'Miễn phí' ? _green : const Color(0xFFF57C00),
                                  )),
                                ),
                              ]),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Event {
  final String emoji, name, date, location, fee;
  final int participants;
  final Color color;
  const _Event(this.emoji, this.name, this.date, this.location, this.participants, this.fee, this.color);
}
