
import 'package:flutter/material.dart';
import 'dart:async';

class ReservasiBengkelPage extends StatefulWidget {
  const ReservasiBengkelPage({super.key});

  @override
  State<ReservasiBengkelPage> createState() =>
      _ReservasiBengkelPageState();
}

class _ReservasiBengkelPageState
    extends State<ReservasiBengkelPage> {

  final TextEditingController searchController =
      TextEditingController();

  String selectedCity = "Bogor";
  String searchText = "";

  final List<Map<String, String>> allBengkel = [

    {
      "nama": "PT. Murni Motor - Bogor",
      "alamat": "Jl. Siliwangi Bogor",
      "kota": "Bogor",
      "gambar":
          "https://images.unsplash.com/photo-1486006920555-c77dcf18193c?q=80&w=800"
    },

    {
      "nama": "Bengkel Jaya Bogor",
      "alamat": "Jl. Pajajaran Bogor",
      "kota": "Bogor",
      "gambar":
          "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?q=80&w=800"
    },

    {
      "nama": "Bogor Auto Service",
      "alamat": "Jl. Yasmin Bogor",
      "kota": "Bogor",
      "gambar":
          "https://images.unsplash.com/photo-1503376780353-7e6692767b70?q=80&w=800"
    },

    {
      "nama": "Jakarta Service Center",
      "alamat": "Jl. Sudirman Jakarta",
      "kota": "Jakarta",
      "gambar":
          "https://images.unsplash.com/photo-1517524206127-48bbd363f3d7?q=80&w=800"
    },

    {
      "nama": "Bekasi Motor",
      "alamat": "Jl. Ahmad Yani Bekasi",
      "kota": "Bekasi",
      "gambar":
          "https://images.unsplash.com/photo-1502877338535-766e1452684a?q=80&w=800"
    },
  ];

  List<Map<String, String>> get filteredBengkel {

    return allBengkel.where((bengkel) {

      final cocokSearch = bengkel['nama']!
          .toLowerCase()
          .contains(searchText.toLowerCase());

      if (searchText.isEmpty) {
        return bengkel['kota'] == selectedCity;
      }

      return cocokSearch;

    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfffafafa),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading:
            const BackButton(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              "Reservasi Bengkel",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Booking bengkel tanpa ribet",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(18),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(0.03),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: TextField(
                controller: searchController,

                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },

                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Cari Bengkel",
                  prefixIcon: Icon(Icons.search),
                  contentPadding:
                      EdgeInsets.all(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                cityButton("Bogor"),

                const SizedBox(width: 10),

                cityButton("Jakarta"),

                const SizedBox(width: 10),

                cityButton("Bekasi"),
              ],
            ),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                physics:
                    const BouncingScrollPhysics(),

                itemCount:
                    filteredBengkel.length,

                itemBuilder: (context, index) {

                  final bengkel =
                      filteredBengkel[index];

                  return GestureDetector(

                    onTap: () async {

                      final hasilBooking =
                          await Navigator.push(

                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              DetailReservasiPage(
                            nama:
                                bengkel["nama"]!,
                            alamat:
                                bengkel["alamat"]!,
                            gambar:
                                bengkel["gambar"]!,
                          ),
                        ),
                      );

                      if (hasilBooking != null) {

                        Navigator.pop(
                          context,
                          hasilBooking,
                        );
                      }
                    },

                    child: bengkelCard(
                      bengkel["nama"]!,
                      bengkel["alamat"]!,
                      bengkel["gambar"]!,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cityButton(String city) {

    bool active = selectedCity == city;

    return GestureDetector(

      onTap: () {
        setState(() {
          selectedCity = city;
        });
      },

      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color:
              active ? Colors.red : Colors.white,

          borderRadius:
              BorderRadius.circular(25),

          border: Border.all(
            color: Colors.red,
          ),
        ),

        child: Text(
          city,

          style: TextStyle(
            fontWeight: FontWeight.bold,

            color: active
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget bengkelCard(
      String nama,
      String alamat,
      String gambar) {

    return Container(
      margin:
          const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [

          ClipRRect(
            borderRadius:
                BorderRadius.circular(16),

            child: Image.network(
              gambar,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  nama,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  alamat,

                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: const [

                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),

                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),

                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),

                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),

                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),

                    SizedBox(width: 6),

                    Text("(323)")
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class DetailReservasiPage
    extends StatefulWidget {

  final String nama;
  final String alamat;
  final String gambar;

  const DetailReservasiPage({
    super.key,
    required this.nama,
    required this.alamat,
    required this.gambar,
  });

  @override
  State<DetailReservasiPage>
      createState() =>
          _DetailReservasiPageState();
}

class _DetailReservasiPageState
    extends State<DetailReservasiPage> {

  int currentStep = 0;

  int selectedDate = 29;

  String selectedTime =
      "12:00 - 14:00";

  final TextEditingController
      namaController =
      TextEditingController();

  final TextEditingController
      telpController =
      TextEditingController();

  final TextEditingController
      kendaraanController =
      TextEditingController();

  final TextEditingController
      servisController =
      TextEditingController();

  final List<int> dates = [
    26,
    27,
    28,
    29,
    30,
  ];

  final List<String> days = [
    "Sen",
    "Sel",
    "Rab",
    "Kam",
    "Jum",
  ];

  final List<String> times = [

    "10:00 - 12:00",

    "12:00 - 14:00",

    "14:00 - 16:00",

    "16:00 - 18:00",
  ];

  void mulaiLoading() {

    setState(() {
      currentStep = 1;
    });

    Timer(
      const Duration(seconds: 2),
      () {

        if (mounted) {

          setState(() {
            currentStep = 2;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading:
            const BackButton(
          color: Colors.black,
        ),
      ),

      body: SafeArea(
        child: AnimatedSwitcher(
          duration:
              const Duration(milliseconds: 400),

          child: buildBody(),
        ),
      ),
    );
  }

  Widget buildBody() {

    switch (currentStep) {

      case 0:
        return formReservasi();

      case 1:
        return loadingReservasi();

      case 2:
        return successReservasi();

      default:
        return const SizedBox();
    }
  }

  Widget formReservasi() {

    return Padding(
      padding: const EdgeInsets.all(24),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          const Text(
            "Detail Reservasi",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Container(
            padding:
                const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: Colors.red,

              borderRadius:
                  BorderRadius.circular(22),
            ),

            child: Row(
              children: [

                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(
                          14),

                  child: Image.network(
                    widget.gambar,
                    width: 90,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        widget.nama,

                        style:
                            const TextStyle(
                          color: Colors.white,
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        widget.alamat,

                        style:
                            const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Pilih Tanggal",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 80,

            child: ListView.builder(
              scrollDirection:
                  Axis.horizontal,

              itemCount: dates.length,

              itemBuilder:
                  (context, index) {

                bool active =
                    selectedDate ==
                        dates[index];

                return GestureDetector(

                  onTap: () {

                    setState(() {
                      selectedDate =
                          dates[index];
                    });
                  },

                  child: Container(
                    width: 72,

                    margin:
                        const EdgeInsets.only(
                      right: 12,
                    ),

                    decoration:
                        BoxDecoration(

                      color: active
                          ? Colors.red
                          : Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                              18),

                      border: Border.all(
                        color: Colors.red,
                      ),
                    ),

                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        Text(
                          dates[index]
                              .toString(),

                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,

                            fontSize: 24,

                            color: active
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),

                        Text(
                          days[index],

                          style: TextStyle(
                            color: active
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Pilih Waktu",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 55,

            child: ListView.builder(
              scrollDirection:
                  Axis.horizontal,

              itemCount: times.length,

              itemBuilder:
                  (context, index) {

                final time = times[index];

                bool active =
                    selectedTime == time;

                return GestureDetector(

                  onTap: () {

                    setState(() {
                      selectedTime = time;
                    });
                  },

                  child: Container(
                    margin:
                        const EdgeInsets.only(
                      right: 12,
                    ),

                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),

                    decoration:
                        BoxDecoration(

                      color: active
                          ? Colors.red
                          : Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                              14),

                      border: Border.all(
                        color: Colors.red,
                      ),
                    ),

                    child: Text(
                      time,

                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,

                        color: active
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  customField(
                    namaController,
                    "Nama Lengkap",
                    Icons.person,
                  ),

                  const SizedBox(height: 15),

                  customField(
                    telpController,
                    "Nomor Telepon",
                    Icons.phone,
                  ),

                  const SizedBox(height: 15),

                  customField(
                    kendaraanController,
                    "Data Kendaraan",
                    Icons.directions_car,
                  ),

                  const SizedBox(height: 15),

                  customField(
                    servisController,
                    "Keluhan Kendaraan",
                    Icons.build,
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 60,

            child: ElevatedButton(

              onPressed: () {

                if (namaController
                        .text.isEmpty ||
                    kendaraanController
                        .text.isEmpty) {

                  ScaffoldMessenger.of(
                          context)
                      .showSnackBar(

                    const SnackBar(
                      content: Text(
                        "Lengkapi data dulu",
                      ),
                    ),
                  );

                  return;
                }

                mulaiLoading();
              },

              style:
                  ElevatedButton.styleFrom(
                backgroundColor: Colors.red,

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          18),
                ),
              ),

              child: const Text(
                "Konfirmasi Reservasi",

                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget loadingReservasi() {

    return Center(
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Container(
            padding:
                const EdgeInsets.all(30),

            decoration: BoxDecoration(
              color: Colors.red.shade50,
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.build,
              size: 80,
              color: Colors.red,
            ),
          ),

          const SizedBox(height: 35),

          const CircularProgressIndicator(
            color: Colors.red,
          ),

          const SizedBox(height: 25),

          const Text(
            "Membuat Reservasi...",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Mohon tunggu sebentar",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget successReservasi() {

    return Padding(
      padding: const EdgeInsets.all(24),

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          const Icon(
            Icons.check_circle,
            size: 90,
            color: Colors.green,
          ),

          const SizedBox(height: 25),

          const Text(
            "Reservasi Berhasil!",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Reservasi berhasil dibuat",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 35),

          Container(
            width: double.infinity,

            padding:
                const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(22),

              boxShadow: [
                BoxShadow(
                  color: Colors.black
                      .withOpacity(0.04),

                  blurRadius: 14,
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  "Bengkel : ${widget.nama}",
                ),

                const SizedBox(height: 10),

                Text(
                  "Tanggal : $selectedDate April",
                ),

                const SizedBox(height: 10),

                Text(
                  "Jam : $selectedTime",
                ),

                const SizedBox(height: 10),

                Text(
                  "Kendaraan : ${kendaraanController.text}",
                ),
              ],
            ),
          ),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            height: 60,

            child: ElevatedButton(

              onPressed: () {

                Map<String, String> dataBooking = {
  "type": "reservasi",
  "title": widget.nama,
  "subtitle": "$selectedDate April • $selectedTime",
  "status": "lihat detail",

  "tanggal": "$selectedDate April",
  "jam": selectedTime,
  "kendaraan": kendaraanController.text,
  "keluhan": servisController.text,
};

                Navigator.pop(
                  context,
                  dataBooking,
                );
              },

              style:
                  ElevatedButton.styleFrom(
                backgroundColor: Colors.red,

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          18),
                ),
              ),

              child: const Text(
                "Selesai",

                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget customField(
    TextEditingController controller,
    String hint,
    IconData icon,
    {int maxLines = 1}
  ) {

    return TextField(
      controller: controller,
      maxLines: maxLines,

      decoration: InputDecoration(

        hintText: hint,

        prefixIcon:
            Icon(icon, color: Colors.red),

        filled: true,

        fillColor: Colors.grey.shade50,

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}