import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Background abu muda
      appBar: AppBar(
        title: const Text(
          "Sejarah & Filosofi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. HEADER IMAGE / BANNER
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue[800],
              borderRadius: BorderRadius.circular(15),
              gradient: LinearGradient(
                colors: [Theme.of(context).primaryColor, Colors.blue.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history_edu, size: 60, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  "Warisan Leluhur",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Aksara Lontara Bugis-Makassar",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 2. KARTU SEJARAH SINGKAT
          _buildSectionTitle("Asal Usul Nama"),
          _buildInfoCard(
            context,
            icon: Icons.grass,
            title: "Daun Lontar",
            content:
                "Istilah 'Lontara' berasal dari kata 'Lontar', yaitu jenis tumbuhan palem yang daunnya digunakan sebagai media tulis pada masa lampau sebelum ditemukannya kertas. \n\nPara leluhur Bugis menggoreskan aksara ini di atas daun lontar menggunakan alat tajam, sehingga bentuk hurufnya cenderung runcing dan tegak lurus.",
          ),

          const SizedBox(height: 20),

          // 3. KARTU FILOSOFI (SULAPA EPPA)
          _buildSectionTitle("Filosofi Sulapa Eppa"),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.orange.shade100),
            ),
            child: Column(
              children: [
                const Row(
                  children: [
                    Icon(Icons.crop_square, color: Colors.orange, size: 30),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Konsep Segi Empat",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 30),
                const Text(
                  "Aksara Lontara juga dikenal sebagai 'Sulapa Eppa' (Segi Empat). Ini melambangkan pandangan hidup masyarakat Bugis tentang kejadian manusia yang terdiri dari empat unsur alam:",
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 15),
                // Grid Unsur
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children: [
                    _buildElementBadge("🔥 Api (Amara)"),
                    _buildElementBadge("💧 Air (Uwae)"),
                    _buildElementBadge("💨 Angin (Anging)"),
                    _buildElementBadge("🌍 Tanah (Tana)"),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 4. KARTU I LA GALIGO
          _buildSectionTitle("Karya Sastra Dunia"),
          _buildInfoCard(
            context,
            icon: Icons.menu_book_rounded,
            title: "Epos I La Galigo",
            content:
                "Aksara Lontara digunakan untuk menulis sureq 'I La Galigo', yang diakui sebagai salah satu karya sastra terpanjang di dunia, melebihi epos Mahabharata dan Ramayana. \n\nIni membuktikan tingginya peradaban literasi masyarakat Bugis-Makassar di masa lampau.",
          ),

          const SizedBox(height: 30),

          Center(
            child: Text(
              "Versi Aplikasi v1.0.0",
              style: TextStyle(color: Colors.grey[400], fontSize: 12),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // WIDGET KECIL UNTUK JUDUL SECTION
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 10),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  // WIDGET KARTU INFORMASI STANDAR
  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).primaryColor),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET BADGE UNSUR ALAM
  Widget _buildElementBadge(String text) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.orange.shade800,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
