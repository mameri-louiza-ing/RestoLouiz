import 'package:flutter/material.dart'; // import Flutter
import '../models/plat.dart'; // import du modèle Plat

// page du panier
class PanierPage extends StatelessWidget {
  const PanierPage({super.key});

  // couleur principale
  static const Color primary = Color(0xFF915F4A);

  @override
  Widget build(BuildContext context) {

    // récupération des plats envoyés depuis la page menu
    final plats = ModalRoute.of(context)!.settings.arguments as List<Plat>;

    // on garde seulement les plats commandés (quantité > 0)
    final platsCommandes = plats.where((p) => p.quantite > 0).toList();

    // calcul du total général
    double total = platsCommandes.fold(
      0,
          (sum, p) => sum + p.prix * p.quantite,
    );

    return Scaffold(

      // barre du haut
      appBar: AppBar(
        title: const Text(
          "Mon Panier",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primary,
        centerTitle: true,
      ),

      // si panier vide
      body: platsCommandes.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("🛒", style: TextStyle(fontSize: 64)),
            SizedBox(height: 16),
            Text(
              "Votre panier est vide",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      )

      // sinon afficher les articles
          : Column(
        children: [

          // liste des plats commandés
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: platsCommandes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),

              itemBuilder: (context, index) {
                final plat = platsCommandes[index];

                return Container(
                  padding: const EdgeInsets.all(14),

                  // style carte
                  decoration: BoxDecoration(
                    color: plat.couleur,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: primary.withOpacity(0.3),
                    ),
                  ),

                  child: Row(
                    children: [

                      // emoji du plat
                      Text(
                        plat.emoji,
                        style: const TextStyle(fontSize: 36),
                      ),

                      const SizedBox(width: 12),

                      // nom + quantité
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // nom du plat
                            Text(
                              plat.nom,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),

                            // prix × quantité
                            Text(
                              "${plat.prix.toStringAsFixed(0)} DA x ${plat.quantite}",
                              style: TextStyle(
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // total par plat
                      Text(
                        "${(plat.prix * plat.quantite).toStringAsFixed(0)} DA",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primary,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // total général
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),

            // style total
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                // texte total
                const Text(
                  "Total à payer :",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // montant total
                Text(
                  "${total.toStringAsFixed(0)} DA",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}