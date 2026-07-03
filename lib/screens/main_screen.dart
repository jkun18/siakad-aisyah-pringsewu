import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'jadwal/jadwal_screen.dart';
import 'krs/krs_screen.dart';
import 'nilai/nilai_screen.dart';
import 'profil/profil_screen.dart';

/// Host bottom navigation untuk 5 halaman utama SIAKAD
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardScreen(),
    JadwalScreen(),
    KrsScreen(),
    NilaiScreen(),
    ProfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Beranda'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_rounded), label: 'Jadwal'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment_rounded), label: 'KRS'),
          BottomNavigationBarItem(
              icon: Icon(Icons.grade_rounded), label: 'Nilai'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: 'Profil'),
        ],
      ),
    );
  }
}
