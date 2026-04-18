import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Eco Recipe Screen (Screen 67)
// ============================================================

class EcoRecipeScreen extends StatefulWidget {
  const EcoRecipeScreen({super.key});
  @override
  State<EcoRecipeScreen> createState() => _EcoRecipeScreenState();
}

class _EcoRecipeScreenState extends State<EcoRecipeScreen> {
  static const _green = Color(0xFF386641);
  static const _dark  = Color(0xFF2D5236);
  int _selCat = 0;

  static const _cats = ['Tất cả', '🥗 Salad', '🍲 Canh', '🥘 Xào', '🌯 Bánh'];

  static const _recipes = [
    _Recipe('🥗', 'Salad rau củ quinoa', '25 phút', '2 người', '0.3 kg CO₂', 'Dễ', Color(0xFF4CAF50)),
    _Recipe('🍲', 'Canh đậu hũ rau củ', '30 phút', '4 người', '0.2 kg CO₂', 'Dễ', Color(0xFF29B6F6)),
    _Recipe('🌯', 'Bánh mì sandwich chay', '15 phút', '2 người', '0.15 kg CO₂', 'Rất dễ', Color(0xFFFDD835)),
    _Recipe('🥘', 'Bí đỏ xào sả ớt', '20 phút', '3 người', '0.18 kg CO₂', 'Dễ', Color(0xFFF57C00)),
    _Recipe('🍲', 'Súp rau củ đậu lăng', '35 phút', '4 người', '0.25 kg CO₂', 'Trung bình', Color(0xFF66BB6A)),
    _Recipe('🥗', 'Gỏi cuốn chay', '20 phút', '4 người', '0.12 kg CO₂', 'Dễ', Color(0xFF9CCC65)),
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
        title: const Text('Công thức xanh', style: TextStyle(
          fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w800, color: _dark,
        )),
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded, color: _green), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Category chips
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _cats.length,
              itemBuilder: (_, i) {
                final sel = i == _selCat;
                return GestureDetector(
                  onTap: () => setState(() => _selCat = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: sel ? _green : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: sel ? _green : const Color(0xFFE0E0E0)),
                    ),
                    child: Text(_cats[i], style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600,
                      color: sel ? Colors.white : const Color(0xFF666666),
                    )),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.82,
              ),
              itemCount: _recipes.length,
              itemBuilder: (_, i) {
                final r = _recipes[i];
                return GestureDetector(
                  onTap: () {},
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 100,
                          decoration: BoxDecoration(
                            color: r.color.withAlpha(26),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          child: Center(child: Text(r.emoji, style: const TextStyle(fontSize: 48))),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.name, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
                                  fontWeight: FontWeight.w700, color: _dark),
                                  maxLines: 2, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 6),
                              Row(children: [
                                Icon(Icons.timer_outlined, size: 11, color: r.color),
                                const SizedBox(width: 3),
                                Text(r.time, style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: r.color)),
                                const SizedBox(width: 8),
                                Icon(Icons.people_outline, size: 11, color: r.color),
                                const SizedBox(width: 3),
                                Text(r.servings, style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: r.color)),
                              ]),
                              const SizedBox(height: 6),
                              Row(children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(r.co2, style: const TextStyle(fontFamily: 'Inter', fontSize: 9,
                                      fontWeight: FontWeight.w700, color: _green)),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: r.color.withAlpha(26),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(r.difficulty, style: TextStyle(fontFamily: 'Inter', fontSize: 9,
                                      fontWeight: FontWeight.w700, color: r.color)),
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

class _Recipe {
  final String emoji, name, time, servings, co2, difficulty;
  final Color color;
  const _Recipe(this.emoji, this.name, this.time, this.servings, this.co2, this.difficulty, this.color);
}
