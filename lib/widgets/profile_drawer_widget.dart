import 'package:flutter/material.dart';

class ProfileDrawerWidget extends StatelessWidget {
  const ProfileDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header profil
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF00BF63),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(20),
                ),
              ),
              width: double.infinity,
              child: const Text(
                '👤 Profil ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // Isi konten profil
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 12),
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('assets/icons/profil.jpg'),
                    ),
                    SizedBox(height: 20),
                    Text("Nama:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Yudha Handy Prayoga"),
                    SizedBox(height: 12),
                    Text("Email:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("yudhandy@gmail.com"),
                    SizedBox(height: 12),
                    Text("Aplikasi:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("GasLeak Monitor v1.1"),
                    SizedBox(height: 12),
                    Text("Deskripsi:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      "Aplikasi ini dirancang untuk memantau kebocoran gas secara realtime "
                          "melalui sensor CH4 dan Flame.",
                    ),
                    SizedBox(height: 20),
                    Divider(),
                    Text("Kontak:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("IG: @yudhandy"),
                    Text("WA: 085771260956"),
                    SizedBox(height: 20),
                    Text("Scan untuk IG saya:", style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Center(
                      child: SizedBox(
                        height: 200,
                        child: Image.asset('assets/icons/ig_barcode1.jpg'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Tombol keluar drawer
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop(); // tutup drawer
                },
                // icon: const Icon(Icons.close),
                label: const Text("Tutup"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00BF63),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
