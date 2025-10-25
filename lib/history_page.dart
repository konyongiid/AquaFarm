// File: history_page.dart

import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Data Sistem'),
        backgroundColor: Colors
            .transparent, // Menggunakan warna transparan agar menyatu dengan body
        elevation: 0,
        centerTitle: true,
      ),
      // Background Gradien agar konsisten dengan Dashboard
      body: Container(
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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Bagian 1: Kartu Grafik VWC (%)
              _buildHistoryCard(
                context,
                title: 'Grafik Kelembaban Tanah (VWC %)',
                icon: Icons.auto_graph,
                content: const Text(
                  '',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                color: Colors.blueAccent.withOpacity(0.1),
              ),

              const SizedBox(height: 20),

              // Bagian 2: Riwayat Siklus Penyiraman
              _buildHistoryCard(
                context,
                title: 'Riwayat Siklus Pompa',
                icon: Icons.history,
                content: Column(
                  children: [
                    // Mock data baris riwayat
                    _buildHistoryItem(
                      icon: Icons.check_circle_outline,
                      status: 'Selesai',
                      details: 'Otomatis - 18:30 WIB (Durasi: 45s)',
                      color: Colors.green,
                    ),
                    _buildHistoryItem(
                      icon: Icons.power_settings_new,
                      status: 'Manual Override',
                      details: 'Oleh Pengguna - 16:15 WIB (Durasi: 20s)',
                      color: Colors.redAccent,
                    ),
                    _buildHistoryItem(
                      icon: Icons.check_circle_outline,
                      status: 'Selesai',
                      details: 'Otomatis - 12:05 WIB (Durasi: 55s)',
                      color: Colors.green,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '',
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
                color: Colors.teal.withOpacity(0.1),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget pembantu untuk membuat item riwayat individual
  Widget _buildHistoryItem({
    required IconData icon,
    required String status,
    required String details,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  details,
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget pembantu untuk membuat kartu riwayat
  Widget _buildHistoryCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget content,
    required Color color,
  }) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: [
                Icon(icon, size: 30, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const Divider(color: Colors.white38, height: 25),
            content,
          ],
        ),
      ),
    );
  }
}
