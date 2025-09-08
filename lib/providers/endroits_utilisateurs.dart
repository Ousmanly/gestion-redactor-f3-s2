import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super(const []);

  void ajoutEndroit(String nom, {String? imagePath}) {
    final nouveau = Endroit(nom: nom, imagePath: imagePath);
    state = [nouveau, ...state];
  }
}

// Provider global
final endroitsProvider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
  (ref) => EndroitsUtilisateur(),
);
