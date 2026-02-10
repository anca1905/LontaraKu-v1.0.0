import 'package:flutter/material.dart';

// --- Data Aksara Bugis dengan Latin ---
// Kita ubah List<String> menjadi List<Map> untuk menyimpan pasangan Huruf & Bacanya
const List<Map<String, String>> aksaraData = [
  {'char': 'ᨀ', 'latin': 'ka'},
  {'char': 'ᨁ', 'latin': 'ga'},
  {'char': 'ᨂ', 'latin': 'nga'},
  {'char': 'ᨃ', 'latin': 'ngka'},
  {'char': 'ᨄ', 'latin': 'pa'},
  {'char': 'ᨅ', 'latin': 'ba'},
  {'char': 'ᨆ', 'latin': 'ma'},
  {'char': 'ᨇ', 'latin': 'mpa'},
  {'char': 'ᨈ', 'latin': 'ta'},
  {'char': 'ᨉ', 'latin': 'da'},
  {'char': 'ᨊ', 'latin': 'na'},
  {'char': 'ᨋ', 'latin': 'nra'},
  {'char': 'ᨌ', 'latin': 'ca'},
  {'char': 'ᨍ', 'latin': 'ja'},
  {'char': 'ᨎ', 'latin': 'nya'},
  {'char': 'ᨏ', 'latin': 'nca'},
  {'char': 'ᨐ', 'latin': 'ya'},
  {'char': 'ᨑ', 'latin': 'ra'},
  {'char': 'ᨒ', 'latin': 'la'},
  {'char': 'ᨓ', 'latin': 'wa'},
  {'char': 'ᨕ', 'latin': 'a'},
  {'char': 'ᨔ', 'latin': 'sa'},
  {'char': 'ᨖ', 'latin': 'ha'},
  {'char': '᨞', 'latin': '.'},
];

const Map<String, List<String>> aksaraSuggestions = {
  'ᨕ': ['ᨕᨗ', 'ᨕᨘ', 'ᨕᨙ', 'ᨕᨚ', 'ᨕᨛ'],
  'ᨀ': ['ᨀᨗ', 'ᨀᨘ', 'ᨀᨙ', 'ᨀᨚ', 'ᨀᨛ'],
  'ᨁ': ['ᨁᨗ', 'ᨁᨘ', 'ᨁᨙ', 'ᨁᨚ', 'ᨁᨛ'],
  'ᨂ': ['ᨂᨗ', 'ᨂᨘ', 'ᨂᨙ', 'ᨂᨚ', 'ᨂᨛ'],
  'ᨃ': ['ᨃᨗ', 'ᨃᨘ', 'ᨃᨙ', 'ᨃᨚ', 'ᨃᨛ'],
  'ᨄ': ['ᨄᨗ', 'ᨄᨘ', 'ᨄᨙ', 'ᨄᨚ', 'ᨄᨛ'],
  'ᨅ': ['ᨅᨗ', 'ᨅᨘ', 'ᨅᨙ', 'ᨅᨚ', 'ᨅᨛ'],
  'ᨆ': ['ᨆᨗ', 'ᨆᨘ', 'ᨆᨙ', 'ᨆᨚ', 'ᨆᨛ'],
  'ᨇ': ['ᨇᨗ', 'ᨇᨘ', 'ᨇᨙ', 'ᨇᨚ', 'ᨇᨛ'],
  'ᨈ': ['ᨈᨗ', 'ᨈᨘ', 'ᨈᨙ', 'ᨈᨚ', 'ᨈᨛ'],
  'ᨉ': ['ᨉᨗ', 'ᨉᨘ', 'ᨉᨙ', 'ᨉᨚ', 'ᨉᨛ'],
  'ᨊ': ['ᨊᨗ', 'ᨊᨘ', 'ᨊᨙ', 'ᨊᨚ', 'ᨊᨛ'],
  'ᨋ': ['ᨋᨗ', 'ᨋᨘ', 'ᨋᨙ', 'ᨋᨚ', 'ᨋᨛ'],
  'ᨌ': ['ᨌᨗ', 'ᨌᨘ', 'ᨌᨙ', 'ᨌᨚ', 'ᨌᨛ'],
  'ᨍ': ['ᨍᨗ', 'ᨍᨘ', 'ᨍᨙ', 'ᨍᨚ', 'ᨍᨛ'],
  'ᨎ': ['ᨎᨗ', 'ᨎᨘ', 'ᨎᨙ', 'ᨎᨚ', 'ᨎᨛ'],
  'ᨏ': ['ᨏᨗ', 'ᨏᨘ', 'ᨏᨙ', 'ᨏᨚ', 'ᨏᨛ'],
  'ᨐ': ['ᨐᨗ', 'ᨐᨘ', 'ᨐᨙ', 'ᨐᨚ', 'ᨐᨛ'],
  'ᨑ': ['ᨑᨗ', 'ᨑᨘ', 'ᨑᨙ', 'ᨑᨚ', 'ᨑᨛ'],
  'ᨒ': ['ᨒᨗ', 'ᨒᨘ', 'ᨒᨙ', 'ᨒᨚ', 'ᨒᨛ'],
  'ᨓ': ['ᨓᨗ', 'ᨓᨘ', 'ᨓᨙ', 'ᨓᨚ', 'ᨓᨛ'],
  'ᨔ': ['ᨔᨗ', 'ᨔᨘ', 'ᨔᨙ', 'ᨔᨚ', 'ᨔᨛ'],
  'ᨖ': ['ᨖᨗ', 'ᨖᨘ', 'ᨖᨙ', 'ᨖᨚ', 'ᨖᨛ'],
};

