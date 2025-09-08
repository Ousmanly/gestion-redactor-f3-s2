import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final String? imagePath; // chemin de l’image, optionnel pour Partie 1

  Endroit({
    required this.nom,
    this.imagePath,
  }) : id = uuid.v4();
}
