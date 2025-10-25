// File: settings_page.dart

import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Mock Data untuk Pengaturan
  double _vwcThreshold = 25.0; // Ambang batas VWC minimum
  bool _isAutoMode = true; // Status Mode Operasi
  String _blynkToken = 'xxxx-token-anda-xxxx'; 
  
  // Waktu maksimal pompa menyala (pencegahan kegagalan)
  int _maxPumpTime = 60; // detik

  void _saveSettings() {
    // --- DI SINI LOGIKA UNTUK MENYIMPAN PENGATURAN KE BLYNK ---
    // (Misalnya, mengirim nilai _vwcThreshold ke Virtual Pin V10)
    // -----------------------------------------------------------
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengaturan berhasil disimpan dan dikirim ke perangkat!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Sistem'),
        backgroundColor: Colors.red[900], // Warna konsisten
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Bagian 1: Ambang Batas Otomatis
            _buildSettingsCard(
              title: 'Pengaturan Otomatisasi',
              children: [
                const Text(
                  'Atur Ambang Batas Kelembaban Tanah (VWC) Minimum:',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: _vwcThreshold,
                        min: 5,
                        max: 50,
                        divisions: 45,
                        label: '${_vwcThreshold.toStringAsFixed(1)}%',
                        onChanged: (double newValue) {
                          setState(() {
                            _vwcThreshold = newValue;
                          });
                        },
                      ),
                    ),
                    Text(
                      '${_vwcThreshold.toStringAsFixed(1)} %',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Divider(),
                // Pengaturan Waktu Maksimal Pompa
                ListTile(
                  leading: const Icon(Icons.timer, color: Colors.blueAccent),
                  title: const Text('Waktu Maksimal Pompa ON (Fail-Safe)'),
                  subtitle: Text('Pompa akan mati setelah $_maxPumpTime detik, walau VWC belum tercapai.'),
                  trailing: DropdownButton<int>(
                    value: _maxPumpTime,
                    items: [30, 45, 60, 90, 120].map((int value) {
                      return DropdownMenuItem<int>(
                        value: value,
                        child: Text('$value detik'),
                      );
                    }).toList(),
                    onChanged: (int? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _maxPumpTime = newValue;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),

            // Bagian 2: Mode Operasi
            _buildSettingsCard(
              title: 'Mode Operasi Sistem',
              children: [
                ListTile(
                  leading: const Icon(Icons.auto_mode, color: Colors.greenAccent),
                  title: const Text('Mode Otomatis'),
                  subtitle: const Text('Sistem bekerja berdasarkan ambang batas VWC.'),
                  trailing: Switch(
                    value: _isAutoMode,
                    onChanged: (bool newValue) {
                      setState(() {
                        _isAutoMode = newValue;
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 8.0),
                  child: Text(
                    _isAutoMode 
                      ? 'Saat ini: Otomatis. Pompa dikendalikan oleh perangkat.'
                      : 'Saat ini: Manual. Pompa HANYA dapat dikendalikan dari Dashboard (Override).',
                    style: TextStyle(
                      color: _isAutoMode ? Colors.green[300] : Colors.red[300],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Bagian 3: Informasi Sistem
            _buildSettingsCard(
              title: 'Informasi dan Koneksi',
              children: [
                ListTile(
                  leading: const Icon(Icons.wifi, color: Colors.cyan),
                  title: const Text('Status Koneksi Blynk'),
                  trailing: Text(
                    'Terhubung', 
                    style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.vpn_key, color: Colors.yellow),
                  title: const Text('Blynk Auth Token'),
                  subtitle: Text(_blynkToken),
                  onTap: () {
                    // Logika untuk menyalin token
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Auth Token disalin!'))
                    );
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 30),

            // Tombol Simpan
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('SIMPAN SEMUA PENGATURAN', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: _saveSettings,
            ),
          ],
        ),
      ),
    );
  }
  
  // Widget Pembantu untuk Kartu Pengaturan
  Widget _buildSettingsCard({required String title, required List<Widget> children}) {
    return Card(
      color: Colors.white.withOpacity(0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Divider(color: Colors.white24),
            ...children,
          ],
        ),
      ),
    );
  }
}