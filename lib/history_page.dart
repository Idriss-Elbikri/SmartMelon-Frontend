import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 10, // Nombre d'éléments fictifs
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            // Image miniature (à gauche)
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/watermelon.png', // Image temporaire
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            // Titre
            title: Text(
              'Melon Analysis #${index + 1}',
              style: GoogleFonts.interTight(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            // Sous-titre
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                'Quality: Excellent',
                style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 13),
              ),
            ),
            // Date et Flèche (à droite)
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '08/11/2025',
                  style:
                      GoogleFonts.inter(fontSize: 12, color: Colors.grey[500]),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
            // Action au clic
            onTap: () {
              // TODO: Ouvrir les détails
              print("Click sur l'élément $index");
            },
          ),
        );
      },
    );
  }
}
