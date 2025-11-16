import 'dart:convert'; // <--- TAMBAHAN
import 'package:shared_preferences/shared_preferences.dart'; // <--- TAMBAHAN

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

String _formatToday() {
  // <--- TAMBAHAN (helper tanggal)
  final now = DateTime.now();
  const bulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];
  return '${now.day} ${bulan[now.month - 1]} ${now.year}';
}

class DiagnosisResultPage extends StatelessWidget {
  const DiagnosisResultPage({
    super.key,
    this.diseaseName,
    this.confidence,
    this.notes,
    this.imagePath,
  });

  // Data dari proses diagnosis
  final String? diseaseName;
  final double? confidence; // 0..1
  final String? notes;
  final String? imagePath;

  // Palet
  static const _bg = Color(0xFFDDDACB);
  static const _panel = Color(0xFFEEEBDF);
  static const _card = Color(0xFFF5F1E6);
  static const _green = Color(0xFF2A4123);
  static const _accent = Color(0xFFA18B66);
  static const _panelBorder = Color(0xFFE7E1D0);

  Map<String, dynamic> _defaults() {
    // Fallback konten kalau tidak dioper dari sebelumnya
    final name = (diseaseName ?? 'Antraknosa').trim();
    final conf = ((confidence ?? 0.86) * 100).clamp(0, 100).toStringAsFixed(0);

    final gejala = <String>[
      'Bercak coklat tidak beraturan pada daun',
      'Tepi bercak tampak kehitaman',
      'Sering dimulai dari ujung/tepi daun',
    ];
    final tindakanCepat = <String>[
      'Pangkas daun yang parah',
      'Semprot fungisida sesuai dosis',
      'Kurangi kelembapan kanopi',
    ];
    final pencegahan = <String>[
      'Jaga sirkulasi udara antar tajuk',
      'Hindari penyiraman langsung ke daun',
      'Bersihkan alat pemangkasan setelah dipakai',
    ];

    return {
      'name': name,
      'confidenceText': '$conf%',
      'notes': notes ?? 'Penyakit terdeteksi',
      'gejala': gejala,
      'actions': tindakanCepat,
      'prevention': pencegahan,
    };
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final t = GoogleFonts.poppinsTextTheme(base.textTheme);
    final d = _defaults();

    return Theme(
      data: base.copyWith(
        useMaterial3: true,
        scaffoldBackgroundColor: _bg,
        textTheme: t,
        appBarTheme: const AppBarTheme(backgroundColor: _bg, elevation: 0),
      ),
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            children: [
              // Header: back + judul center
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      splashRadius: 24,
                      onPressed: () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 22,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Text(
                    'Diagnosis',
                    style: t.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Kartu ringkasan
              _SummaryCard(
                title: d['name'],
                subtitle: d['notes'],
                confidenceText: d['confidenceText'],
                imagePath: imagePath,
              ),

              const SizedBox(height: 22),

              Text(
                'Gejala Utama',
                style: t.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _InfoChip(text: d['gejala'][0])),
                  const SizedBox(width: 12),
                  Expanded(child: _InfoChip(text: d['gejala'][1])),
                ],
              ),
              const SizedBox(height: 12),
              _InfoBlock(text: d['gejala'][2]),

              const SizedBox(height: 22),

              Text(
                'Tindakan Cepat',
                style: t.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _InfoChip(text: d['actions'][0])),
                  const SizedBox(width: 12),
                  Expanded(child: _InfoChip(text: d['actions'][1])),
                ],
              ),
              const SizedBox(height: 12),
              _InfoBlock(text: d['actions'][2]),

              const SizedBox(height: 22),

              Text(
                'Tips Pencegahan',
                style: t.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              _InfoBlock(
                text:
                    '• ${d['prevention'][0]}\n'
                    '• ${d['prevention'][1]}\n'
                    '• ${d['prevention'][2]}',
                multiLine: true,
              ),

              const SizedBox(height: 24),

              // Tombol aksi bawah
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () async {
                        // <--- TAMBAHAN (simpan riwayat)
                        final nowText = _formatToday();
                        final titleText =
                            (diseaseName ?? 'Daun Terinfeksi').trim().isEmpty
                            ? 'Daun Terinfeksi'
                            : (diseaseName ?? 'Daun Terinfeksi');

                        // NOTE: kalau imagePath-mu adalah path file kamera (bukan asset),
                        // tampilan HistoryTile yang pakai Image.asset perlu diubah jadi Image.file.
                        final img =
                            imagePath ?? 'assets/images/leaf_infected1.png';

                        final entry = <String, dynamic>{
                          'title': titleText,
                          'dateText': nowText,
                          'imagePath': img,
                        };

                        final prefs = await SharedPreferences.getInstance();
                        final list = prefs.getStringList('history') ?? [];
                        list.insert(0, jsonEncode(entry)); // terbaru di atas
                        await prefs.setStringList('history', list);

                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Tersimpan ke Riwayat')),
                        );
                      },
                      child: const Text('Simpan ke Riwayat'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: _panelBorder),
                        foregroundColor: _green,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        // TODO: buka detail panduan di Knowledge
                      },
                      child: const Text('Panduan Lengkap'),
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

// ================== W I D G E T  B A N T U A N ==================

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.subtitle,
    required this.confidenceText,
    this.imagePath,
  });

  final String title;
  final String subtitle;
  final String confidenceText;
  final String? imagePath;

  static const _card = Color(0xFFF5F1E6);
  static const _green = Color(0xFF2A4123);
  static const _accent = Color(0xFFA18B66);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // thumbnail foto (opsional)
          if (imagePath != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                // NOTE: kalau path kamera, ganti ke Image.file
                imagePath!,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
          ],
          // teks
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: t.titleMedium?.copyWith(
                    color: _green,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: t.bodySmall?.copyWith(
                    color: Colors.black.withOpacity(0.65),
                  ),
                ),
              ],
            ),
          ),
          // badge confidence
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _accent.withOpacity(0.4)),
            ),
            child: Text(
              confidenceText,
              style: t.labelLarge?.copyWith(
                color: _green,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.text, this.icon});
  final String text;
  final IconData? icon;

  static const _card = Color(0xFFF5F1E6);
  static const _green = Color(0xFF2A4123);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: _green),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              text,
              style: t.bodyMedium?.copyWith(
                color: Colors.black87,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({required this.text, this.multiLine = false});
  final String text;
  final bool multiLine;

  static const _card = Color(0xFFF5F1E6);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Text(
        text,
        style: t.bodyMedium?.copyWith(color: Colors.black87, height: 1.55),
        maxLines: multiLine ? null : 3,
        overflow: multiLine ? TextOverflow.visible : TextOverflow.ellipsis,
      ),
    );
  }
}
