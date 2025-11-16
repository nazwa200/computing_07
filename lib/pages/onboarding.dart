// ignore_for_file: deprecated_member_use, unused_field

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _index = 0;

  // WARNA
  static const _bg = Color(0xFFDDDACB);
  static const _green = Color(0xFF2A4123);
  static const _dotActive = Color(0xFFA18B66);
  static const _dotInactive = Color(0xFFEEEBDF);
  static const _panel = Color(0xFFEEEBDF);

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    return Theme(
      data: Theme.of(context).copyWith(
        textTheme: textTheme,
        scaffoldBackgroundColor: _bg,
        useMaterial3: true,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (i) => setState(() => _index = i),
                    children: const [
                      _OnbCard(
                        imagePath: 'assets/images/p1.png',
                        title: 'Ambil Foto untuk Diagnosis Akurat',
                        desc:
                            'Unggah atau ambil foto untuk dapatkan identifikasi gejala serta langkah penanganan ringkas.',
                      ),
                      _OnbCard(
                        imagePath: 'assets/images/p2.png',
                        title: 'Pahami Gejala denganMudah',
                        desc:
                            'Akses ringkasan penyakit durian: ciri, penyebab, dan saran penanganan dalam bahasa sederhana. Tingkatkan pengetahuan dan perawatan kebun Anda dengan cepat.',
                      ),
                      _OnbCard(
                        imagePath: 'assets/images/p3.png',
                        title: 'Privasi Aman dan Terkendali',
                        desc:
                            'Foto hanya digunakan untuk analisis dan disimpan secara lokal. Kami tidak membagikan data tanpa persetujuan Anda. Izin kamera dapat diubah kapan saja melalui Pengaturan.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // indikator (line geser)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    final active = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      height: 8,
                      width: 28,
                      decoration: BoxDecoration(
                        color: active ? _dotActive : _dotInactive,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                // tombol
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      if (_index < 2) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                        );
                      } else {
                        // ganti ke halaman utama kamu
                        Navigator.pushReplacementNamed(context, '/shell');
                      }
                    },
                    child: Text(
                      _index < 2 ? 'Lanjut' : 'Mulai',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnbCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String desc;
  const _OnbCard({
    required this.imagePath,
    required this.title,
    required this.desc,
  });

  static const _panel = Color(0xFFEEEBDF);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _panel,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Column(
        children: [
          // Ilustrasi dalam panel terang
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.0), // transparan (sesuai mock)
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(8),
            child: AspectRatio(
              aspectRatio: 1.2, // proporsi mirip mock
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}
