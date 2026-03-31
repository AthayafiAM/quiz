import 'package:flutter/material.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  // Warna Light Cyan Utama agar serasi
  static const Color primaryCyan = Color(0xFF00BCD4);
  static const Color textDark = Color(0xFF1A1D1F);
  static const Color textGrey = Color(0xFF6F767E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: primaryCyan),
        title: const Text(
          'The Digital Atelier',
          style: TextStyle(
            color: primaryCyan,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Portfolio',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            IntrinsicHeight(
              child: Row(
                children: [
                  Container(width: 3, color: primaryCyan.withOpacity(0.3)),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'A curated selection of architectural digital experiences and bespoke technical solutions crafted at the Atelier.',
                      style: TextStyle(fontSize: 14, color: textGrey, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Daftar Project
            _buildProjectCard(
              title: "Kikirara Vivi",
              subtitle: "NNNNNNNNNNNNNNNNNNN VIVI!!!!!!",
              imagePath: "assets/images/vivi.png", // Sesuaikan path asset kamu
              isFeatured: false,
            ),
            const SizedBox(height: 20),
            _buildProjectCard(
              title: "Final Fantasy 7 Remake INTERgrade",
              subtitle: "Good game with good graphic with good story, tifa is cute ",
              imagePath: "assets/images/ff7remake.jpg", 
              isFeatured: false,
            ),
            const SizedBox(height: 20),
            _buildProjectCard(
              title: "Domain Expansion",
              subtitle: "Ryoiki Tenkai: malevolent Shrine",
              imagePath: "assets/images/3_way_domain.jpg",
              isFeatured: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard({
    required String title,
    required String subtitle,
    required String imagePath,
    bool isFeatured = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  imagePath,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Jika gambar belum ada, tampilkan placeholder warna agar tidak error
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey[200],
                    child: const Icon(Icons.image, color: Colors.grey),
                  ),
                ),
              ),
              if (isFeatured)
                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: primaryCyan,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "FEATURED",
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textDark),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: const TextStyle(fontSize: 13, color: textGrey),
                      ),
                    ],
                  ),
                ),
                if (isFeatured)
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryCyan,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text("View Details", style: TextStyle(fontSize: 12)),
                  )
                else
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Text("View Details", style: TextStyle(fontSize: 12, color: primaryCyan)),
                    label: const Icon(Icons.arrow_forward, size: 16, color: primaryCyan),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}