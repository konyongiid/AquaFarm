import 'package:flutter/material.dart';

class ManualControlPage extends StatelessWidget {
  const ManualControlPage({super.key});

  // Fungsi fiktif untuk mengirim perintah ke Blynk
  void sendCommandToBlynk(BuildContext context, bool turnOn) {
    String command = turnOn ? 'NYALA' : 'MATI';

    // --- DI SINI AKAN MENGIRIM PERINTAH KE BLYNK ---
    // Misalnya, menggunakan library Blynk API atau HTTP Request ke server.
    // Kirim nilai 1 ke Virtual Pin (misal V1) untuk ON, dan 0 untuk OFF.
    // ----------------------------------------------------

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Perintah $command dikirim ke Pompa. Mode Otomatis dinonaktifkan sementara.',
        ),
      ),
    );
    // Kembali ke Dashboard setelah perintah dikirim
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kontrol Manual'),
        backgroundColor: Colors.red[900],
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Peringatan: Menggunakan kontrol manual akan MENGESAMPINGKAN logika otomatis (flowchart) sampai Anda kembali ke mode otomatis atau waktu timeout habis.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.yellow, fontSize: 16),
            ),
            const SizedBox(height: 50),
            // Tombol Nyalakan Pompa
            ElevatedButton.icon(
              icon: const Icon(Icons.water, size: 30),
              label: const Text(
                'NYALAKAN POMPA',
                style: TextStyle(fontSize: 22),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () => sendCommandToBlynk(context, true),
            ),
            const SizedBox(height: 30),
            // Tombol Matikan Pompa
            ElevatedButton.icon(
              icon: const Icon(Icons.power_off, size: 30),
              label: const Text(
                'MATIKAN POMPA',
                style: TextStyle(fontSize: 22),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () => sendCommandToBlynk(context, false),
            ),
          ],
        ),
      ),
    );
  }
}
