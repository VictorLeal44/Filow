import 'dart:io';

import 'models.dart';

Future<void> listarTodo({required String ruta}) async {
  final dir = Directory('/home/$ruta');

  if (!await dir.exists()) {
    print('La carpeta no existe. $dir');
    return;
  }

  final carpetas = <String>[];
  final archivos = <String>[];

  await for (final entidad in dir.list(recursive: true, followLinks: false)) {
    if (entidad is Directory) {
      carpetas.add(entidad.path);
    } else if (entidad is File) {
      archivos.add(entidad.path);
    }
  }

  print('Carpetas (${carpetas.length}): $carpetas');
  print('Archivos (${archivos.length}): $archivos');
}
