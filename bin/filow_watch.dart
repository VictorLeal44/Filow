// import 'package:filow_watch/filow_watch.dart' as filow_watch;
import 'package:filow_watch/filow_watch.dart';
import 'package:filow_watch/models.dart';

import 'dart:io';

void main(arguments) async {
  final currentDir = Directory.current.path;
  final homeDir = Platform.environment['HOME'];
  final dbfile = File('$homeDir/.share/filow/filow.db');
  List<String> CarpetasSeleccionadas = [];
  List<ArchivoInfo> ArchivosSeleccionados = [];
  bool permiso = false;
  // print('ubicacion actual: $currentDir');
  // print('carpeta hogar: $homeDir');
  // print('ubicacion de la db: $dbfile');

  final myModel = Models(dbPath: dbfile.path);

  try {
    myModel.initSchema();
    permiso = true; // necesito confirmar que la db se genero correctamente
  } catch (e) {
    myModel.dispose();
    permiso = false;
    // print('Este es el error $e');
  }
  if (permiso == true) {
    List<Configuracion> myConfiguracion = myModel.obtenerConfiguraciones();
    int colision = myConfiguracion[0].colisiones;
    int procesoActivo = myConfiguracion[0].procesoActivo;
    int antiguedadMinima = myConfiguracion[0].antiguedadMinima;
    // myModel.crearListaNegra(
    //   ListaNegra(carpeta: '/home/archimago/Navicat Premium 17'),
    // );
    List<ListaNegra> myListaNegra = myModel.obtenerListaNegra();
    List<Movimientos> myHistorial = myModel.obtenerMovimientos();
    List<Extensiones> myExtensiones = myModel.obtenerExtensiones();
    // print(myListaNegra);
    CarpetasSeleccionadas = await listarCarpetas(ruta: homeDir.toString());
    CarpetasSeleccionadas = await limpiarResultados(
      listaActual: CarpetasSeleccionadas,
      listaNegra: myListaNegra,
    );
    ArchivosSeleccionados = await explorarCarpeta(ruta: homeDir.toString());
    // print('esta es la carpetas filtradas: $CarpetasSeleccionadas');
    // for (var i in ArchivosSeleccionados) {
    //   print(
    //     'archivos y su peso: ${i.archivo}, ${i.readSize()} ${i.categoria} ${i.extension}',
    //   );
    // }
    // for (var i in ArchivosSeleccionados)
  }
  // filow_watch.ensureDbFile('$homeDir');
}
