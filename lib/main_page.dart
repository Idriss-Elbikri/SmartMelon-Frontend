import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/generate_page.dart';
import 'package:frontend/history_page.dart';
import 'package:frontend/settings_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  // Liste des pages à afficher
  final List<Widget> _pages = [
    const GeneratePage(), // Index 0
    const HistoryPage(), // Index 1
  ];

  // Titres de l'AppBar selon la page
  final List<String> _titles = [
    'Photo Editor',
    'Melon History',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC), // Fond légèrement gris

      // --- 1. APP BAR (EN HAUT) ---
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F9FC),
        elevation: 0,
        centerTitle: true,
        title: Text(
          _titles[_selectedIndex], // Change le titre dynamiquement
          style: GoogleFonts.interTight(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        // Le bouton Menu hamburger à droite
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              // TODO: Ouvrir les settings
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
        // Enlever la flèche retour automatique si elle apparait
        automaticallyImplyLeading: false,
      ),

      // --- 2. LE CORPS (AU MILIEU) ---
      body: _pages[_selectedIndex], // Affiche la page active

      // --- 3. FOOTER (EN BAS) ---
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF6A11CB), // Violet actif
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false, // Cacher les textes comme sur le design
          showUnselectedLabels: false,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 28),
              activeIcon: Icon(Icons.home, size: 28),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history, size: 28),
              activeIcon: Icon(Icons.history, size: 28), // Ou une icône pleine
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
