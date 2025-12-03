import 'package:flutter/material.dart';
import '../data/rice_data.dart';
import '../models/rice_variety.dart';
import 'rice_detail_page.dart';

class RiceListPage extends StatefulWidget {
  @override
  _RiceListPageState createState() => _RiceListPageState();
}

class _RiceListPageState extends State<RiceListPage> {
  String searchQuery = '';

  List<RiceVariety> get filteredRice {
    if (searchQuery.isEmpty) return riceVarieties;

    return riceVarieties.where((r) {
      return r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          r.description.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    int gridCount = width > 900 ? 3 : 2;

    /// ⭐ FIXED HERE: Shorter tiles on phones to avoid overflow
    double aspectRatio = width > 900 ? 1.25 : 0.78;

    return Scaffold(
      backgroundColor: Color(0xFFF7F4EF),

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(90),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          centerTitle: true,
          flexibleSpace: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Rice Cooking Guide",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 14),
            ],
          ),
        ),
      ),

      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: TextField(
                onChanged: (value) => setState(() => searchQuery = value),
                decoration: InputDecoration(
                  hintText: "Search for a rice variety...",
                  prefixIcon: Icon(Icons.search, color: Colors.green),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          SizedBox(height: 10),

          // ⭐ Expanded prevents overflow; adjusted aspect ratio prevents tall tiles
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: filteredRice.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCount,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: aspectRatio,
              ),
              itemBuilder: (context, index) {
                return PremiumRiceCard(rice: filteredRice[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
// PREMIUM MODERN CARD DESIGN (Updated for Android screen safety)
////////////////////////////////////////////////////////////////////////////////

class PremiumRiceCard extends StatelessWidget {
  final RiceVariety rice;

  const PremiumRiceCard({super.key, required this.rice});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RiceDetailPage(variety: rice),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              child: Stack(
                children: [
                  /// ⭐ FIXED HERE: Image height reduced (prevents overflow)
                  AspectRatio(
                    aspectRatio: 16 / 12, // was 16/10 — too tall
                    child: Image.asset(
                      rice.imagePath,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.45),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 10,
                    left: 12,
                    right: 12,
                    child: Text(
                      rice.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 4,
                            color: Colors.black45,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              child: Text(
                rice.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.8,
                  color: Colors.black87,
                  height: 1.30,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
