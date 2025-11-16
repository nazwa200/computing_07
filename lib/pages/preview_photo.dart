import 'dart:io';
import 'package:computingproject07/models/diagnosis_result.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PreviewPhotoPage extends StatelessWidget {
  const PreviewPhotoPage({super.key, required this.imagePath});
  final String imagePath;

  static const _bg = Color(0xFFDDDACB);
  static const _green = Color(0xFF2A4123);

  @override
  Widget build(BuildContext context) {
    final t = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);
    return Theme(
      data: Theme.of(context).copyWith(
        useMaterial3: true,
        scaffoldBackgroundColor: _bg,
        textTheme: t,
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pratinjau'),
          centerTitle: true,
          backgroundColor: _bg,
        ),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    File(imagePath),
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Ambil Ulang'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        // Di sini biasanya panggil service diagnosis → lalu ke result
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DiagnosisResultPage(
                              diseaseName: 'Antraknosa',
                              confidence: 0.86,
                              notes: 'Penyakit terdeteksi',
                            ),
                          ),
                        );
                      },
                      child: const Text('Diagnosa'),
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
}
