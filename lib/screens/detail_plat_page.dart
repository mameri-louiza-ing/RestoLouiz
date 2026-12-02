import 'package:flutter/material.dart'; // importation Flutter
import '../models/plat.dart'; // modèle Plat
import '../services/intent_service.dart'; // services pour appels, email, partage

// page de détail d'un plat
class DetailPlatPage extends StatefulWidget {
  const DetailPlatPage({super.key});

  @override
  State<DetailPlatPage> createState() => _DetailPlatPageState();
}

class _DetailPlatPageState extends State<DetailPlatPage> {

  // couleur principale de l'application
  static const Color primary = Color(0xFF915F4A);

  // quantité choisie par l'utilisateur
  int quantiteSelectionnee = 1;

  @override
  Widget build(BuildContext context) {

    // récupération du plat envoyé depuis la page menu
    final plat = ModalRoute.of(context)!.settings.arguments as Plat;

    return Scaffold(

      // barre du haut
      appBar: AppBar(
        title: Text(
          plat.nom,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primary,
        centerTitle: true,
      ),

      // contenu scrollable
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // image / emoji du plat
            Center(
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: plat.couleur,
                  borderRadius: BorderRadius.circular(70),
                  border: Border.all(color: primary, width: 3),
                ),
                child: Center(
                  child: Text(
                    plat.emoji,
                    style: const TextStyle(fontSize: 72),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // nom du plat
            Center(
              child: Text(
                plat.nom,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // prix du plat
            Center(
              child: Text(
                "${plat.prix.toStringAsFixed(0)} DA",
                style: const TextStyle(
                  fontSize: 22,
                  color: primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // description
            const Text(
              "Description",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            Text(
              plat.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 20),

            // ingrédients du plat
            const Text(
              "Ingrédients",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            // affichage sous forme de chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: plat.ingredients.map((ing) {
                return Chip(
                  label: Text(ing),
                  backgroundColor: plat.couleur,
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // sélection de quantité
            const Text(
              "Quantité",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // bouton -
                _buildBtn(Icons.remove, () {
                  if (quantiteSelectionnee > 1) {
                    setState(() => quantiteSelectionnee--);
                  }
                }),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "$quantiteSelectionnee",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // bouton +
                _buildBtn(Icons.add, () {
                  setState(() => quantiteSelectionnee++);
                }),
              ],
            ),

            const SizedBox(height: 24),

            // bouton ajouter au panier
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {

                  // message de confirmation
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "${plat.nom} x$quantiteSelectionnee ajouté au panier ✅",
                      ),
                      backgroundColor: primary,
                    ),
                  );

                  // retour vers menu avec la quantité choisie
                  Future.delayed(const Duration(milliseconds: 500), () {
                    Navigator.pop(context, quantiteSelectionnee);
                  });
                },
                icon: const Icon(Icons.shopping_cart),
                label: Text("Ajouter au panier ($quantiteSelectionnee)"),
              ),
            ),

            const SizedBox(height: 12),

            // bouton retour
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text("Retour"),
              ),
            ),

            const SizedBox(height: 28),

            // actions (intentions implicites)
            const Divider(),
            const SizedBox(height: 10),

            const Text(
              "Actions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // boutons d'actions (appel, email, carte, partage)
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [

                _intentBtn(
                  icon: Icons.phone,
                  label: "Appeler",
                  color: Colors.green,
                  onTap: () => IntentService.appelRestaurant(context),
                ),

                _intentBtn(
                  icon: Icons.email,
                  label: "Email",
                  color: Colors.redAccent,
                  onTap: () => IntentService.envoyerEmail(context),
                ),

                _intentBtn(
                  icon: Icons.map,
                  label: "Carte",
                  color: Colors.deepOrange,
                  onTap: () => IntentService.voirSurCarte(context),
                ),

                _intentBtn(
                  icon: Icons.share,
                  label: "Partager",
                  color: Colors.blueGrey,
                  onTap: () => IntentService.partagerPlat(plat.nom, plat.prix),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // bouton + et -
  Widget _buildBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  // bouton des actions (appel, email, etc.)
  Widget _intentBtn({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
    );
  }
}