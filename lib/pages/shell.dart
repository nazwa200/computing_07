// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'home.dart';
import 'history.dart';
import 'knowledge.dart';
import 'profile.dart';
import 'take_photo.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({super.key});
  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int _index = 0;

  static const _bgBar = Color(0xFFEDE7D6);
  static const _icon = Color(0xFF2A4123);
  static const _iconActive = Color(0xFFA18B66);
  static const _panel = Color(0xFFEEEBDF);
  static const _green = Color(0xFF2A4123);

  final _pages = const [
    HomePage(),
    KnowledgePage(),
    HistoryPage(),
    ProfilePage(),
  ];

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(0, 8),
              blurRadius: 18,
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TakePhotoPage()),
            );
          },
          backgroundColor: _panel,
          elevation: 0,
          shape: const CircleBorder(),
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: _green,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE5E0CF), width: 6),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 36),
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: _bgBar,
        elevation: 0,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // kiri (Home, Knowledge)
              Row(
                children: [
                  _BarIcon(
                    icon: Icons.home_rounded,
                    active: _index == 0,
                    onTap: () => _go(0),
                  ),
                  const SizedBox(width: 30),
                  _BarIcon(
                    icon: Icons.bookmark_rounded,
                    active: _index == 1,
                    onTap: () => _go(1),
                  ),
                ],
              ),
              const SizedBox(width: 64), // ruang untuk notch/fab
              // kanan (History, Profile)
              Row(
                children: [
                  _BarIcon(
                    icon: Icons.history_rounded,
                    active: _index == 2,
                    onTap: () => _go(2),
                  ),
                  const SizedBox(width: 30),
                  _BarIcon(
                    icon: Icons.person_rounded,
                    active: _index == 3,
                    onTap: () => _go(3),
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

class _BarIcon extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  const _BarIcon({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  static const _icon = Color(0xFF2A4123);
  static const _iconActive = Color(0xFFA18B66);

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 28,
      child: Icon(icon, size: 28, color: active ? _iconActive : _icon),
    );
  }
}
