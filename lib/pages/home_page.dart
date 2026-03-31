import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // Warna diperbarui ke Light Cyan (0xFF00BCD4)
  static const Color cyanActive = Color(0xFF00BCD4);
  static const Color textDark = Color(0xFF1A1D1F);
  static const Color textGrey = Color(0xFF6F767E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Menu di kiri
        leading: const Icon(Icons.menu, color: cyanActive),
        // Judul di tengah/kiri
        title: const Text(
          'The Atelier Ioforia',
          style: TextStyle(
            color: cyanActive,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            
            // Foto Profil
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/atha.jpg', // Ganti dengan path gambar lokalmu
                    width: 130,
                    height: 130,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: cyanActive,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: const Icon(Icons.verified, color: Colors.white, size: 16),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Badge Jabatan
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: cyanActive.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'CCIT STUDENT',
                style: TextStyle(
                  color: cyanActive,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ),

            const SizedBox(height: 12),
            const Text(
              'Athayafi Ahmad Munandhar',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: textDark,
              ),
            ),

            const SizedBox(height: 16),
            
            // Deskripsi
            IntrinsicHeight(
              child: Row(
                children: [
                  Container(width: 3, color: cyanActive.withOpacity(0.2)),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                      style: TextStyle(
                        fontSize: 15,
                        color: textGrey,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}