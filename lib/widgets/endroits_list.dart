// import 'package:flutter/material.dart';
// import '../modele/endroit.dart';
// import '../vue/endroit_detail.dart';

// class EndroitsList extends StatelessWidget {
//   final List<Endroit> endroits;

//   const EndroitsList(this.endroits, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     if (endroits.isEmpty) {
//       return const Center(
//         child: Text("Aucun endroit favori pour le moment."),
//       );
//     }

//     return ListView.builder(
//       itemCount: endroits.length,
//       itemBuilder: (ctx, i) {
//         final endroit = endroits[i];
//         return ListTile(
//           title: Text(endroit.nom),
//           onTap: () {
//             Navigator.of(context).push(
//               MaterialPageRoute(
//                 builder: (ctx) => EndroitDetail(endroit),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';
import 'dart:io';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList(this.endroits, {super.key});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text("Aucun endroit favori pour le moment."),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (ctx, i) {
        final endroit = endroits[i];
        return ListTile(
          leading: endroit.imagePath != null
              ? CircleAvatar(
                  backgroundImage: FileImage(File(endroit.imagePath!)),
                )
              : const CircleAvatar(child: Icon(Icons.place)),
          title: Text(endroit.nom),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => EndroitDetail(endroit),
              ),
            );
          },
        );
      },
    );
  }
}
