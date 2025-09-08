import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  final void Function(File image) onPhotoSelectionne;

  const ImagePrise({super.key, required this.onPhotoSelectionne});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  Future<void> _prendrePhoto() async {
    final picker = ImagePicker();
    final photoPrise = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoPrise == null) return;

    setState(() {
      _photoSelectionnee = File(photoPrise.path);
    });

    widget.onPhotoSelectionne(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
          ),
          alignment: Alignment.center,
          child: _photoSelectionnee != null
              ? Image.file(
                  _photoSelectionnee!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                )
              : const Text("Aucune image sélectionnée"),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: _prendrePhoto,
          icon: const Icon(Icons.camera),
          label: const Text("Prendre photo"),
        )
      ],
    );
  }
}
