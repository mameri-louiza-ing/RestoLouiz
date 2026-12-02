import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../utils/constants.dart';

class IntentService {
  // Appel téléphonique
  static Future<void> appelRestaurant(BuildContext context) async {
    final uri = Uri.parse(AppConstants.telephone);

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      _showError(context, "Aucune application téléphone disponible.");
    }
  }

  // Email
  static Future<void> envoyerEmail(BuildContext context) async {
    final uri = Uri.parse(
      "mailto:${AppConstants.email}?subject=${Uri.encodeComponent(AppConstants.emailSujet)}",
    );

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      _showError(context, "Aucune application email disponible.");
    }
  }

  // Google Maps
  static Future<void> voirSurCarte(BuildContext context) async {
    final uri = Uri.parse(AppConstants.mapsUrl);

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      _showError(context, "Impossible d'ouvrir Google Maps.");
    }
  }

  // Partage
  static Future<void> partagerPlat(String nom, double prix) async {
    await SharePlus.instance.share(
      ShareParams(
        text:
        "🍽️ Découvrez $nom à seulement ${prix.toStringAsFixed(0)} DA chez ${AppConstants.restaurantNom} !",
        subject: "Un plat à ne pas manquer !",
      ),
    );
  }

  // Gestion des erreurs
  static void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}