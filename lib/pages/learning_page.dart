import 'package:flutter/material.dart';

class LearningPage extends StatelessWidget {
  const LearningPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan DefaultTabController untuk membuat Tab Menu
    return DefaultTabController(
      length: 2, // Jumlah Tab (Induk Huruf & Anak Huruf)
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Modul Belajar",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Theme.of(context).primaryColor,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: Colors.amber,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(icon: Icon(Icons.grid_view), text: "Induk Huruf"),
              Tab(icon: Icon(Icons.text_fields), text: "Anak Huruf (Vokal)"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // TAB 1: INDUK HURUF
            ConsonantGrid(),
            // TAB 2: ANAK HURUF
            VowelList(),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 1: GRID INDUK HURUF
// ==========================================
class ConsonantGrid extends StatelessWidget {
  const ConsonantGrid({super.key});

  // Data 23 Huruf Lontara
  final List<Map<String, String>> chars = const [
    {'lontara': 'ᨀ', 'latin': 'Ka', 'desc': 'Konsonan Velar'},
    {'lontara': 'ᨁ', 'latin': 'Ga', 'desc': 'Konsonan Velar'},
    {'lontara': 'ᨂ', 'latin': 'Nga', 'desc': 'Konsonan Velar'},
    {'lontara': 'ᨃ', 'latin': 'Ngka', 'desc': 'Konsonan Velar'},
    {'lontara': 'ᨄ', 'latin': 'Pa', 'desc': 'Konsonan Labial'},
    {'lontara': 'ᨅ', 'latin': 'Ba', 'desc': 'Konsonan Labial'},
    {'lontara': 'ᨆ', 'latin': 'Ma', 'desc': 'Konsonan Labial'},
    {'lontara': 'ᨇ', 'latin': 'Mpa', 'desc': 'Konsonan Labial'},
    {'lontara': 'ᨈ', 'latin': 'Ta', 'desc': 'Konsonan Dental'},
    {'lontara': 'ᨉ', 'latin': 'Da', 'desc': 'Konsonan Dental'},
    {'lontara': 'ᨊ', 'latin': 'Na', 'desc': 'Konsonan Dental'},
    {'lontara': 'ᨋ', 'latin': 'Nra', 'desc': 'Konsonan Dental'},
    {'lontara': 'ᨌ', 'latin': 'Ca', 'desc': 'Konsonan Palatal'},
    {'lontara': 'ᨍ', 'latin': 'Ja', 'desc': 'Konsonan Palatal'},
    {'lontara': 'ᨎ', 'latin': 'Nya', 'desc': 'Konsonan Palatal'},
    {'lontara': 'ᨏ', 'latin': 'Nca', 'desc': 'Konsonan Palatal'},
    {'lontara': 'ᨐ', 'latin': 'Ya', 'desc': 'Semivokal'},
    {'lontara': 'ᨑ', 'latin': 'Ra', 'desc': 'Getar'},
    {'lontara': 'ᨒ', 'latin': 'La', 'desc': 'Lateral'},
    {'lontara': 'ᨓ', 'latin': 'Wa', 'desc': 'Semivokal'},
    {'lontara': 'ᨔ', 'latin': 'Sa', 'desc': 'Frikatif'},
    {'lontara': 'ᨕ', 'latin': 'A', 'desc': 'Vokal Dasar'},
    {'lontara': 'ᨖ', 'latin': 'Ha', 'desc': 'Frikatif Glotal'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // 4 kotak per baris
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: chars.length,
      itemBuilder: (ctx, i) {
        return _buildCharCard(context, chars[i]);
      },
    );
  }

  Widget _buildCharCard(BuildContext context, Map<String, String> data) {
    return InkWell(
      onTap: () {
        // Tampilkan Dialog Detail saat diklik
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text("Detail Huruf", textAlign: TextAlign.center),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  data['lontara']!,
                  style: const TextStyle(
                    fontSize: 80,
                    fontFamily: 'LontaraFont',
                  ), // Pastikan font aktif
                ),
                Text(
                  "Bacaan: ${data['latin']}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Tipe: ${data['desc']}",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text("Tutup"),
              ),
            ],
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
            ),
          ],
          border: Border.all(color: Colors.blue.shade50),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              data['lontara']!,
              style: const TextStyle(fontSize: 32, fontFamily: 'LontaraFont'),
            ),
            const SizedBox(height: 5),
            Text(
              data['latin']!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 2: LIST ANAK HURUF (VOKAL)
// ==========================================
class VowelList extends StatelessWidget {
  const VowelList({super.key});

  final List<Map<String, String>> vowels = const [
    {'sign': '◌', 'name': 'Tanpa Tanda', 'sound': 'a', 'example': 'ᨀ (Ka)'},
    {
      'sign': '◌ᨗ',
      'name': 'Tetti Riase (Titik Atas)',
      'sound': 'i',
      'example': 'ᨀᨗ (Ki)',
    },
    {
      'sign': '◌ᨘ',
      'name': 'Tetti Riawa (Titik Bawah)',
      'sound': 'u',
      'example': 'ᨀᨘ (Ku)',
    },
    {
      'sign': '◌ᨙ',
      'name': 'Kecce Riolo (Coret Depan)',
      'sound': 'e',
      'example': 'ᨀᨙ (Ke)',
    },
    {
      'sign': '◌ᨚ',
      'name': 'Koja Riolo (Bengkok Depan)',
      'sound': 'o',
      'example': 'ᨀᨚ (Ko)',
    },
    {
      'sign': '◌ᨛ',
      'name': 'Kecce Riase (Coret Atas)',
      'sound': 'ê (seperti "Elang")',
      'example': 'ᨀᨛ (Kê)',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: vowels.length,
      itemBuilder: (ctx, i) {
        final v = vowels[i];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[50],
              child: Text(
                v['sound']![0].toUpperCase(), // Ambil huruf pertama vokal
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
            title: Text(v['name']!),
            subtitle: Text("Bunyi: /${v['sound']}/"),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.amber[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Text(
                v['example']!,
                style: const TextStyle(fontSize: 18, fontFamily: 'LontaraFont'),
              ),
            ),
          ),
        );
      },
    );
  }
}
