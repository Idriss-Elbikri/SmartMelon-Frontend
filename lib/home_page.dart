import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/authentication_page.dart';
import 'dart:math' as math; // Nécessaire pour la rotation

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Couleurs du thème
    const primaryGreen = Color(0xFF1E801C);

    return Scaffold(
      // Pas de couleur de fond unique, on utilise un Container avec dégradé
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFFFF), // Blanc pur en haut
              Color(0xFFE8F5E9), // Vert très pâle en bas (ambiance fraîche)
            ],
          ),
        ),
        child: Stack(
          children: [
            // ================= DÉCORATION D'ARRIÈRE-PLAN =================

            // 1. Grand Cercle vert décoratif (Haut Gauche)
            Positioned(
              top: -100,
              left: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryGreen.withOpacity(0.05), // Très transparent
                ),
              ),
            ),

            // 2. Pastèque Géante Inclinée (Haut Droite) - Effet Filigrane
            Positioned(
              top: 50,
              right: -80,
              child: Transform.rotate(
                angle: -math.pi / 6, // Rotation de -30 degrés
                child: Opacity(
                  opacity: 0.15, // Transparence pour ne pas gêner le texte
                  child: Image.asset(
                    'assets/images/FullMelonLogo.png',
                    width: 250, // Très grande
                  ),
                ),
              ),
            ),

            // 3. Pastèque Inclinée (Bas Gauche)
            Positioned(
              bottom: 80,
              left: -60,
              child: Transform.rotate(
                angle: math.pi / 4, // Rotation de 45 degrés
                child: Opacity(
                  opacity: 0.2,
                  child: Image.asset(
                    'assets/images/FullMelonLogo.png',
                    width: 180,
                  ),
                ),
              ),
            ),

            // 4. Petit Cercle décoratif (Bas Droite)
            Positioned(
              bottom: -50,
              right: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFF4444)
                      .withOpacity(0.05), // Touche de rouge pâle
                ),
              ),
            ),

            // ================= CONTENU CENTRAL =================
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Effet d'ombre portée sous le logo pour le faire "flotter"
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: primaryGreen.withOpacity(0.2),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Image.asset(
                      'assets/images/watermelon.png',
                      width: 140,
                      height: 140,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Titre
                  Text(
                    'SmartMelon',
                    style: GoogleFonts.interTight(
                      fontSize: 32, // Plus grand
                      fontWeight: FontWeight.w900, // Plus gras
                      color: const Color(0xFF1A1A1A),
                      letterSpacing: -1.0,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Sous-titre
                  Text(
                    'Your AI companion for\nfresh fruit analysis',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      height: 1.5, // Meilleur interlignage
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 60), // Espace avant le bouton

                  // Bouton "Get Started" Moderne
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: primaryGreen.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8), // Ombre vers le bas
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AuthenticationPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation:
                            0, // On gère l'ombre manuellement avec le Container
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Get Started',
                            style: GoogleFonts.interTight(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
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
