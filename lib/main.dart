import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'database_helper.dart';

// IMPORT FILE PENDUKUNG
import 'pages/about_page.dart';
import 'widgets/keyboard.dart';
import 'pages/history_page.dart';
import 'pages/learning_page.dart';
import 'bugis_engine.dart'; // Pastikan file ini sudah di-update dengan kode SQLite tadi

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // INISIALISASI DATABASE CLOUD (SUPABASE)
  await Supabase.initialize(
    url: 'https://kbffzxsfbjzgobsqfqcu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtiZmZ6eHNmYmp6Z29ic3FmcWN1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY4NDkxODYsImV4cCI6MjA5MjQyNTE4Nn0.r2-xjq_T3FCp-rQsOMfy9QPjEjmuFIgMwDYoIlJq97I',
  );
  runApp(const BugisApp());
}

class BugisApp extends StatelessWidget {
  const BugisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transliterasi Bugis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        useMaterial3: true,
        // Pastikan nama font sama dengan di pubspec.yaml
        fontFamily: 'LontaraFont',
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initAndSync();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MainNavigation()),
        );
      }
    });
  }

  // Sync awal (sekali) lalu aktifkan realtime listener latar belakang
  Future<void> _initAndSync() async {
    // Tarik semua data cloud -> lokal saat pertama buka app
    await DatabaseHelper().syncCloudToLocal();
    // Aktifkan listener Supabase Realtime agar perubahan cloud otomatis tersinkron
    DatabaseHelper().startRealtimeSync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.translate_rounded, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              "TRANSLATOR\nAKSARA LONTARA",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
                fontFamily: 'Roboto',
              ),
            ),
            SizedBox(height: 50),
            CircularProgressIndicator(color: Colors.amber),
          ],
        ),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;
  final List<Widget> _pages = [
    const TranslatorPage(),
    const HistoryPage(),
    const LearningPage(),
    const AboutPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.g_translate),
            label: 'Translate',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_edu),
            label: 'Sejarah',
          ),
          NavigationDestination(icon: Icon(Icons.school), label: 'Belajar'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Tentang'),
        ],
      ),
    );
  }
}

// ==========================================
// 4. HALAMAN TRANSLATOR (SUDAH DIPERBAIKI ASYNC-NYA)
// ==========================================
class TranslatorPage extends StatefulWidget {
  const TranslatorPage({super.key});
  @override
  State<TranslatorPage> createState() => _TranslatorPageState();
}

class _TranslatorPageState extends State<TranslatorPage> {
  int _mode = 0;
  final TextEditingController _inputCtrl = TextEditingController();
  final TextEditingController _res1Ctrl = TextEditingController();
  final TextEditingController _res2Ctrl = TextEditingController();

  bool _isKeyboardVisible = false;
  String? _lastCharacterTyped;

  @override
  void initState() {
    super.initState();
    _inputCtrl.addListener(_updateLastCharacter);
  }

  @override
  void dispose() {
    _inputCtrl.removeListener(_updateLastCharacter);
    _inputCtrl.dispose();
    _res1Ctrl.dispose();
    _res2Ctrl.dispose();
    super.dispose();
  }

  void _updateLastCharacter() {
    if (_mode == 2 && _inputCtrl.text.isNotEmpty) {
      setState(() {
        _lastCharacterTyped = _inputCtrl.text.characters.last.toString();
      });
    } else {
      setState(() {
        _lastCharacterTyped = null;
      });
    }
  }

  // --- REVISI PENTING DI SINI (TAMBAH ASYNC) ---
  void _processInput(String text) async {
    // Tambahkan 'async'
    if (text.isEmpty) {
      _res1Ctrl.clear();
      _res2Ctrl.clear();
      return;
    }

    if (_mode == 0) {
      // Latin -> Lontara (Ini logic biasa, gak perlu database)
      _res1Ctrl.text = BugisEngine.transliterateToLontara(text);
      _res2Ctrl.clear();
    } else if (_mode == 1) {
      // Indo -> Bugis (BUTUH DATABASE -> ASYNC)
      // Tambahkan 'await' karena fungsi ini sekarang baca SQLite
      var res = await BugisEngine.smartTranslateIndoToBugis(text);

      setState(() {
        // Update UI setelah data didapat
        _res1Ctrl.text = res['latin'] ?? "";
        _res2Ctrl.text = res['lontara'] ?? "";
      });
    } else if (_mode == 2) {
      var res = await BugisEngine.translateLontaraToLatinAndIndo(text);

      setState(() {
        _res1Ctrl.text = res['latin']!; // Hasil bacaan Latin (Contoh: bola)
        _res2Ctrl.text = res['indo']!; // Hasil arti Indo (Contoh: rumah)
      });
    }
  }

