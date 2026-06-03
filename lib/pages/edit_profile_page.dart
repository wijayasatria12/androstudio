import 'package:flutter/material.dart';

class EditProfilePage extends StatelessWidget {
  final String nama;
  final String email;

  const EditProfilePage({
    super.key,
    required this.nama,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    final namaController =
        TextEditingController(text: nama);

    final emailController =
        TextEditingController(text: email);

    return Scaffold(
  backgroundColor: const Color(0xFFF8F9FA),

  appBar: AppBar(
    elevation: 0,
    centerTitle: true,
    backgroundColor: Colors.transparent,
    foregroundColor: Colors.black,
    title: const Text(
      "Edit Profile",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
  ),

body: SingleChildScrollView(
  padding: const EdgeInsets.all(24),
  child: Column(
    children: [

      const SizedBox(height: 10),

      CircleAvatar(
        radius: 55,
        backgroundColor: Colors.red.shade100,
        child: const Icon(
          Icons.person,
          size: 60,
          color: Colors.red,
        ),
      ),

      const SizedBox(height: 15),

      Text(
        nama,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      Text(
        email,
        style: const TextStyle(
          color: Colors.grey,
        ),
      ),

      const SizedBox(height: 35),

      TextField(
        controller: namaController,
        decoration: InputDecoration(
          labelText: "Nama Lengkap",
          prefixIcon: const Icon(Icons.person),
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
        controller: emailController,
        decoration: InputDecoration(
          labelText: "Email",
          prefixIcon: const Icon(Icons.email),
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
        child:ElevatedButton(
  onPressed: () {

    Navigator.pop(context, {
      "nama": namaController.text,
      "email": emailController.text,
    });

  },
  child: const Text("Simpan"),
),
      ),
    ],
  ),
),
    );
  }
}