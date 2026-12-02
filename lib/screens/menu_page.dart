import 'package:flutter/material.dart'; // importation de Flutter
import '../models/plat.dart'; // import du modèle Plat
import '../widgets/plat_card.dart'; // import du widget carte plat

// page principale du menu
class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {

  // couleurs principales de l'application
  static const Color primary = Color(0xFF7C503C);
  static const Color primaryLight = Color(0xFFF6A885);

  // liste des plats (simulation base de données)
  final List<Plat> plats = [
    Plat(
      nom: "Pizza Margherita",
      description: "Sauce tomate, mozzarella, basilic",
      prix: 900,
      emoji: "🍕",
      couleur: const Color(0xFFFFF0EB),
      ingredients: ["Pâte à pizza", "Sauce tomate", "Mozzarella", "Basilic frais", "Huile d'olive"],
    ),
    Plat(
      nom: "Sandwich Poulet",
      description: "Poulet grillé, salade, sauce",
      prix: 500,
      emoji: "🥪",
      couleur: const Color(0xFFFFFBE6),
      ingredients: ["Pain baguette", "Poulet grillé", "Salade verte", "Tomate", "Sauce blanche"],
    ),
    Plat(
      nom: "Tacos Viande",
      description: "Viande, frites, fromage fondu",
      prix: 600,
      emoji: "🌮",
      couleur: const Color(0xFFEAF7F0),
      ingredients: ["Galette tortilla", "Viande hachée", "Frites", "Fromage fondu", "Sauce algérienne"],
    ),
    Plat(
      nom: "Panini Dinde",
      description: "Pain grillé, dinde, fromage",
      prix: 400,
      emoji: "🥙",
      couleur: const Color(0xFFF0EEFF),
      ingredients: ["Pain panini", "Dinde fumée", "Fromage edam", "Cornichons", "Moutarde"],
    ),
    Plat(
      nom: "Burger Crispy",
      description: "Poulet croustillant, cheddar",
      prix: 300,
      emoji: "🍔",
      couleur: const Color(0xFFE6F4FF),
      ingredients: ["Bun brioché", "Steak haché", "Cheddar", "Salade", "Tomate", "Oignon"],
    ),
    Plat(
      nom: "Frites Maison",
      description: "Pommes de terre croustillantes",
      prix: 250,
      emoji: "🍟",
      couleur: const Color(0xFFEDF7EE),
      ingredients: ["Pommes de terre", "Huile végétale", "Sel", "Paprika", "Herbes de Provence"],
    ),
  ];

  // calcul du total général
  double getTotal() {
    double total = 0;
    for (var p in plats) {
      total += p.prix * p.quantite; // prix × quantité
    }
    return total;
  }

  // calcul du nombre total d'articles
  int getTotalItems() {
    int total = 0;
    for (var p in plats) {
      total += p.quantite;
    }
    return total;
  }

  // augmenter la quantité
  void increment(Plat plat) {
    setState(() => plat.quantite++);
  }

  // diminuer la quantité (sans aller en négatif)
  void decrement(Plat plat) {
    if (plat.quantite > 0) {
      setState(() => plat.quantite--);
    }
  }

  // navigation vers page détail
  Future<void> _voirDetail(Plat plat) async {

    // ouverture de la page détail avec passage du plat
    final result = await Navigator.pushNamed(
      context,
      '/detail',
      arguments: plat,
    );

    // si on reçoit une quantité depuis la page détail
    if (result != null && result is int) {
      setState(() {
        plat.quantite += result; // ajout quantité
      });

      // message de confirmation
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${plat.nom} ajouté au panier ✅"),
          backgroundColor: primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // barre du haut
      appBar: AppBar(
        title: const Text(
          "Notre Menu",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: primary,

        // icônes à droite
        actions: [

          // icône panier avec badge
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/panier', arguments: plats);
                },
              ),

              // badge nombre d'articles
              if (getTotalItems() > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "${getTotalItems()}",
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),

          // menu déroulant
          PopupMenuButton<String>(
            onSelected: (value) => Navigator.pushNamed(context, value),
            itemBuilder: (_) => [
              const PopupMenuItem(value: '/contact', child: Text("📞 Contact")),
              const PopupMenuItem(value: '/about', child: Text("ℹ️ À propos")),
              const PopupMenuItem(value: '/promotions', child: Text("🎉 Promotions")),
            ],
          ),
        ],
      ),

      // contenu principal
      body: SingleChildScrollView(
        child: Column(
          children: [

            // en-tête avec gradient
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [primary, primaryLight],
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text("🍽️", style: TextStyle(fontSize: 44)),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Restaurant Tizi Ouzou",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            "Choisissez vos plats favoris",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // grille des plats
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(plats.length, (index) {
                final plat = plats[index];

                return PlatCard(
                  plat: plat,
                  onIncrement: () => increment(plat),
                  onDecrement: () => decrement(plat),

                  // clic sur la carte pour voir détails
                  onTap: () => _voirDetail(plat),
                );
              }),
            ),

            const SizedBox(height: 10),

            // section total
            Container(
              padding: const EdgeInsets.all(20),
              color: primary,
              child: Column(
                children: [

                  // nombre d'articles
                  Text(
                    "Articles: ${getTotalItems()}",
                    style: const TextStyle(color: Colors.white),
                  ),

                  // total prix
                  Text(
                    "Total: ${getTotal().toStringAsFixed(0)} DA",
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),

                  const SizedBox(height: 10),

                  // bouton vers panier
                  ElevatedButton.icon(
                    onPressed: getTotalItems() > 0
                        ? () => Navigator.pushNamed(context, '/panier', arguments: plats)
                        : null,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Voir le panier"),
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