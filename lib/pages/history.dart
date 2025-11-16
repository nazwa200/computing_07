import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'shell.dart'; // <--- tambah ini (pastikan path benar: sama folder 'pages')

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  // Palet sesuai app
  static const _bg = Color(0xFFDDDACB);
  static const _tile = Color(0xFFF5F1E6);
  static const _green = Color(0xFF2A4123);

  bool _loading = true;
  List<_HistoryItem> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('history') ?? [];
    final items = raw
        .map((s) => _HistoryItem.fromMap(jsonDecode(s) as Map<String, dynamic>))
        .toList();
    if (!mounted) return;
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  // --- handler back: pop kalau bisa, else replace ke ShellPage (home)
  void _goHome() {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      nav.pushReplacement(
        MaterialPageRoute(
          builder: (_) => const ShellPage(),
        ), // index default = Home
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    return Theme(
      data: Theme.of(context).copyWith(
        useMaterial3: true,
        scaffoldBackgroundColor: _bg,
        textTheme: t,
        appBarTheme: const AppBarTheme(backgroundColor: _bg, elevation: 0),
      ),
      child: Scaffold(
        body: SafeArea(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : (_items.isEmpty
                    // ===================== STATE KOSONG =====================
                    ? Column(
                        children: [
                          _Header(
                            title: 'Riwayat',
                            onBack: _goHome,
                          ), // <--- pakai _goHome
                          Expanded(
                            child: Center(
                              child: Text(
                                'Belum ada aktivitas yang tercatat',
                                style: t.bodyMedium?.copyWith(
                                  color: Colors.black.withOpacity(0.45),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      )
                    // ===================== STATE ADA DATA ==================
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                        itemCount: _items.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return _Header(
                              title: 'Riwayat',
                              onBack: _goHome,
                            ); // <--- pakai _goHome
                          }
                          final item = _items[index - 1];
                          return Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: _HistoryTile(item: item),
                          );
                        },
                      )),
        ),
      ),
    );
  }
}

// ============================ W I D G E T S =============================

class _Header extends StatelessWidget {
  const _Header({required this.title, this.onBack});
  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              splashRadius: 24,
              onPressed: onBack, // <--- panggil callback
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 22,
                color: Colors.black87,
              ),
            ),
          ),
          Text(
            title,
            style: t.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryItem {
  final String title;
  final String dateText;
  final String imagePath;

  const _HistoryItem(this.title, this.dateText, this.imagePath);

  Map<String, dynamic> toMap() => {
    'title': title,
    'dateText': dateText,
    'imagePath': imagePath,
  };

  factory _HistoryItem.fromMap(Map<String, dynamic> m) => _HistoryItem(
    (m['title'] ?? '') as String,
    (m['dateText'] ?? '') as String,
    (m['imagePath'] ?? 'assets/images/leaf_healthy.png') as String,
  );
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.item, this.onTap});
  final _HistoryItem item;
  final VoidCallback? onTap;

  static const _tile = Color(0xFFF5F1E6);
  static const _green = Color(0xFF2A4123);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Material(
      color: _tile,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  // jika pakai file kamera: ganti ke Image.file(File(item.imagePath))
                  item.imagePath,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: t.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _green,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.dateText,
                      style: t.bodySmall?.copyWith(
                        color: Colors.black.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