// --- Widget Keyboard Aksara Bugis ---
class BugisKeyboard extends StatelessWidget {
  final ValueChanged<String> onTextInput;
  final VoidCallback onBackspace;
  final String? lastCharacter;

  const BugisKeyboard({
    super.key,
    required this.onTextInput,
    required this.onBackspace,
    this.lastCharacter,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Ambil list sugesti Lontara
    final List<String> suggestions = lastCharacter != null
        ? (aksaraSuggestions[lastCharacter!] ?? [])
        : [];

    // 2. Cari Huruf Dasar Latinnya (misal: user ketik ᨀ, kita cari 'ka')
    String baseLatin = '';
    if (lastCharacter != null) {
      // Mencari 'latin' dari aksaraData yang cocok dengan lastCharacter
      final found = aksaraData.firstWhere(
        (element) => element['char'] == lastCharacter,
        orElse: () => {'char': '', 'latin': ''},
      );
      baseLatin = found['latin'] ?? '';

      // Hapus huruf 'a' di belakang (contoh: 'ka' jadi 'k', 'nga' jadi 'ng')
      // Agar nanti bisa diganti jadi 'ki', 'ku', dst.
      if (baseLatin.endsWith('a')) {
        baseLatin = baseLatin.substring(0, baseLatin.length - 1);
      }
    }

    // Daftar akhiran vokal (sesuai urutan map suggestion kamu)
    const List<String> vokalSuffix = ['i', 'u', 'e', 'o', 'ê'];
    const String fontName = 'LontaraFont';

    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.only(top: 8, left: 8, right: 8, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // --- Area Saran (Suggestion Bar) ---
          if (suggestions.isNotEmpty)
            SizedBox(
              height: 60, // Tinggi ditambah sedikit biar muat teks latin
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: suggestions.length,
                itemBuilder: (context, index) {
                  final suggestionChar = suggestions[index];

                  // LOGIKA OTOMATIS: Gabungkan base + vokal
                  // Contoh: base 'k' + vokal 'i' = 'ki'
                  String suggestionLatin = baseLatin;
                  if (index < vokalSuffix.length) {
                    suggestionLatin += vokalSuffix[index];
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ElevatedButton(
                      onPressed: () {
                        onBackspace(); // Hapus huruf induk (misal Ka)
                        onTextInput(
                          suggestionChar,
                        ); // Ganti dengan huruf bervokal (misal Ki)
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 1,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                      ),
                      // Tampilan Kolom: Atas Lontara, Bawah Latin
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            suggestionChar,
                            style: const TextStyle(
                              fontSize: 20,
                              fontFamily: fontName,
                              height: 1.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            suggestionLatin, // Teks Latin Otomatis
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

          if (suggestions.isNotEmpty) const SizedBox(height: 8),

          // --- Area Tombol Utama (Grid) - TIDAK BERUBAH ---
          SizedBox(
            height: 240,
            child: GridView.builder(
              itemCount: aksaraData.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final charData = aksaraData[index];
                return Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  elevation: 1,
                  child: InkWell(
                    onTap: () => onTextInput(charData['char']!),
                    borderRadius: BorderRadius.circular(8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          charData['char']!,
                          style: const TextStyle(
                            fontSize: 22,
                            fontFamily: fontName,
                            fontWeight: FontWeight.bold,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          charData['latin']!,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // --- Baris Tombol Kontrol (Space, Enter, Backspace) ---
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onBackspace,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[100],
                    foregroundColor: Colors.red,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.backspace, size: 20),
                  label: const Text("Hapus"),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => onTextInput(' '),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 1,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'Spasi',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => onTextInput('\n'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[100],
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'Enter',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
