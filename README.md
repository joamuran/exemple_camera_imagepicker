# Exemple de càmera i galeria amb `image_picker`

Aquest projecte mostra com usar el paquet `image_picker` per seleccionar una imatge de la galeria o capturar una foto amb la càmera del sistema.

L'aplicació permet:

- obrir la galeria del dispositiu;
- obrir la càmera del dispositiu;
- rebre el resultat com un `XFile?`;
- detectar quan l'usuari cancel·la l'operació;
- mostrar una previsualització de la imatge seleccionada;
- eliminar la imatge de la previsualització.

## Execució

```bash
flutter pub get
flutter run
```

Per provar la càmera real, executa l'aplicació en un dispositiu físic o en un emulador amb càmera configurada. En escriptori, la selecció des de fitxers sol funcionar millor que la captura directa amb càmera, perquè depén de la implementació de la plataforma.

## Estructura del codi

El projecte usa una estructura mínima:

- `lib/main.dart`: punt d'entrada i configuració de `MaterialApp`.
- `lib/services/image_picker_service.dart`: encapsula les crides a `ImagePicker`.
- `lib/ui/image_picker_screen.dart`: pantalla principal, estat local i botons d'acció.
- `lib/ui/widgets/picked_image_preview.dart`: previsualització de la imatge seleccionada.

La pantalla no crida directament `pickImage`; ho fa a través de `ImagePickerService`. Això ajuda a separar la interfície de les crides al plugin.

## Idees importants

* `ImagePicker` és l'objecte que obri la galeria o la càmera del sistema.

* `ImageSource.gallery` indica que volem seleccionar una imatge existent.

* `ImageSource.camera` indica que volem capturar una foto nova.

* `XFile` és el tipus que retorna `image_picker`. Com que l'usuari pot cancel·lar l'acció, el resultat és `XFile?`.

* En aquest exemple la imatge es mostra amb `image.readAsBytes()` i `Image.memory(...)`. Això evita dependre de `dart:io` per a la previsualització i encaixa millor amb projectes multiplataforma.

## Permisos

En iOS s'han afegit aquestes claus a `ios/Runner/Info.plist`:

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>Necessitem accedir a la galeria perquè pugues seleccionar una imatge.</string>
<key>NSCameraUsageDescription</key>
<string>Necessitem accedir a la càmera perquè pugues fer una foto.</string>
```

En macOS s'han afegit descripcions equivalents a `macos/Runner/Info.plist` i permisos de sandbox en els fitxers d'entitlements per poder llegir fitxers seleccionats per l'usuari i accedir a la càmera.

En Android, `image_picker` usa els mecanismes del sistema per obrir galeria o càmera. Si una aplicació necessita un comportament més específic, cal revisar la documentació del paquet i la versió d'Android objectiu.

## Relació amb els apunts

Aquest exemple complementa l'apartat `6.camera_fitxers_sensors.md` de la unitat. Els apunts expliquen les peces bàsiques (`ImagePicker`, `ImageSource`, `XFile` i previsualització); aquest projecte les combina en una aplicació funcional.
