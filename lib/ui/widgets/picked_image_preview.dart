import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PickedImagePreview extends StatelessWidget {
  const PickedImagePreview({required this.image, super.key});

  final XFile image;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      // Llegim els bytes de XFile. Així podem mostrar la imatge sense usar
      // dart:io, una opcio mes flexible en projectes multiplataforma.
      future: image.readAsBytes(),
      builder: (context, snapshot) {
        // snapshot representa l'estat de la lectura: error, carregant o dades.
        if (snapshot.hasError) {
          return const _PreviewPlaceholder(
            icon: Icons.broken_image,
            text: 'No s\'ha pogut carregar la imatge',
          );
        }

        if (!snapshot.hasData) {
          return const _PreviewPlaceholder(
            icon: Icons.hourglass_empty,
            text: 'Carregant imatge...',
          );
        }

        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.memory(
            // Image.memory pinta una imatge a partir dels bytes llegits.
            snapshot.data!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        );
      },
    );
  }
}

class _PreviewPlaceholder extends StatelessWidget {
  const _PreviewPlaceholder({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40),
            const SizedBox(height: 8),
            Text(text),
          ],
        ),
      ),
    );
  }
}
