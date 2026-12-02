import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const Color primary = Color(0xFF915F4A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "À Propos",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text("🍽️", style: TextStyle(fontSize: 72)),
            const SizedBox(height: 16),

            const Text(
              "Restaurant Tizi Ouzou",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Text(
              "Bienvenue dans notre restaurant ! Nous vous proposons une cuisine algérienne et internationale de qualité, préparée avec des ingrédients frais chaque jour.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),

            const SizedBox(height: 24),
            const Divider(),

            //  Adresse ajoutée
            const ListTile(
              leading: Icon(Icons.location_on, color: primary),
              title: Text("Adresse"),
              subtitle: Text("Rue Principale, Centre-ville de Tizi Ouzou, Algérie"),
            ),

            //  Horaires
            const ListTile(
              leading: Icon(Icons.access_time, color: primary),
              title: Text("Horaires d'ouverture"),
              subtitle: Text("Lun – Sam : 10h00 – 22h00"),
            ),

            const SizedBox(height: 10),

            //  Message simple (bonus propre)
            Text(
              "Nous vous souhaitons la bienvenue et un bon appétit 🍽️",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      ),
    );
  }
}