// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/endroits_utilisateurs.dart';

// class AjoutEndroit extends ConsumerStatefulWidget {
//   const AjoutEndroit({super.key});

//   @override
//   ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
// }

// class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
//   final _nomController = TextEditingController();

//   void _enregistreEndroit() {
//     final nomsaisi = _nomController.text;
//     if (nomsaisi.isEmpty) return;

//     ref.read(endroitsProvider.notifier).ajoutEndroit(nomsaisi);

//     Navigator.of(context).pop();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Ajout d’un endroit")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: _nomController,
//               decoration: const InputDecoration(labelText: "Nom de l’endroit"),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _enregistreEndroit,
//               child: const Text("Ajouter"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/image_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionnee;

  void _enregistreEndroit() {
    final nomsaisi = _nomController.text;
    if (nomsaisi.isEmpty || _imageSelectionnee == null) return;

    ref.read(endroitsProvider.notifier).ajoutEndroit(
          nomsaisi,
          imagePath: _imageSelectionnee!.path,
        );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajout d’un endroit")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: "Nom de l’endroit"),
            ),
            const SizedBox(height: 20),
            ImagePrise(
              onPhotoSelectionne: (image) {
                _imageSelectionnee = image;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enregistreEndroit,
              child: const Text("Ajouter"),
            ),
          ],
        ),
      ),
    );
  }
}
