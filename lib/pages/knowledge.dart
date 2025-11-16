import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KnowledgePage extends StatefulWidget {
  const KnowledgePage({super.key});

  @override
  State<KnowledgePage> createState() => _KnowledgePageState();
}

class _KnowledgePageState extends State<KnowledgePage> {
  // Palet
  static const _bg = Color(0xFFDDDACB);
  static const _panel = Color(0xFFEEEBDF);
  static const _green = Color(0xFF2A4123);
  static const _accent = Color(0xFFA18B66);
  static const _panelBorder = Color(0xFFE7E1D0);

  final _searchCtrl = TextEditingController();

  final List<_Disease> _all = const [
    _Disease(
      title: 'Penyakit Busuk Akar',
      subtitle: 'Daun menguning',
      imagePath: 'assets/images/disease_busuk_akar.png',
    ),
    _Disease(
      title: 'Penyakit Antraknosa',
      subtitle: 'Daun bercak coklat',
      imagePath: 'assets/images/disease_antraknosa.png',
    ),
    _Disease(
      title: 'Penyakit Phytophthora',
      subtitle: 'Daun layu',
      imagePath: 'assets/images/disease_phytophthora.png',
    ),
  ];

  List<_Disease> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = List.from(_all);
    _searchCtrl.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchCtrl.removeListener(_onSearch);
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearch() {
    final q = _searchCtrl.text.toLowerCase().trim();
    setState(() {
      if (q.isEmpty) {
        _filtered = List.from(_all);
      } else {
        _filtered = _all
            .where(
              (d) =>
                  d.title.toLowerCase().contains(q) ||
                  d.subtitle.toLowerCase().contains(q),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final t = GoogleFonts.poppinsTextTheme(base.textTheme);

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
              // Header: back + title center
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
                    'Penyakit Daun',
                    style: t.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Search field bulat
              TextField(
                controller: _searchCtrl,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Cari penyakit atau gejala',
                  hintStyle: t.bodyMedium?.copyWith(color: Colors.black54),
                  filled: true,
                  fillColor: _panel,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _panelBorder.withOpacity(0.8),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _panelBorder.withOpacity(0.8),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: _green, width: 1.2),
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // List cards
              ..._filtered.map(
                (d) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _DiseaseCard(disease: d, onTap: () {}),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Disease {
  final String title;
  final String subtitle;
  final String imagePath;
  const _Disease({
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });
}

class _DiseaseCard extends StatelessWidget {
  const _DiseaseCard({required this.disease, this.onTap});

  final _Disease disease;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Material(
        elevation: 6,
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        shadowColor: const Color(0x33000000),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 140,
            width: double.infinity,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(disease.imagePath, fit: BoxFit.cover),
                ),
                // gradient
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.0),
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.35),
                        ],
                      ),
                    ),
                  ),
                ),
                // teks putih
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        disease.title,
                        style: t.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        disease.subtitle,
                        style: t.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.95),
                        ),
                      ),
                    ],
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
