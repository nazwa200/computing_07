// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Palet warna
  static const _bg = Color(0xFFDDDACB);
  static const _panel = Color(0xFFEEEBDF);
  static const _green = Color(0xFF2A4123);

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final textTheme = GoogleFonts.poppinsTextTheme(base.textTheme);

    return Theme(
      data: base.copyWith(
        useMaterial3: true,
        scaffoldBackgroundColor: _bg,
        textTheme: textTheme,
        appBarTheme: const AppBarTheme(backgroundColor: _bg, elevation: 0),
      ),
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            children: [
              // Header "Beranda" + lonceng
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Beranda',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.black87,
                      size: 28,
                    ),
                    splashRadius: 24,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // === HERO CARD ===
              Container(
                decoration: BoxDecoration(
                  color: _panel,
                  borderRadius: BorderRadius.circular(28), // sudut besar
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x24000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: AspectRatio(
                  aspectRatio: 1.05, // proporsi kartu biar mirip
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Gambar tanaman (bagian atas)
                      Positioned.fill(
                        top: 18,
                        bottom: 140, // ruang untuk overlay teks
                        child: Padding(
                          padding: const EdgeInsets.only(left: 24, right: 52),
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: Image.asset('assets/images/plant.png'),
                          ),
                        ),
                      ),

                      // Overlay gradasi dan teks
                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: const [0.0, 0.55, 1.0],
                                colors: [
                                  _panel.withOpacity(0.0),
                                  _panel.withOpacity(0.35),
                                  _panel.withOpacity(0.85),
                                ],
                              ),
                            ),
                            padding: const EdgeInsets.fromLTRB(24, 42, 24, 18),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Selamat datang,\nBudi!',
                                  textAlign: TextAlign.left,
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: _green,
                                    height: 1.15,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Aplikasi ini membantu anda mendeteksi\n'
                                  'penyakit daun durian dengan mudah',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withOpacity(0.92),
                                    height: 1.55,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Section: Tips pemindaian
              Text(
                'Tips pemindaian',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: _panel.withOpacity(0.3),

                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Untuk hasil terbaik , ambil foto\n'
                        'daun dengan jelas dan\n'
                        'pencahayaan cukup',
                        style: textTheme.bodyMedium?.copyWith(
                          color: _green,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F1E6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/leaf_tip.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Section: Pintasan
              Text(
                'Pintasan',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(
                          0xEEEBDF,
                        ).withOpacity(0.3), // warna isi (fill)
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ), // warna border
                          width: 1.2,
                        ),
                      ),
                      child: OutlinedButton(
                        onPressed: () {
                          // TODO: navigate ke hasil terakhir
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors
                              .transparent, // biar dekorasi container keliatan
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          foregroundColor: _green,
                          textStyle: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide
                              .none, // hilangkan border bawaan OutlinedButton
                        ),
                        child: const Text('Lihat hasil terakhir'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(
                          0xEEEBDF,
                        ).withOpacity(0.3), // warna isi (fill)
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          width: 1.2,
                        ),
                      ),
                      child: OutlinedButton(
                        onPressed: () {
                          // TODO: navigate ke panduan penyakit
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          foregroundColor: _green,
                          textStyle: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide.none,
                        ),
                        child: const Text('Panduan penyakit'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
