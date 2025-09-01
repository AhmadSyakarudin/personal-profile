import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("images/home.jpg"),
            ),
            const SizedBox(height: 10),
            const Text(
              "Ahmad Syakarudin",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // About Section
            buildSection(
              title: "About",
              content:
                  "Saya adalah pelajar SMK Wikrama Bogor jurusan PPLG (Pengembangan Perangkat Lunak dan Gim). "
                  "Saya memiliki ketertarikan di bidang front-end development dan UI/UX design.",
              color: Colors.amber[200],
            ),
            const SizedBox(height: 16),

            // History Section
            buildSection(
              title: "History",
              content:
                  "• Mengikuti berbagai bootcamp untuk menambah pengalaman.\n"
                  "• Fokus pada penguasaan Flutter, Laravel, dan desain antarmuka (UI/UX).",
              color: Colors.white,
            ),
            const SizedBox(height: 16),

            // Skill Section (header kuning, isi putih)
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header kuning
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber[200],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Skill",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  // Isi putih
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("• HTML", style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Text("• CSS", style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Text("• JavaScript", style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Text("• Flutter", style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Text("• Laravel", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi untuk About & History
  Widget buildSection({
    required String title,
    required String content,
    required Color? color,
  }) {
    return Card(
      color: color,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(content, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
