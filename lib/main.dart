import 'package:flutter/material.dart';
import 'package:latihan_dari_pak_rmn/pages/prayer_time_page.dart';
import 'pages/home_page.dart';
import 'pages/calculator_page.dart';
import 'pages/portofolio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Atelier Ioforia',
      theme: ThemeData(useMaterial3: true),
      home: const MainNavigation(), // Kita panggil Host Navigasi di sini
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const CalculatorPage(),
    const PortfolioPage(),
    const PrayerTimesPage()
  ];

  // UPDATE: Warna diganti ke Light Cyan agar serasi
  static const Color cyanActive = Color(0xFF00BCD4);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // BODY akan berubah sesuai index yang dipilih
      body: _pages[_selectedIndex], 
      
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(0, Icons.home_filled, 'Home'),
            _navItem(1, Icons.calculate_outlined, 'Calculator'),
            _navItem(2, Icons.pie_chart_outline, 'Portfolio'),
            _navItem(3, Icons.access_time, 'Prayer Times'),
          ],
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    bool isActive = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index; // Mengubah halaman saat di klik
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? cyanActive : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isActive ? cyanActive : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}