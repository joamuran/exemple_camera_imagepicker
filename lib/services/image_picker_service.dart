import 'package:image_picker/image_picker.dart';

class ImagePickerService {
  ImagePickerService(this._picker);

  final ImagePicker _picker;

  Future<XFile?> pickFromGallery() {
    // Obrim la galeria del sistema. Si l'usuari cancel.la, retorna null.
    return _picker.pickImage(source: ImageSource.gallery);
  }

  Future<XFile?> takePhoto() {
    // Obrim la camera del sistema. En algunes plataformes no esta disponible.
    return _picker.pickImage(source: ImageSource.camera);
  }
}
