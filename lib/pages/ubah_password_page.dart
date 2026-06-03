import 'package:flutter/material.dart';

class UbahPasswordPage extends StatelessWidget {
  const UbahPasswordPage({super.key});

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
    "Ubah Password",
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),
),

      body: SingleChildScrollView(
  padding: const EdgeInsets.all(24),
  child: Column(
    children: [

      CircleAvatar(
        radius: 55,
        backgroundColor: Colors.red.shade100,
        child: const Icon(
          Icons.lock,
          size: 60,
          color: Colors.red,
        ),
      ),

      const SizedBox(height: 20),

      const Text(
        "Keamanan Akun",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 5),

      const Text(
        "Perbarui password akun Anda",
        style: TextStyle(
          color: Colors.grey,
        ),
      ),

      const SizedBox(height: 35),

      TextField(
        obscureText: true,
        decoration: InputDecoration(
          labelText: "Password Lama",
          prefixIcon: const Icon(Icons.lock_outline),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      const SizedBox(height: 18),

      TextField(
        obscureText: true,
        decoration: InputDecoration(
          labelText: "Password Baru",
          prefixIcon: const Icon(Icons.lock_reset),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      const SizedBox(height: 18),

      TextField(
        obscureText: true,
        decoration: InputDecoration(
          labelText: "Konfirmasi Password",
          prefixIcon: const Icon(Icons.verified_user),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      const SizedBox(height: 35),

      SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          onPressed: () {
            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  "Password berhasil diubah",
                ),
              ),
            );
          },
          child: const Text(
            "Simpan Password",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  ),
),
    );
  }
}