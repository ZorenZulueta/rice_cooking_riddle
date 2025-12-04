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

    double aspectRatio = width > 900 ? 0.95 : 0.75;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Rice Cooking Guide",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 26,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),

      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: TextField(
                onChanged: (value) => setState(() => searchQuery = value),
                decoration: const InputDecoration(
                  hintText: "Search for a rice variety...",
                  prefixIcon: Icon(Icons.search, color: Colors.green),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          // GRID VIEW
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
// PREMIUM RICE CARD — FIXED WITH RICE NAME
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
          color: Colors.green.shade700,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: AspectRatio(
                aspectRatio: 16 / 12,
                child: Image.asset(
                  rice.imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // RICE NAME (ADDED BACK)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
              child: Text(
                rice.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // DESCRIPTION
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
              child: Text(
                rice.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.5,
                  color: Colors.white.withOpacity(0.85),
                  height: 1.25,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
