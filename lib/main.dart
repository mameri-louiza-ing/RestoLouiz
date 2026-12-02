// Importation de la bibliothèque Flutter pour les widgets UI
import 'package:flutter/material.dart';

// Importation des différentes pages de l’application
import 'screens/menu_page.dart';
import 'screens/detail_plat_page.dart';
import 'screens/panier_page.dart';
import 'screens/contact_page.dart';
import 'screens/about_page.dart';
import 'screens/promotions_page.dart';

// Fonction principale : point d’entrée de l’application
void main() {
  // Lancement de l’application Flutter avec le widget MyApp
  runApp(const MyApp());
}

// Widget principal de l’application (racine)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Construction de l’interface utilisateur principale
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Désactive le bandeau "debug" en haut de l’écran
      debugShowCheckedModeBanner: false,

      // Titre de l’application (utilisé par Android/iOS)
      title: 'Restaurant TO',

      // Thème global de l’application (couleurs, style)
      theme: ThemeData(
        // Couleur principale automatique du thème
        colorSchemeSeed: const Color(0xFFC88B70),

        // Active le nouveau design Material 3
        useMaterial3: true,
      ),

      // Page qui s’affiche au démarrage de l’application
      initialRoute: '/menu',

      // Définition des routes (navigation entre pages)
      routes: {

        // Route vers la page Menu (page principale)
        '/menu': (context) => const MenuPage(),

        // Route vers la page Détail d’un plat
        '/detail': (context) => const DetailPlatPage(),

        // Route vers la page Panier
        '/panier': (context) => const PanierPage(),

        // Route vers la page Contact
        '/contact': (context) => const ContactPage(),

        // Route vers la page À propos
        '/about': (context) => const AboutPage(),

        // Route vers la page Promotions
        '/promotions': (context) => const PromotionsPage(),
      },
    );
  }
}