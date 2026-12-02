import 'package:flutter/material.dart'; // import Flutter
import '../services/intent_service.dart'; // service pour appels et carte

// page de contact du restaurant
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  // couleur principale de l'application
  static const Color primary = Color(0xFF915F4A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // barre du haut
      appBar: AppBar(
        title: const Text(
          "Contact",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primary,
        centerTitle: true,
      ),

      // contenu principal
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // adresse du restaurant
            const Text(
              "📍 Adresse",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text("Rue Principale, Tizi Ouzou, Algérie"),

            const SizedBox(height: 20),

            // téléphone
            const Text(
              "📞 Téléphone",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text("+213 555 123 456"),

            const SizedBox(height: 20),

            // email
            const Text(
              "📧 Email",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text("contact@restaurant-to.dz"),

            const SizedBox(height: 30),

            // bouton appeler
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => IntentService.appelRestaurant(context),
                icon: const Icon(Icons.phone),
                label: const Text("Appeler maintenant"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // bouton carte
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => IntentService.voirSurCarte(context),
                icon: const Icon(Icons.map),
                label: const Text("Voir sur la carte"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}