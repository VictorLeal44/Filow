import 'dart:io';

import 'models.dart';

Future<List<String>> listarCarpetas({required String ruta}) async {
  final dir = Directory(ruta);
  final carpetas = <String>[];

  if (!await dir.exists()) {
    print('La carpeta no existe. $dir');
    return carpetas;
  }

  final archivos = <String>[];

  await for (final entidad in dir.list(recursive: false, followLinks: false)) {
    final nombre = entidad.uri.pathSegments
        .where((segmento) => segmento.isNotEmpty)
        .last;
    final esOculto = nombre.startsWith('.');
    if (entidad is Directory) {
      if (!esOculto) {
        carpetas.add(entidad.path);
      }
    }
    // else if (entidad is File) {
    // archivos.add(entidad.path);
    // }
  }
  print('Carpetas (${carpetas.length}): $carpetas');
  // print('Archivos (${archivos.length}): $archivos');
  return carpetas;
}

Future<List<String>> limpiarResultados({
  required List<String> listaActual,
  required List<ListaNegra> listaNegra,
}) async {
  final List<String> carpetas = [];

  for (var itemsActual in listaActual) {
    for (var itemsIgnorar in listaNegra) {
      print('=====================');
      print(
        'itemsIgnorar : $itemsActual; listaNegra : ${itemsIgnorar.carpeta}',
      );
      print('=====================');
      if (itemsActual != itemsIgnorar.carpeta) {
        carpetas.add(itemsActual);
        print(itemsActual);
      }
    }
  }
  return carpetas;
}
