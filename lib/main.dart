import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/onboarding.dart';
import 'pages/shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DurianApp());
}

class DurianApp extends StatelessWidget {
  const DurianApp({super.key});

  static const Color bg = Color(0xFFDDDACB);
  static const Color green = Color(0xFF2A4123);

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: green,
      scaffoldBackgroundColor: bg,
    );

    return MaterialApp(
      title: 'DurianCare',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            elevation: 0,
          ),
        ),
      ),
      home: const OnboardingPage(),
      routes: {
        '/shell': (_) =>
            const ShellPage(), // bottom-nav (Home/History/Knowledge/Profile)
      },
    );
  }
}
