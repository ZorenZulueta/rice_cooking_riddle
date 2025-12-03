import 'package:flutter/material.dart';
import '../models/rice_variety.dart';

class RiceDetailPage extends StatelessWidget {
  final RiceVariety variety;

  const RiceDetailPage({super.key, required this.variety});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0f4f8),

      body: CustomScrollView(
        slivers: [
          // ----------- HEADER IMAGE BAR --------------
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            stretch: true,
            backgroundColor: const Color(0xff5c6bc0),
            elevation: 2,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(bottom: 12),
              centerTitle: true,
              title: Text(
                variety.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  shadows: [
                    Shadow(blurRadius: 2, color: Colors.black38),
                  ],
                ),
              ),
              background: Image.asset(
                variety.imagePath,
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.3),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),

          // ----------- MAIN PAGE CONTENT --------------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ABOUT THIS RICE
                  const Text(
                    "About this Rice",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 12),

                  /// FIXED — readable line spacing
                  Text(
                    variety.description,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.45,       // FIXED (No more sticking)
                      color: Color(0xff455a64),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ----------- COOKING GUIDE CARD --------------
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Cooking Guide",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        const Divider(height: 24),

                        _infoItem(Icons.water_drop_outlined,
                            "Water Ratio", variety.waterRatio),

                        _infoItem(Icons.timer_outlined,
                            "Cook Time", variety.cookTime),

                        if (variety.soaking.isNotEmpty)
                          _infoItem(Icons.hourglass_empty_outlined,
                              "Soaking", variety.soaking),

                        _infoMulti("Method", variety.method),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ----------- EXPERT TIPS --------------
                  const Text(
                    "Expert Tips",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Column(
                    children: variety.tips
                        .map((tip) => _tipItem(tip))
                        .toList(),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- CLEAN FIXED ROW (No overflow!) ----------------
  Widget _infoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.indigo.shade300, size: 22),
          const SizedBox(width: 14),

          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),

          /// FIXED — prevents overflow when value is long
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xff455a64),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ----------- MULTI-LINE METHOD -----------------
  Widget _infoMulti(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              height: 1.35,
              color: Color(0xff455a64),
            ),
          ),
        ],
      ),
    );
  }

  // ----------- TIPS LIST ITEM -----------------
  Widget _tipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6, right: 10),
            child: Icon(Icons.check_circle_outline,
                color: Colors.green, size: 18),   // FIXED (was size 5)
          ),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
                color: Color(0xff455a64),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
