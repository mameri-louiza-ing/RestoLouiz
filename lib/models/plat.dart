import 'package:flutter/material.dart'; // importation du package Flutter pour utiliser les couleurs et widgets

// classe Plat pour représenter un plat du menu
class Plat {
  final String nom; // nom du plat
  final String description; // description du plat
  final double prix; // prix du plat
  final String emoji; // emoji pour l'affichage
  final Color couleur; // couleur de la carte du plat

  final List<String> ingredients; // liste des ingrédients du plat

  int quantite; // quantité choisie par l'utilisateur

  // constructeur de la classe Plat
  Plat({
    required this.nom,
    required this.description,
    required this.prix,
    required this.emoji,
    required this.couleur,
    required this.ingredients,
    this.quantite = 0, // valeur par défaut = 0
  });
}