// import 'package:filow_watch/filow_watch.dart' as filow_watch;
import 'dart:io';

import 'package:filow_watch/filow_watch.dart';
import 'package:filow_watch/models.dart';

void main(List<String> arguments) async {
  final homeDir = Platform.environment['HOME'];
  if (homeDir == null) return;

  final dbFile = File('$homeDir/.share/filow/filow.db');
  List<String> carpetasSeleccionadas = [];
  List<ArchivoInfo> archivosSeleccionados = [];
  var permiso = false;
  // print('carpeta hogar: $homeDir');
  // print('ubicacion de la db: $dbFile');

  final myModel = Models(dbPath: dbFile.path);

  try {
    try {
      myModel.initSchema();
      permiso = true; // necesito confirmar que la db se genero correctamente
    } catch (e) {
      permiso = false;
      // print('Este es el error $e');
    }
    if (permiso) {
      final myConfiguracion = myModel.obtenerConfiguraciones();
      final config = myConfiguracion.first;
      final colision = config.colisiones;
      final procesoActivo = config.procesoActivo;
      final antiguedadMinima = config.antiguedadMinima;
      // myModel.crearListaNegra(
      //   ListaNegra(carpeta: '/home/archimago/Navicat Premium 17'),
      // );
      final myListaNegra = myModel.obtenerListaNegra();
      final myHistorial = myModel.obtenerMovimientos();
      final myExtensiones = myModel.obtenerExtensiones();
      // print(myListaNegra);
      carpetasSeleccionadas = await listarCarpetas(ruta: homeDir);
      carpetasSeleccionadas = await limpiarResultados(
        listaActual: carpetasSeleccionadas,
        listaNegra: myListaNegra,
      );
      archivosSeleccionados = await explorarCarpeta(ruta: homeDir);
      // print('esta es la carpetas filtradas: $carpetasSeleccionadas');
      // for (var i in archivosSeleccionados) {
      //   print(
      //     'archivos y su peso: ${i.archivo}, ${i.readSize()} ${i.categoria} ${i.extension}',
      //   );
      // }
    }
  } finally {
    myModel.dispose();
  }
  // filow_watch.ensureDbFile('$homeDir');
}
