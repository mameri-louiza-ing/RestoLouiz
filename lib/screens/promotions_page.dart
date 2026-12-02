import 'package:flutter/material.dart'; // importation des widgets Flutter

// page des promotions
class PromotionsPage extends StatelessWidget {
  const PromotionsPage({super.key});

  // couleur principale de l'application
  static const Color primary = Color(0xFFED6E38);

  // liste des promotions (simulation de données)
  final List<Map<String, String>> promos = const [
    {"emoji": "🍕", "titre": "Pizza -20%", "detail": "Tous les lundis"},
    {"emoji": "🍔", "titre": "Burger offert", "detail": "Pour 2 burgers achetés"},
    {"emoji": "🥤", "titre": "Boisson gratuite", "detail": "Avec tout menu > 700 DA"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // barre du haut
      appBar: AppBar(
        title: const Text(
          "Promotions 🎉",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      // liste des promotions
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: promos.length, // nombre de promos
        itemBuilder: (context, index) {
          final promo = promos[index]; // une promotion

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(18),

            // style de la carte promo
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFF0EB), Color(0xFFFFE0CC)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: primary.withOpacity(0.3)),
            ),

            // contenu de la promo
            child: Row(
              children: [

                // emoji de la promotion
                Text(
                  promo["emoji"]!,
                  style: const TextStyle(fontSize: 40),
                ),

                const SizedBox(width: 16),

                // texte (titre + détail)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // titre promo
                    Text(
                      promo["titre"]!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: primary,
                      ),
                    ),

                    // détail promo
                    Text(
                      promo["detail"]!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}