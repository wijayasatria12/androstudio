import 'package:flutter/material.dart';

class AppInfoPage extends StatelessWidget {
  const AppInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
  elevation: 0,
  centerTitle: true,
  backgroundColor: Colors.transparent,
  foregroundColor: Colors.black,
  title: const Text(
    "Tentang Aplikasi",
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),
),

      body: SingleChildScrollView(
  padding: const EdgeInsets.all(24),
  child: Column(
    children: [

      Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.car_repair,
          size: 80,
          color: Colors.red,
        ),
      ),

      const SizedBox(height: 20),

      const Text(
        "SERVISYOK",
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 5),

      const Text(
        "Versi 1.0.0",
        style: TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),

      const SizedBox(height: 30),

      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
        child: const Column(
          children: [

            Text(
              "Tentang SERVISYOK",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            Text(
              "SERVISYOK adalah aplikasi layanan servis kendaraan yang memudahkan pengguna untuk memanggil mekanik ke lokasi atau melakukan reservasi bengkel secara online.",
              textAlign: TextAlign.center,
              style: TextStyle(
                height: 1.5,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 20),

      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
        child: const Column(
          children: [

            ListTile(
              leading: Icon(
                Icons.build,
                color: Colors.red,
              ),
              title: Text("Panggil Mekanik"),
            ),

            Divider(),

            ListTile(
              leading: Icon(
                Icons.calendar_month,
                color: Colors.red,
              ),
              title: Text("Reservasi Bengkel"),
            ),

            Divider(),

            ListTile(
              leading: Icon(
                Icons.support_agent,
                color: Colors.red,
              ),
              title: Text("Layanan Pelanggan"),
            ),

          ],
        ),
      ),

      const SizedBox(height: 30),

      const Text(
        "© 2025 SERVISYOK",
        style: TextStyle(
          color: Colors.grey,
        ),
      ),
    ],
  ),
),
    );
  }
}