import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Palet
  static const _bg = Color(0xFFDDDACB);
  static const _panel = Color(0xFFEEEBDF);
  static const _panelBorder = Color(0xFFE7E1D0);
  static const _green = Color(0xFF2A4123);
  static const _accent = Color(0xFFA18B66);

  bool shareAnon = false;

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
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      splashRadius: 24,
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 22,
                      ),
                      color: Colors.black87,
                      onPressed: () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ),
                  Text(
                    'Profile',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Kartu profil (nama + email)
              Container(
                decoration: BoxDecoration(
                  color: _accent,
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE5D7C5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.account_circle_rounded,
                        color: Colors.white,
                        size: 42,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Budi Santoso',
                            style: textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'budisantoso@gmail.com',
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withOpacity(0.9),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Section title: Pengaturan
              Text(
                'Pengaturan',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // Panel pengaturan
              Container(
                decoration: BoxDecoration(
                  color: _panel,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _panelBorder, width: 1),
                ),
                child: Column(
                  children: [
                    // Row: Berbagi Foto + Switch
                    _SettingTile(
                      title: 'Berbagi Foto',
                      subtitle: 'Izinkan berbagi foto anonim untuk riset',
                      trailing: Switch.adaptive(
                        value: shareAnon,
                        activeColor: _green,
                        onChanged: (v) => setState(() => shareAnon = v),
                      ),
                    ),
                    const Divider(height: 1, color: _panelBorder),
                    // Row: Bahasa
                    _SettingTile(
                      title: 'Bahasa',
                      subtitle: 'Pilih bahasa yang anda inginkan',
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Section title: Lainnya
              Text(
                'Lainnya',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // Panel lainnya
              Container(
                decoration: BoxDecoration(
                  color: _panel,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _panelBorder, width: 1),
                ),
                child: Column(
                  children: [
                    _LinkTile(title: 'Tentang', onTap: () {}),
                    const Divider(height: 1, color: _panelBorder),
                    _LinkTile(title: 'Kebijakan Data', onTap: () {}),
                    const Divider(height: 1, color: _panelBorder),
                    _ValueTile(title: 'Versi App', value: '1.0.0'),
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

// ====== helper tiles ======

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  static const _green = Color(0xFF2A4123);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // teks
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: t.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: t.bodySmall?.copyWith(
                        color: Colors.black.withOpacity(0.7),
                        height: 1.45,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class _LinkTile extends StatelessWidget {
  const _LinkTile({required this.title, this.onTap});

  final String title;
  final VoidCallback? onTap;

  static const _accent = Color(0xFFA18B66);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: t.titleSmall?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_rounded, color: _accent, size: 22),
          ],
        ),
      ),
    );
  }
}

class _ValueTile extends StatelessWidget {
  const _ValueTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: t.titleSmall?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: t.titleSmall?.copyWith(
              color: Colors.black.withOpacity(0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
