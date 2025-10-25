import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'history_page.dart';
import 'settings_page.dart'; // Impor file SettingsPage

void main() {
  runApp(const UTSProjectApp());
}

class UTSProjectApp extends StatelessWidget {
  const UTSProjectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Judul yang akan muncul di tab browser atau di multitasking mobile
      title: 'AquaFarm', 
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark, primarySwatch: Colors.blue),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; // Index halaman yang dipilih

  // Daftar halaman untuk BottomNavigationBar
  final List<Widget> _pages = [
    const DashboardPage(),
    const HistoryPage(),
    const SettingsPage(), // Menggunakan SettingsPage yang sudah dikustomisasi
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_graph),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor:
            Colors.grey, // Agar ikon terlihat saat tidak dipilih
        onTap: _onItemTapped,
      ),
    );
  }
}