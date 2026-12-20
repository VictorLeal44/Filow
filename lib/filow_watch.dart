import 'dart:io';

import 'models.dart';

class ArchivoInfo {
  final File archivo;
  final int sizeBytes;

  ArchivoInfo(this.archivo, this.sizeBytes);
  // String get formattedSize => sizeBytes.toHumanSize();
}

extension FileSizeFormatting on int {
  String toHumanSize({int decimals = 2, bool binary = true}) {
    if (this <= 0) return '0 B';

    final base = binary ? 1024 : 1000;
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB'];

    var i = 0;
    double value = toDouble();

    while (value >= base && i < suffixes.length - 1) {
      value /= base;
      i++;
    }

    // Evita mostrar "120.00 B" en bytes enteros
    final formatted = i == 0
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(decimals);
    return '$formatted ${suffixes[i]}';
  }
}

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
      // print('=====================');
      // print(
      //   'itemsIgnorar : $itemsActual; listaNegra : ${itemsIgnorar.carpeta}',
      // );
      // print('=====================');
      if (itemsActual != itemsIgnorar.carpeta) {
        carpetas.add(itemsActual);
        // print(itemsActual);
      }
    }
  }
  return carpetas;
}

Future<List<ArchivoInfo>> calcularPeso({
  // required List<String> listaActual,
  required String ruta,
}) async {
  final archivos = <ArchivoInfo>[];

  final dir = Directory(ruta);
  if (!await dir.exists()) {
    throw FileSystemException('El directorio no existe', ruta);
  }

  await for (final entity in dir.list(recursive: false, followLinks: false)) {
    if (entity is File) {
      try {
        final stat = await entity.stat();
        archivos.add(ArchivoInfo(entity, stat.size));
      } on FileSystemException {}
    }
  }

  archivos.sort(
    (a, b) => false
        ? b.sizeBytes.compareTo(a.sizeBytes)
        : a.sizeBytes.compareTo(b.sizeBytes),
  );

  return archivos;
}
