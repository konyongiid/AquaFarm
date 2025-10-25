// File: dashboard_page.dart

import 'package:flutter/material.dart';
import 'manual_control_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // --- Data Fiktif (Mock Data) ---
  double vwcActual = 45.0; //data kelembaban
  bool isPumpOn = false; //status pompa
  // ---

  String getSoilStatus(double vwc) {
    if (vwc < 15.0) {
      return 'Sangat Kering (Perlu Disiram)';
    } else if (vwc >= 15.0 && vwc < 25.0) {
      return 'Agak Kering';
    } else {
      return 'Lembab Optimal';
    }
  }

  Color getVwcColor(double vwc) {
    if (vwc < 15.0) return Colors.red;
    if (vwc < 25.0) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // === START MODIFIKASI: Ganti teks dan menggunakan Ikon ===
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.spa, // Mengganti Image.asset dengan Icon
              size: 28,
              color: Colors.lightGreenAccent, // Memberi warna estetis
            ),
            const SizedBox(width: 8),
            // Mengubah teks dari 'UTS Project Monitor' menjadi 'AquaFarm'
            const Text('AquaFarm'),
          ],
        ),
        // === END MODIFIKASI ===
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        // Background Gradien
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2C5364), // Dark Blue-Green
              Color(0xFF0F2027), // Very Dark Blue
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0).copyWith(
            top:
                AppBar().preferredSize.height +
                MediaQuery.of(context).padding.top +
                16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Indikator Kelembaban Tanah (VWC)
              Card(
                color: Colors.white.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${vwcActual.toStringAsFixed(1)}%',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: getVwcColor(vwcActual),
                            ),
                          ),
                          const Text(
                            'VWC %',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            getSoilStatus(vwcActual),
                            style: const TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.eco_outlined,
                        size: 60,
                        color: getVwcColor(vwcActual),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 2. Status Pompa Air
              Card(
                color: Colors.white.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Pompa Air',
                            style: TextStyle(fontSize: 24, color: Colors.white),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Mode: Otomatis',
                            style: TextStyle(color: Colors.white54),
                          ),
                        ],
                      ),
                      Text(
                        isPumpOn ? 'ON' : 'OFF',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: isPumpOn
                              ? Colors.greenAccent
                              : Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // 3. Tombol Kontrol Manual (Navigasi Sekunder)
              ElevatedButton.icon(
                icon: const Icon(Icons.power_settings_new),
                label: const Text(
                  'Kontrol Manual (Override)',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // Navigasi ke Halaman Kontrol Manual
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ManualControlPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
