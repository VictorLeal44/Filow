import 'dart:io';

import 'package:path/path.dart' as p;

import 'models.dart';

class ArchivoInfo {
  final File archivo;
  final int sizeBytes;
  final String categoria;
  final String extension;

  static const int _mb = 1024 * 1024;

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
    if (bytes < 10 * _mb) return 'pequeno';
    if (bytes <= 100 * _mb) return 'mediano';
    if (bytes <= 1024 * _mb) return 'grande';
    return 'gigante';
  }

  static String _extraerExtension(String path) {
    final ext = p.extension(path);
    return ext.length > 1 ? ext.substring(1).toLowerCase() : '';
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
  if (!await dir.exists()) return [];

  final carpetas = <String>[];
  await for (final entidad in dir.list(recursive: false, followLinks: false)) {
    if (entidad is Directory && !p.basename(entidad.path).startsWith('.')) {
      carpetas.add(entidad.path);
    }
  }
  return carpetas;
}

Future<List<String>> limpiarResultados({
  required List<String> listaActual,
  required List<ListaNegra> listaNegra,
}) async {
  final ignoradas = {for (final item in listaNegra) item.carpeta};
  return listaActual.where((carpeta) => !ignoradas.contains(carpeta)).toList();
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
      archivos.add(ArchivoInfo.desdeStat(entity, await entity.length()));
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

Future<List<Movimientos>> MoverArchivos({required String ruta}) async {
  final List<Movimientos> MovimientosRealizados = [];

  return MovimientosRealizados;
}
