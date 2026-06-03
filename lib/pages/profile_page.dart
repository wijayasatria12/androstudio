import 'package:flutter/material.dart';
import 'edit_profile_page.dart';
import 'ubah_password_page.dart';
import 'app_info_page.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  final String nama;
  final String email;

  const ProfilePage({
    super.key,
    required this.nama,
    required this.email,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

      class _ProfilePageState extends State<ProfilePage> {

  late String nama;
  late String email;

  @override
  void initState() {
    super.initState();

    nama = widget.nama;
    email = widget.email;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F7),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Center(
                child: Text(
                  "My Profile",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [

                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.red.shade100,
                    child: const Icon(
                      Icons.person,
                      size: 45,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                     Text(
                        nama,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                    Text(
                      email,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 35),

              profileMenu(
  icon: Icons.edit_outlined,
  title: "Edit Profile",
  onTap: () async {

    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfilePage(
          nama: nama,
          email: email,
        ),
      ),
    );

    if (hasil != null) {
      setState(() {
        nama = hasil["nama"];
        email = hasil["email"];
      });
    }

  },
),

              const SizedBox(height: 12),

              profileMenu(
                  icon: Icons.lock_outline,
                  title: "Ubah Kata Sandi",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UbahPasswordPage(),
                      ),
                    );
                  },
                ),

              const SizedBox(height: 12),

              profileMenu(
                  icon: Icons.info_outline,
                  title: "App Informasi",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AppInfoPage(),
                      ),
                    );
                  },
                ),

              const SizedBox(height: 12),

              profileMenu(
                icon: Icons.logout,
                title: "Keluar",
                iconColor: Colors.red,
                onTap: () {

                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title:
                            const Text("Keluar"),
                        content:
                            const Text(
                          "Yakin ingin keluar?",
                        ),
                        actions: [

                          TextButton(
                            onPressed: () {
                              Navigator.pop(
                                  context);
                            },
                            child:
                                const Text(
                                    "Batal"),
                          ),

                          ElevatedButton(
                            style:
                                ElevatedButton
                                    .styleFrom(
                              backgroundColor:
                                  Colors.red,
                            ),
                            onPressed: () {

  Navigator.pop(context); // tutup dialog dulu

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (_) => LoginPage(),
    ),
    (route) => false,
  );

},
                            child:
                                const Text(
                              "Keluar",
                              style: TextStyle(
                                color:
                                    Colors.white,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),

              const Spacer(),
            ],
          ),
        ),
      ),

bottomNavigationBar: BottomNavigationBar(
  currentIndex: 2,

  selectedItemColor: Colors.red,

  onTap: (index) {

    if (index == 0) {
      Navigator.pop(context);
    }

  },

  items: const [

    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      label: "Home",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.history),
      label: "History",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      label: "Profile",
    ),

  ],
),
    );
  }

  Widget profileMenu({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = Colors.black,
  }) {
    return InkWell(
      onTap: onTap,

      borderRadius:
          BorderRadius.circular(18),

      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withOpacity(
                0.04,
              ),
              blurRadius: 10,
            ),
          ],
        ),

        child: Row(
          children: [

            Container(
              width: 42,
              height: 42,

              decoration: BoxDecoration(
                color:
                    Colors.red.shade50,

                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
              ),

              child: Icon(
                icon,
                color: iconColor,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight:
                      FontWeight.w500,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}