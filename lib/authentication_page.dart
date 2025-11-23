// DANS: lib/authentication_page.dart

import 'package:flutter/material.dart';
import 'package:frontend/sign_in_form.dart';
import 'package:frontend/sign_up_form.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthenticationPage extends StatelessWidget {
  const AuthenticationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Couleur principale pour l'indicateur des onglets
    const tabIndicatorColor = Color(0xFF1E801C); // Violet du design
    // Couleur du bouton "Sign In"
    const signInTabColor = Color(0xFF1E801C);

    return DefaultTabController(
      length: 2, // 2 onglets : Sign Up et Sign In
      initialIndex: 1, // Commencer sur l'onglet "Sign In" (index 1)
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // --- PARTIE HAUTE (LOGO) ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: Colors.grey[100], // Fond gris clair
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 40), // Espace pour la barre de statut
                    Image.asset(
                      'assets/images/watermelonPeace.png', // VOTRE LOGO
                      width: 100,
                      height: 100,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'SmartMelon',
                      style: GoogleFonts.interTight(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // --- PARTIE BASSE (ONGLETS ET FORMULAIRES) ---
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Les Onglets (Sign Up / Sign In)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TabBar(
                        indicator: BoxDecoration(
                          color:
                              signInTabColor, // Couleur pour l'onglet "Sign In"
                          borderRadius: BorderRadius.circular(12),
                        ),
                        indicatorColor: tabIndicatorColor,
                        labelColor: Colors.white, // Texte de l'onglet actif
                        unselectedLabelColor:
                            Colors.black54, // Texte des onglets inactifs
                        tabs: const [
                          Tab(text: 'Sign Up'),
                          Tab(text: 'Sign In'),
                        ],
                        // Personnalisation pour que l'indicateur soit comme un bouton
                        indicatorSize: TabBarIndicatorSize.tab,
                        dividerColor: Colors.transparent,
                      ),
                    ),

                    // La Vue des Onglets (les formulaires)
                    SizedBox(
                      // Il faut donner une taille au TabBarView
                      // Nous le mettons dans un Container
                      height: 750,
                      child: TabBarView(
                        children: [
                          // Index 0 : Sign Up
                          SingleChildScrollView(child: SignUpForm()),

                          // Index 1 : Sign In
                          SingleChildScrollView(child: SignInForm()),
                        ],
                      ),
                    ),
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
