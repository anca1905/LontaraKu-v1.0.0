import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Tentang Aplikasi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER DENGAN LOGO
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Column(
                children: [
                  // GANTI ICON INI DENGAN LOGO KAMPUS / LOGO APLIKASI
                  // Caranya: Image.asset('assets/logo.png', height: 100),
                  Icon(Icons.school, size: 80, color: Colors.white),
                  SizedBox(height: 15),
                  Text(
                    "LontaraKu",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "v1.0.0 (Beta)",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // INFO PENGEMBANG
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildInfoTile(
                    Icons.person,
                    "Pengembang",
                    "Muh Arsyad Ramsi\nNIM: 221220640",
                  ),
                  _buildInfoTile(
                    Icons.supervisor_account,
                    "Dosen Pembimbing 1",
                    "Ir. Muh. Nurtanzis Sutoyo, S.Kom.,M.Cs.,IPP",
                  ),
                  _buildInfoTile(
                    Icons.supervisor_account,
                    "Dosen Pembimbing 2",
                    "Anjar Pradipta, S.Kom.,M.Kom",
                  ),
                  _buildInfoTile(
                    Icons.business,
                    "Kampus",
                    "Universitas Sembilanbelas November Kolaka",
                  ),

                  const Divider(height: 40),

                  const Text(
                    "Aplikasi ini dibuat sebagai syarat kelulusan Skripsi/Tugas Akhir. Bertujuan untuk melestarikan budaya literasi aksara Lontara di era digital.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String subtitle) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue[50],
          child: Icon(icon, color: Colors.blue[800]),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
