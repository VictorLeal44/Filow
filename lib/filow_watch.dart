import 'dart:io';

import 'models.dart';

class ArchivoInfo {
  final File archivo;
  final int sizeBytes;
  final String categoria;
  final String extension;

  const ArchivoInfo._({
    required this.archivo,
    required this.sizeBytes,
    required this.categoria,
    required this.extension,
  });

  factory ArchivoInfo.desdeStat(File archivo, int sizeBytes) {
    return ArchivoInfo._(
      archivo: archivo,
      sizeBytes: sizeBytes,
      categoria: _clasificarTexto(sizeBytes),
      extension: _extraerExtension(archivo.path),
    );
  }

  static String _clasificarTexto(int bytes) {
    if (bytes < 10485760) return 'pequeno';
    if (bytes <= 104857600) return 'mediano';
    if (bytes <= 1073741824) return 'grande';
    return 'gigante';
  }

  static String _extraerExtension(String path) {
    final nombre = path.split(Platform.pathSeparator).last;
    final punto = nombre.lastIndexOf('.');
    if (punto <= 0 || punto == nombre.length - 1) return '';
    return nombre.substring(punto + 1).toLowerCase();
  }

  String readSize() {
    return sizeBytes.toHumanSize();
  }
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
    // print('La carpeta no existe. $dir');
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
  // print('Carpetas (${carpetas.length}): $carpetas');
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

Future<List<ArchivoInfo>> explorarCarpeta({
  required String ruta,
  bool recursive = false,
  bool descending = false,
}) async {
  final dir = Directory(ruta);
  if (!await dir.exists()) return [];

  final archivos = <ArchivoInfo>[];

  await for (final entity in dir.list(
    recursive: recursive,
    followLinks: false,
  )) {
    if (entity is! File) continue;
    try {
      final stat = await entity.stat();
      archivos.add(ArchivoInfo.desdeStat(entity, stat.size));
    } on FileSystemException {
      // Ignora archivos sin acceso
    }
  }

  archivos.sort(
    (a, b) => descending
        ? b.sizeBytes.compareTo(a.sizeBytes)
        : a.sizeBytes.compareTo(b.sizeBytes),
  );

  return archivos;
}
