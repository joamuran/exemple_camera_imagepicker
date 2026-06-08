import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/image_picker_service.dart';
import 'widgets/picked_image_preview.dart';

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  // El servei encapsula les crides a image_picker. La pantalla nomes decideix
  // quan demanar una imatge i com mostrar el resultat.
  final _pickerService = ImagePickerService(ImagePicker());

  // XFile? indica que pot no haver-hi imatge: al principi no n'hi ha cap i,
  // si l'usuari cancel.la la seleccio, image_picker tambe retorna null.
  XFile? _selectedImage;
  String _statusMessage = 'Encara no has seleccionat cap imatge.';
  bool _isLoading = false;

  Future<void> _pickFromGallery() async {
    await _pickImage(
      action: _pickerService.pickFromGallery,
      successMessage: 'Imatge seleccionada des de la galeria.',
    );
  }

  Future<void> _takePhoto() async {
    await _pickImage(
      action: _pickerService.takePhoto,
      successMessage: 'Foto capturada amb la càmera.',
    );
  }

  Future<void> _pickImage({
    required Future<XFile?> Function() action,
    required String successMessage,
  }) async {
    // Aquesta funcio concentra la logica comuna de "triar de galeria" i
    // "fer foto": mostra estat de carrega, executa l'accio i gestiona errors.
    setState(() {
      _isLoading = true;
      _statusMessage = 'Esperant resposta del sistema...';
    });

    try {
      final image = await action();

      // Quan una operacio async acaba, la pantalla podria haver desaparegut.
      // mounted evita cridar setState sobre un widget que ja no esta actiu.
      if (!mounted) {
        return;
      }

      setState(() {
        if (image == null) {
          // image_picker retorna null quan l'usuari tanca la camera o galeria.
          _statusMessage = 'Operació cancel·lada.';
          return;
        }

        // Si hi ha imatge, la guardem en l'estat i Flutter repinta la pantalla.
        _selectedImage = image;
        _statusMessage = successMessage;
      });
    } on Exception catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _statusMessage = 'No s\'ha pogut obtindre la imatge: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _clearImage() {
    setState(() {
      _selectedImage = null;
      _statusMessage = 'Imatge eliminada de la previsualització.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final image = _selectedImage;

    return Scaffold(
      appBar: AppBar(title: const Text('Càmera i galeria')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Selecció i captura d\'imatges',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text(
            'Aquest exemple usa image_picker per obrir la galeria o la càmera del sistema i mostrar la imatge seleccionada.',
          ),
          const SizedBox(height: 16),
          // AspectRatio reserva una zona amb proporcio fixa. Amb 4 / 3, la
          // previsualitzacio mantindra forma de foto encara que l'amplada
          // disponible canvie segons el dispositiu.
          AspectRatio(
            aspectRatio: 4 / 3,
            child: image == null
                ? const _EmptyPreview()
                : PickedImagePreview(image: image),
          ),
          const SizedBox(height: 12),
          Text(
            _statusMessage,
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _isLoading ? null : _pickFromGallery,
            icon: const Icon(Icons.photo_library),
            label: const Text('Selecciona de la galeria'),
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: _isLoading ? null : _takePhoto,
            icon: const Icon(Icons.photo_camera),
            label: const Text('Fes una foto'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: image == null || _isLoading ? null : _clearImage,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Elimina la imatge'),
          ),
          if (_isLoading) ...[
            const SizedBox(height: 16),
            const LinearProgressIndicator(),
          ],
        ],
      ),
    );
  }
}

class _EmptyPreview extends StatelessWidget {
  const _EmptyPreview();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image_outlined, size: 48),
            SizedBox(height: 8),
            Text('La imatge apareixerà ací'),
          ],
        ),
      ),
    );
  }
}
