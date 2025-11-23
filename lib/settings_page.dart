// DANS: lib/settings_page.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/authentication_page.dart'; // Pour la déconnexion

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC), // Fond gris très clair
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context), // Retour en arrière
        ),
        title: Text(
          'Profile',
          style: GoogleFonts.interTight(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // --- 1. PROFIL HEADER ---
            Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color(0xFF40E0D0),
                        width: 2), // Bordure turquoise
                    image: const DecorationImage(
                      // Image placeholder (vous pourrez mettre la vraie image plus tard)
                      image: AssetImage('assets/images/watermelon.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Idriss Elbikri', // Nom statique pour l'instant
                      style: GoogleFonts.interTight(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'idriss@example.com',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 32),

            // --- 2. SECTION ACCOUNT ---
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Account',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Liste des options
            SettingsTile(
              icon: Icons.notifications_none,
              title: 'Notification Settings',
              onTap: () {},
            ),
            const SizedBox(height: 12),
            SettingsTile(
              icon: Icons.help_outline,
              title: 'Change Password',
              onTap: () {},
            ),
            const SizedBox(height: 12),
            SettingsTile(
              icon: Icons.person_outline,
              title: 'Edit Profile',
              onTap: () {},
            ),

            const SizedBox(height: 32),

            // --- 3. SECTION GENERAL ---
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'General',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Terms of Service',
              onTap: () {},
            ),

            const SizedBox(height: 40),

            // --- 4. BOUTON LOG OUT ---
            TextButton(
              onPressed: () {
                // Retour à la page de connexion (AuthenticationPage)
                // On utilise pushAndRemoveUntil pour vider l'historique de navigation
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AuthenticationPage()),
                  (route) => false,
                );
              },
              child: Text(
                'Log Out',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- WIDGET UTILITAIRE POUR LES CARTES BLANCHES ---
class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.black54),
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.black54),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      ),
    );
  }
}
