import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'dart:async'; // Tambahkan untuk Timer

class PrayerTimesPage extends StatefulWidget {
  const PrayerTimesPage({super.key});

  @override
  State<PrayerTimesPage> createState() => _PrayerTimesPageState();
}

class _PrayerTimesPageState extends State<PrayerTimesPage> {
  static const Color primaryCyan = Color(0xFF00BCD4);
  static const Color textDark = Color(0xFF1A1D1F);

  Map<String, dynamic>? prayerSchedule;
  bool isLoading = true;
  String errorMessage = "";
  
  // Variabel untuk waktu device
  late Timer _timer;
  String _deviceTime = "";

  @override
  void initState() {
    super.initState();
    fetchPrayerTimes();
    
    // Inisialisasi waktu device dan jalankan Timer setiap detik
    _deviceTime = DateFormat('HH:mm:ss').format(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _deviceTime = DateFormat('HH:mm:ss').format(DateTime.now());
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Matikan timer saat pindah halaman
    super.dispose();
  }

  // Fungsi Logika: Cek apakah waktu shalat tertentu "mendatang" (upcoming)
  bool _checkIfUpcoming(String? timeString) {
    if (timeString == null || timeString == "--:--") return false;
    try {
      final now = DateTime.now();
      final currentTime = DateFormat("HH:mm").parse(DateFormat("HH:mm").format(now));
      final prayerTime = DateFormat("HH:mm").parse(timeString);
      return prayerTime.isAfter(currentTime);
    } catch (e) {
      return false;
    }
  }

  // Fungsi menentukan shalat mana yang paling dekat selanjutnya
  String _getNextPrayerName() {
    if (prayerSchedule == null) return "DHUHR";
    if (_checkIfUpcoming(prayerSchedule!["subuh"])) return "SUBUH";
    if (_checkIfUpcoming(prayerSchedule!["dzuhur"])) return "DZUHUR";
    if (_checkIfUpcoming(prayerSchedule!["ashar"])) return "ASHAR";
    if (_checkIfUpcoming(prayerSchedule!["maghrib"])) return "MAGHRIB";
    if (_checkIfUpcoming(prayerSchedule!["isya"])) return "ISYA";
    return "SUBUH"; // Jika semua sudah lewat, kembali ke subuh (besok)
  }

  Future<void> fetchPrayerTimes() async {
    // Menggunakan DateTime.now agar bulan dan tahun otomatis mengikuti device
    final now = DateTime.now();
    final String apiUrl = "https://api.myquran.com/v2/sholat/jadwal/1219/${now.year}/${now.month.toString().padLeft(2, '0')}"; 

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final dayOfMonth = now.day - 1; 
        setState(() {
          prayerSchedule = data['data']['jadwal'][dayOfMonth];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = "Gagal mengambil data";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "Terjadi kesalahan koneksi";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final nextPrayer = _getNextPrayerName();

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: primaryCyan),
        title: const Text('Prayer Times',
            style: TextStyle(color: textDark, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator(color: primaryCyan))
        : errorMessage.isNotEmpty
          ? Center(child: Text(errorMessage))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  _buildHeaderCard(nextPrayer),
                  const SizedBox(height: 24),
                  _buildPrayerItem("Subuh", prayerSchedule?["subuh"] ?? "--:--", Icons.wb_twilight, isUpcoming: nextPrayer == "SUBUH"),
                  _buildPrayerItem("Sunrise", prayerSchedule?["terbit"] ?? "--:--", Icons.wb_sunny_outlined),
                  _buildPrayerItem("Dzuhur", prayerSchedule?["dzuhur"] ?? "--:--", Icons.wb_sunny, isUpcoming: nextPrayer == "DZUHUR"),
                  _buildPrayerItem("Ashar", prayerSchedule?["ashar"] ?? "--:--", Icons.cloud_queue, isUpcoming: nextPrayer == "ASHAR"),
                  _buildPrayerItem("Maghrib", prayerSchedule?["maghrib"] ?? "--:--", Icons.nights_stay_outlined, isUpcoming: nextPrayer == "MAGHRIB"),
                  _buildPrayerItem("Isya", prayerSchedule?["isya"] ?? "--:--", Icons.bedtime, isUpcoming: nextPrayer == "ISYA"),
                ],
              ),
            ),
    );
  }

 Widget _buildHeaderCard(String nextName) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      // MENGGUNAKAN LIGHT CYAN
      color: const Color(0xFFB2EBF2), 
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.cyan.withOpacity(0.1),
          blurRadius: 20,
          offset: const Offset(0, 10),
        )
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("CURRENT DEVICE TIME", 
            style: TextStyle(color: Color(0xFF006064), fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        // Jam Device Real-time
        Text(_deviceTime, 
            style: const TextStyle(color: Color(0xFF006064), fontSize: 42, fontWeight: FontWeight.bold)),
        Text("Next Prayer: $nextName", 
            style: const TextStyle(color: Color(0xFF00838F), fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            // Warna kontainer lokasi dibuat sedikit lebih gelap dari background agar terlihat
            color: Colors.black.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFF006064), size: 20),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Kota Bogor, Jawa Barat", 
                      style: TextStyle(color: Color(0xFF006064), fontWeight: FontWeight.bold)),
                  Text(DateFormat('EEEE, d MMM yyyy').format(DateTime.now()), 
                      style: const TextStyle(color: Color(0xFF00838F), fontSize: 11)),
                ],
              )
            ],
          ),
        )
      ],
    ),
  );
}

  Widget _buildPrayerItem(String name, String time, IconData icon, {bool isUpcoming = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isUpcoming ? Border.all(color: primaryCyan.withOpacity(0.5), width: 2) : null,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF1F8F7), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: primaryCyan),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                if (isUpcoming)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: primaryCyan.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
                    child: const Text("UPCOMING", style: TextStyle(color: primaryCyan, fontSize: 9, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          ),
          Text(time, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isUpcoming ? primaryCyan : textDark)),
        ],
      ),
    );
  }
}