  void _onKey(String char) {
    final text = _inputCtrl.text;
    final selection = _inputCtrl.selection;
    if (selection.baseOffset == -1) {
      _inputCtrl.text = text + char;
    } else {
      final newText = text.replaceRange(selection.start, selection.end, char);
      _inputCtrl.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(
          offset: selection.start + char.length,
        ),
      );
    }
    _processInput(_inputCtrl.text);
  }

  void _onBackspace() {
    final text = _inputCtrl.text;
    final selection = _inputCtrl.selection;
    final start = selection.start;
    final end = selection.end;
    if (text.isEmpty) return;
    if (selection.baseOffset == -1) {
      _inputCtrl.text = text.substring(0, text.length - 1);
    } else if (start == 0 && end == 0) {
      return;
    } else if (selection.isCollapsed) {
      if (start > 0) {
        final newText = text.replaceRange(start - 1, end, '');
        _inputCtrl.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: start - 1),
        );
      }
    } else {
      final newText = text.replaceRange(start, end, '');
      _inputCtrl.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: start),
      );
    }
    _processInput(_inputCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    bool showCustomKeyboard = (_mode == 2 && _isKeyboardVisible);

    return PopScope(
      canPop: !showCustomKeyboard,
      onPopInvoked: (didPop) {
        if (didPop) return;
        setState(() {
          _isKeyboardVisible = false;
        });
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Penerjemah",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Theme.of(context).primaryColor,
          actions: [
            Theme(
              data: Theme.of(context).copyWith(canvasColor: Colors.blue[900]),
              child: DropdownButton<int>(
                value: _mode,
                icon: const Icon(Icons.swap_vert, color: Colors.white),
                underline: Container(),
                items: const [
                  DropdownMenuItem(
                    value: 0,
                    child: Text(
                      "Latin Bugis ➜ Lontara",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  DropdownMenuItem(
                    value: 1,
                    child: Text(
                      "Indonesia ➜ Bugis",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  DropdownMenuItem(
                    value: 2,
                    child: Text(
                      "Lontara ➜ Latin & Indo",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
                onChanged: (val) {
                  setState(() {
                    _mode = val!;
                    _inputCtrl.clear();
                    _res1Ctrl.clear();
                    _res2Ctrl.clear();
                    _isKeyboardVisible = (_mode == 2);
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // --- INPUT BOX ---
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _mode == 2
                                  ? "Masukan Aksara Lontara"
                                  : "Masukan Teks",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                            TextField(
                              controller: _inputCtrl,
                              readOnly: _mode == 2,
                              showCursor: true,
                              onTap: () {
                                if (_mode == 2)
                                  setState(() => _isKeyboardVisible = true);
                              },
                              style: TextStyle(
                                fontSize: 22,
                                fontFamily: _mode == 2
                                    ? 'LontaraFont'
                                    : 'Roboto',
                              ),
                              maxLines: 3,
                              minLines: 1,
                              decoration: const InputDecoration(
                                hintText: "Ketik di sini...",
                                border: InputBorder.none,
                              ),
                              onChanged: _mode == 2 ? null : _processInput,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),
                    const Icon(
                      Icons.arrow_downward_rounded,
                      color: Colors.amber,
                      size: 30,
                    ),
                    const SizedBox(height: 15),

                    // --- OUTPUT BOXES ---

                    // MODE 0: Latin -> Lontara (1 Kotak)
                    if (_mode == 0)
                      _buildSingleResultCard("Lontara", _res1Ctrl, true),

                    // MODE 1: Indo -> Bugis (2 Kotak Terpisah)
                    if (_mode == 1) ...[
                      _buildSingleResultCard("Latin Bugis", _res1Ctrl, false),
                      const SizedBox(height: 10),
                      _buildSingleResultCard("Lontara", _res2Ctrl, true),
                    ],

                    // MODE 2: Lontara -> Latin & Indo (GABUNGAN DALAM 1 KOTAK)
                    if (_mode == 2)
                      _buildCombinedResultCard(_res1Ctrl, _res2Ctrl),
                  ],
                ),
              ),
            ),

            if (showCustomKeyboard)
              BugisKeyboard(
                onTextInput: _onKey,
                onBackspace: _onBackspace,
                lastCharacter: _lastCharacterTyped,
              ),
          ],
        ),
      ),
    );
  }

  // WIDGET 1: Untuk tampilan Single (Mode 0 & 1)
  Widget _buildSingleResultCard(
    String label,
    TextEditingController ctrl,
    bool isLontara,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderRow(label, ctrl),
          const Divider(height: 12, thickness: 0.5),
          _buildResultText(ctrl, isLontara),
        ],
      ),
    );
  }

  // WIDGET 2: Untuk tampilan GABUNGAN (Khusus Mode 2)
  Widget _buildCombinedResultCard(
    TextEditingController latinCtrl,
    TextEditingController indoCtrl,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.blue[50], // Warna background kotak gabungan
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bagian 1: Latin
          _buildHeaderRow("Latin / Cara Baca", latinCtrl),
          const SizedBox(height: 4),
          _buildResultText(latinCtrl, false),

          // Garis Pemisah di tengah
          const Divider(height: 24, thickness: 1, color: Colors.blueGrey),

          // Bagian 2: Indonesia
          _buildHeaderRow("Bahasa Indonesia", indoCtrl),
          const SizedBox(height: 4),
          _buildResultText(indoCtrl, false),
        ],
      ),
    );
  }

  // Helper untuk Header (Label + Tombol Copy)
  Widget _buildHeaderRow(String label, TextEditingController ctrl) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.blue[800],
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        InkWell(
          onTap: () {
            if (ctrl.text.isNotEmpty) {
              Clipboard.setData(ClipboardData(text: ctrl.text));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Disalin!"),
                  duration: Duration(milliseconds: 800),
                ),
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(Icons.copy_rounded, size: 16, color: Colors.blue[800]),
          ),
        ),
      ],
    );
  }

  // Helper untuk Text Field Hasil
  Widget _buildResultText(TextEditingController ctrl, bool isLontara) {
    return TextField(
      controller: ctrl,
      readOnly: true,
      maxLines: null,
      style: TextStyle(
        fontSize: isLontara ? 24 : 18,
        fontWeight: isLontara ? FontWeight.normal : FontWeight.w500,
        color: Colors.black87,
        fontFamily: isLontara ? 'LontaraFont' : 'Roboto',
        height: 1.3,
      ),
      decoration: const InputDecoration.collapsed(
        hintText: "-",
        hintStyle: TextStyle(color: Colors.black26),
      ),
    );
  }
}
